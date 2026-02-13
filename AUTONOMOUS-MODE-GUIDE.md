# Autonomous Mode Guide

## Setup

### 1. Start LLM Server

**llama.cpp:**
```bash
llama-server --model qwen3-coder-70b.gguf --ctx-size 32768 --jinja --port 8080
```

**Ollama:**
```bash
ollama serve
ollama run qwen3-coder:70b
```

### 2. Configure

```bash
cp autonomous.env.template .env.autonomous
vim .env.autonomous
```

Settings:
- `LLAMA_API` - Server URL (default: http://localhost:8080)
- `AUTONOMOUS_MODEL` - Model name (qwen3-coder:70b)
- `TEMPERATURE` - 0.3 for code generation
- `MAX_ITERATIONS` - 100 for overnight runs

### 3. Test

```bash
source .env.autonomous
MAX_ITERATIONS=1 ./autonomous-dev-loop.sh
cat .ai-context/progress.log
```

## How It Works

Each iteration (3 seconds):
1. Build context (specs + errors + changes)
2. Call LLM with tool definitions
3. Execute tools (read, edit, bash)
4. Check safety limits
5. Save checkpoint

## Decision Matrix

- Tests ≥80% → Mark done, proceed
- Tests ≥60% → Defer fixes, create followup
- Tests <60% → Fix now (max 5 iterations)
- Build fails → STOP

## Tools

**read_file** - Read source
```json
{"path": "src/app.js"}
```

**edit_file** - Modify code
```json
{"path": "src/app.js", "old_str": "port = 3000", "new_str": "port = process.env.PORT || 3000"}
```

**bash** - Run commands
```json
{"command": "npm test"}
```

**update_spec_status** - Update queue
```json
{"spec_number": "001", "new_status": "Done"}
```

## Monitoring

```bash
# Progress
tail -f .ai-context/progress.log

# Errors
tail -f .ai-context/errors.log

# Status
./quick-start-autonomous.sh status

# Stop
pkill -f autonomous-dev-loop.sh
```

## Troubleshooting

**"LLM server not reachable"**
```bash
curl http://localhost:8080/health
# Restart with --jinja flag
llama-server --model model.gguf --ctx-size 32768 --jinja --port 8080
```

**"old_str not found"**
- Lower temperature (TEMPERATURE=0.2)
- Use better model
- Provide better context

**"Too many errors"**
```bash
cat .ai-context/errors.log
echo "" > .ai-context/errors.log
./autonomous-dev-loop.sh
```

## Performance

### Models

| Model | Tokens/sec | Quality | RAM |
|-------|-----------|---------|-----|
| qwen3-coder:70b | 15-20 | Excellent | 40GB |
| qwen3-coder:8b | 50-80 | Good | 5GB |
| deepseek-coder:33b | 25-35 | Excellent | 20GB |

### Temperature

- 0.1 - Very deterministic (critical code)
- 0.3 - Recommended (code generation)
- 0.5 - More creative (exploration)

### Context Size

- 8192 - Minimal (faster)
- 32768 - Standard (recommended)
- 131072 - Maximum (if supported)

## Resume from Checkpoint

```bash
cat .ai-context/checkpoint.json  # Check last state
./autonomous-dev-loop.sh         # Resumes automatically
```

## Advanced

### Multiple Projects

```bash
cd /project-a && ./autonomous-dev-loop.sh &
cd /project-b && ./autonomous-dev-loop.sh &
```

### Custom Safety Limits

```bash
MAX_ITERATIONS=200 TIME_LIMIT_SECONDS=14400 ./autonomous-dev-loop.sh
```
