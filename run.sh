#!/usr/bin/env sh
# Запуск застосунку на Linux/macOS
cd "$(dirname "$0")" || exit 1
exec python3 src/hello.py "$@"
