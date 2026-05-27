#!/bin/bash

cd "$(dirname "$0")"

if [ ! -f ".venv/bin/python" ]; then
    echo "Setting up virtual environment..."
    python3 -m venv .venv
    .venv/bin/pip install --quiet -r _app/requirements.txt
    echo "Setup complete."
    echo ""
fi

PYTHON_CMD=".venv/bin/python"

(sleep 2 && open "http://127.0.0.1:8787") &

echo "MD Manager starting..."
echo "Browser URL: http://127.0.0.1:8787"
echo ""
echo "Keep this window open while using MD Manager."
echo "Press Ctrl+C to stop the server."
echo ""

"$PYTHON_CMD" _app/run_server.py

echo ""
echo "MD Manager stopped."
