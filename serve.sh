#!/data/data/com.termux/files/usr/bin/bash
# Starts the local file server in the background.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PIDFILE="$DIR/.serve.pid"
PORT=8642

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "Already running (PID $(cat "$PIDFILE")) at http://127.0.0.1:$PORT/"
    exit 0
fi

nohup node "$DIR/serve.js" >"$DIR/.serve.log" 2>&1 &
echo $! > "$PIDFILE"
sleep 1

if kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    echo "Started (PID $(cat "$PIDFILE")) at http://127.0.0.1:$PORT/"
else
    echo "Failed to start. Check $DIR/.serve.log"
    rm -f "$PIDFILE"
fi
