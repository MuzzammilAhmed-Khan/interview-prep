#!/data/data/com.termux/files/usr/bin/bash
# Opens a file from this folder in the default browser, via the local server.
# Usage: ./open.sh [filename]   (defaults to plan.html)
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=8642
FILE="${1:-plan.html}"

bash "$DIR/serve.sh"
termux-open-url "http://127.0.0.1:$PORT/$FILE"
