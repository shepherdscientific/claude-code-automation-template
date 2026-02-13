#!/bin/bash
# Autonomous Development Loop - Local LLM Edition
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONTEXT_DIR="${SCRIPT_DIR}/.ai-context"
ERROR_LOG="${CONTEXT_DIR}/errors.log"
PROGRESS_LOG="${CONTEXT_DIR}/progress.log"
TOKEN_LOG="${CONTEXT_DIR}/token_usage.log"
CHECKPOINT_FILE="${CONTEXT_DIR}/checkpoint.json"

# LLM Config
LLAMA_API="${LLAMA_API:-http://localhost:8080}"
MODEL="${AUTONOMOUS_MODEL:-qwen3-coder:70b}"
TEMPERATURE="${TEMPERATURE:-0.3}"

# Safety Limits
MAX_ITERATIONS="${MAX_ITERATIONS:-100}"
MAX_ERRORS="${MAX_ERRORS:-10}"
MAX_TOKENS="${MAX_TOKENS:-10000000}"
TIME_LIMIT_SECONDS="${TIME_LIMIT_SECONDS:-28800}"
MAX_CONSECUTIVE_FAILURES="${MAX_CONSECUTIVE_FAILURES:-3}"

ITERATION=0
CONSECUTIVE_FAILURES=0
START_TIME=$(date +%s)

init_dirs() {
    mkdir -p "${CONTEXT_DIR}" logs
    touch "${ERROR_LOG}" "${PROGRESS_LOG}" "${TOKEN_LOG}"
    [ ! -f "${CHECKPOINT_FILE}" ] && echo '{"iteration": 0}' > "${CHECKPOINT_FILE}"
}

log_info() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] INFO: $*" | tee -a "${PROGRESS_LOG}"; }
log_error() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: $*" | tee -a "${ERROR_LOG}"; }

build_context() {
    cat <<CTX
=== ITERATION ${ITERATION}/${MAX_ITERATIONS} ===
Time: $(( $(date +%s) - START_TIME ))s / ${TIME_LIMIT_SECONDS}s
Failures: ${CONSECUTIVE_FAILURES}/${MAX_CONSECUTIVE_FAILURES}

=== SPEC QUEUE ===
$(head -50 specs/README.md 2>/dev/null || echo "No specs")

=== RECENT ERRORS ===
$(tail -5 "${ERROR_LOG}" 2>/dev/null || echo "None")

=== DECISION MATRIX ===
- Tests >= 80%: mark done
- Tests >= 60%: defer fixes  
- Tests < 60%: fix now (max 5 iter)
- Build fails: STOP

=== YOUR ACTION ===
Assess spec queue, make decision, use tools (read_file, edit_file, bash, update_spec_status)
CTX
}

call_llm() {
    curl -s -X POST "${LLAMA_API}/v1/chat/completions" \
        -H "Content-Type: application/json" \
        -d @- <<EOF
{
  "model": "${MODEL}",
  "temperature": ${TEMPERATURE},
  "messages": [
    {"role": "system", "content": "You are an autonomous coding agent. Use tools to interact with code."},
    {"role": "user", "content": $(echo "$1" | jq -Rs .)}
  ],
  "tools": [
    {"type": "function", "function": {"name": "read_file", "parameters": {"type": "object", "properties": {"path": {"type": "string"}}, "required": ["path"]}}},
    {"type": "function", "function": {"name": "edit_file", "parameters": {"type": "object", "properties": {"path": {"type": "string"}, "old_str": {"type": "string"}, "new_str": {"type": "string"}}, "required": ["path", "old_str", "new_str"]}}},
    {"type": "function", "function": {"name": "bash", "parameters": {"type": "object", "properties": {"command": {"type": "string"}}, "required": ["command"]}}},
    {"type": "function", "function": {"name": "update_spec_status", "parameters": {"type": "object", "properties": {"spec_number": {"type": "string"}, "new_status": {"type": "string", "enum": ["Planned", "In Progress", "Done"]}}, "required": ["spec_number", "new_status"]}}}
  ]
}
EOF
}

execute_tool() {
    local tool=$(echo "$1" | jq -r '.function.name')
    local args=$(echo "$1" | jq -r '.function.arguments')
    
    case "$tool" in
        read_file)
            cat "$(echo "$args" | jq -r '.path')" 2>&1
            ;;
        edit_file)
            python3 -c "
import sys, json
args = json.loads('$args')
with open(args['path'], 'r') as f: content = f.read()
content = content.replace(args['old_str'], args['new_str'], 1)
with open(args['path'], 'w') as f: f.write(content)
print('Edited', args['path'])
" 2>&1
            ;;
        bash)
            eval "$(echo "$args" | jq -r '.command')" 2>&1
            ;;
        update_spec_status)
            python3 -c "
import re, json
args = json.loads('$args')
with open('specs/README.md', 'r') as f: content = f.read()
content = re.sub(r'(\| *'+args['spec_number']+r' *\|[^|]*\|)[^|]*', r'\1 '+args['new_status']+' ', content)
with open('specs/README.md', 'w') as f: f.write(content)
print('Updated spec', args['spec_number'])
" 2>&1
            ;;
    esac
}

main() {
    init_dirs
    
    if ! curl -s "${LLAMA_API}/health" >/dev/null 2>&1; then
        log_error "LLM server not reachable at ${LLAMA_API}"
        exit 1
    fi
    
    log_info "Starting autonomous loop"
    
    while [ $ITERATION -lt $MAX_ITERATIONS ]; do
        ITERATION=$((ITERATION + 1))
        log_info "=== ITERATION $ITERATION ==="
        
        context=$(build_context)
        response=$(call_llm "$context")
        
        if [ $? -ne 0 ]; then
            log_error "LLM call failed"
            ((CONSECUTIVE_FAILURES++))
            sleep 10
            continue
        fi
        
        # Execute tools
        echo "$response" | jq -c '.choices[0].message.tool_calls[]?' 2>/dev/null | while read -r tool; do
            execute_tool "$tool" || log_error "Tool failed"
        done
        
        echo '{"iteration": '$ITERATION'}' > "${CHECKPOINT_FILE}"
        sleep 3
    done
    
    log_info "Loop ended. Iterations: $ITERATION"
}

[ "${BASH_SOURCE[0]}" = "${0}" ] && main "$@"
