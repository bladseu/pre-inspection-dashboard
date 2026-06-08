#!/bin/zsh
cd "$(dirname "$0")"
PORT="${PORT:-8088}"
echo "Starting dashboard at http://localhost:${PORT}"
echo "Press Ctrl+C to stop."
python3 -m http.server "$PORT" --bind 0.0.0.0

