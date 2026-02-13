#!/bin/bash
echo "🤖 Autonomous Mode Quick Start"

setup() {
    [ ! -f .env.autonomous ] && cp autonomous.env.template .env.autonomous && echo "✅ Created .env.autonomous"
    mkdir -p .ai-context logs
    echo '{"iteration": 0}' > .ai-context/checkpoint.json
    echo "✅ Directories initialized"
}

test_run() {
    [ ! -f .env.autonomous ] && echo "❌ Run setup first" && return 1
    source .env.autonomous
    MAX_ITERATIONS=1 ./autonomous-dev-loop.sh
}

start() {
    [ ! -f .env.autonomous ] && echo "❌ Run setup first" && return 1
    source .env.autonomous
    nohup ./autonomous-dev-loop.sh > autonomous.out 2>&1 &
    echo "✅ Started (PID: $!)"
}

case "${1:-menu}" in
    setup) setup ;;
    test) test_run ;;
    start) start ;;
    stop) pkill -f autonomous-dev-loop.sh && echo "Stopped" ;;
    status) pgrep -f autonomous-dev-loop.sh && echo "Running" || echo "Not running" ;;
    logs) tail -f .ai-context/progress.log ;;
    *)
        echo "1) Setup  2) Test  3) Start  4) Stop  5) Status  6) Logs"
        read -p "Choice: " c
        case $c in
            1) setup ;;
            2) test_run ;;
            3) start ;;
            4) pkill -f autonomous-dev-loop.sh ;;
            5) pgrep -f autonomous-dev-loop.sh || echo "Not running" ;;
            6) tail .ai-context/progress.log ;;
        esac
        ;;
esac
