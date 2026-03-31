#!/usr/bin/env bash
set -e

PROJECT_ROOT="$HOME/project-nullify"

echo "[+] Creating project structure..."

mkdir -pv "$PROJECT_ROOT"/{scripts,configs,sources,logs,build}

echo "[+] Structure created:"
tree -L 1 "$PROJECT_ROOT" || ls "$PROJECT_ROOT"

echo "[+] Done."
