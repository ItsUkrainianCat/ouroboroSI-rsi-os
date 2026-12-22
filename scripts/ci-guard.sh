#!/usr/bin/env bash
# scripts/ci-guard.sh — Honesty and secret-hygiene guard
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCAN_ROOT="${1:-$ROOT}"
fail=0

note_fail() {
  echo "[ci-guard] FAIL: $*" >&2
  fail=1
}

echo "[ci-guard] scanning $SCAN_ROOT"

if git -C "$ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if git -C "$ROOT" ls-files --error-unmatch crates/wifi-veil-sim/Cargo.lock >/dev/null 2>&1; then
    note_fail "crates/wifi-veil-sim/Cargo.lock must not be tracked"
  fi
  if git -C "$ROOT" ls-files | grep -E '(^|/)\.env($|\.)|credentials|eval-isolated/|\.heldout\.jsonl$' >/dev/null; then
    note_fail "tracked secret or held-out evaluator path"
  fi
fi

VEIL_DIR="$SCAN_ROOT/crates/wifi-veil-sim"
if [ -d "$VEIL_DIR" ]; then
  if ! grep -R --include='*.md' --include='*.rs' --include='*.toml' -n 'SYNTHETIC' "$VEIL_DIR" >/dev/null; then
    note_fail "wifi-veil-sim is missing SYNTHETIC labels"
  fi
  if ! grep -R --include='*.md' --include='*.rs' --include='*.toml' -n 'never jamming' "$VEIL_DIR" >/dev/null; then
    note_fail "wifi-veil-sim is missing the never jamming label"
  fi
  if grep -R --include='*.md' --include='*.rs' -nE 'LIVE (RF|hardware) validation|drives radios' "$VEIL_DIR" | grep -v 'does NOT drive radios' | grep -v 'NOT drive radios' >/dev/null; then
    note_fail "wifi-veil-sim contains live-hardware validation language"
  fi
fi

if grep -R --include='*.md' --include='*.json' --include='*.yml' --include='*.txt' -nE 'ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA |OPENSSH )?PRIVATE KEY' "$ROOT" >/dev/null; then
  note_fail "possible secret material in repository text"
fi

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "[ci-guard] PASS"
