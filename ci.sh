#!/usr/bin/env bash
# Складання і тестування на Linux/macOS: venv -> pip -> pytest -> dist/ -> smoke
set -euo pipefail
cd "$(dirname "$0")"

PY="${PYTHON:-python3}"
fail() { echo "ERROR: $1 failed" >&2; exit 1; }

echo "== configure =="
"$PY" --version || fail configure
if [ ! -x .venv/bin/python ]; then
  "$PY" -m venv .venv || fail configure
fi
VPY=.venv/bin/python

echo "== install =="
"$VPY" -m pip install --disable-pip-version-check -q -r requirements.txt || fail install

echo "== test =="
"$VPY" -m pytest || fail test

echo "== build =="
mkdir -p dist
cp src/hello.py dist/hello.py || fail build

echo "== smoke =="
OUT="$("$VPY" dist/hello.py)" || fail smoke
echo "$OUT"
[ "$OUT" = "Hello, World!" ] || fail smoke

echo "BUILD OK: dist/hello.py"
