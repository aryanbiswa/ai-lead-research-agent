#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ -x ".venv/bin/python" ]; then
  PY=".venv/bin/python"
elif command -v python3 >/dev/null 2>&1; then
  PY="python3"
elif command -v python >/dev/null 2>&1; then
  PY="python"
else
  echo "Python 3 was not found. Please install Python 3.10+ first."
  exit 1
fi

if ! "$PY" -c "import flask, requests, bs4, trafilatura, ddgs, openpyxl, dotenv, pypdf, rapidfuzz" >/dev/null 2>&1; then
  echo "Setting up virtual environment and installing dependencies..."
  if [ ! -x ".venv/bin/python" ]; then
    "$PY" -m venv .venv
  fi
  PY=".venv/bin/python"
  "$PY" -m pip install -r requirements.txt
fi

if [ ! -f ".env" ] && [ -f ".env.example" ]; then
  cp .env.example .env
fi

exec "$PY" app.py --open
