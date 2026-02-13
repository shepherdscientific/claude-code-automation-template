# 🌙 Autonomous Mode

Run development autonomously using local LLMs via llama.cpp.

## Quick Start

```bash
# 1. Start LLM server
llama-server --model qwen3-coder-70b.gguf --ctx-size 32768 --jinja --port 8080

# 2. Configure
cp autonomous.env.template .env.autonomous
vim .env.autonomous

# 3. Test
source .env.autonomous
MAX_ITERATIONS=1 ./autonomous-dev-loop.sh

# 4. Run overnight
./autonomous-dev-loop.sh &
tail -f .ai-context/progress.log
```

## Features

- 🤖 Local LLM (qwen3-coder recommended)
- 💰 Free (no API costs)
- 🔒 Private (code stays local)
- 🛡️ Safe (iteration/time/error limits)
- ♻️ Resumable (checkpoints)

## Tools

- `read_file` - Read source files
- `edit_file` - Modify code
- `bash` - Run tests/builds
- `update_spec_status` - Update specs/README.md

## Monitoring

```bash
tail -f .ai-context/progress.log  # Progress
tail -f .ai-context/errors.log    # Errors
./quick-start-autonomous.sh status
```

## Models

| Model | Speed | Quality | RAM |
|-------|-------|---------|-----|
| qwen3-coder:70b | Medium | Excellent | 40GB |
| qwen3-coder:8b | Fast | Good | 5GB |
| deepseek-coder:33b | Fast | Excellent | 20GB |

See AUTONOMOUS-MODE-GUIDE.md for complete docs.
