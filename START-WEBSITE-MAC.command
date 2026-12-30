#!/bin/bash
# Iconic Fitness Website launcher for macOS
cd "$(dirname "$0")" || exit 1

if command -v python3 >/dev/null 2>&1; then
  if lsof -iTCP:5500 -sTCP:LISTEN >/dev/null 2>&1; then
    open "http://127.0.0.1:5500/"
    echo "Iconic Fitness is already running at http://127.0.0.1:5500/"
    exit 0
  fi
  echo "Starting Iconic Fitness at http://127.0.0.1:5500/"
  (sleep 1; open "http://127.0.0.1:5500/") &
  python3 -m http.server 5500
else
  echo "Python 3 was not found. Opening the static HTML file directly."
  open "index.html"
fi
