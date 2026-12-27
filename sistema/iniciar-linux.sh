#!/bin/sh
cd "$(dirname "$0")/../app" || exit 1
command -v python3 >/dev/null || { echo "Instale o python3."; exit 1; }
(sleep 1; xdg-open http://localhost:8765/ >/dev/null 2>&1) &
exec python3 -m http.server 8765 --bind 127.0.0.1
