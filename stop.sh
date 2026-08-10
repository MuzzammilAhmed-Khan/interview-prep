#!/data/data/com.termux/files/usr/bin/bash
# Stops the local file server.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PIDFILE="$DIR/.serve.pid"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    kill "$(cat "$PIDFILE")"
    echo "Stopped."
else
    echo "Not running."
fi
rm -f "$PIDFILE"
