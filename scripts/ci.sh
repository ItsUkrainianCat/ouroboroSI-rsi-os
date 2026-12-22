#!/usr/bin/env bash
# scripts/ci.sh — Local and GitHub Actions entrypoint
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "[ci] markdown links and lint"
python3 scripts/check_markdown.py

echo "[ci] honesty guard"
bash scripts/ci-guard.sh

echo "[ci] host context files"
node scripts/verify-all-hosts.mjs

echo "[ci] shellcheck"
if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/*.sh
else
  echo "[ci] shellcheck is required" >&2
  exit 1
fi

echo "[ci] python syntax"
python3 -m py_compile engine/vllm_kernel_hook.py scripts/check_markdown.py

echo "[ci] json"
python3 - << 'PY'
import json
from pathlib import Path
for rel in [
    "tasks.json",
    "policy/trust.json",
    "policy/capability-table.json",
    ".mcp.example.json",
    ".gemini/settings.json",
    ".opencode/opencode.json",
]:
    json.loads(Path(rel).read_text(encoding="utf-8"))
print("json PASS")
PY

echo "[ci] PASS"
