#!/usr/bin/env bash
# scripts/ouroboros_live_swap.sh — Transactional Live Hot-Swap Gate w/ Auto-Rollback
set -euo pipefail

TARGET_MODULE="${1:-}"
MODE="${2:---live}"

if [ -z "$TARGET_MODULE" ] || [ ! -d "$TARGET_MODULE" ]; then
  echo "Usage: $0 <target_module_dir> [--dry-run|--live]" >&2
  exit 2
fi

case "$TARGET_MODULE" in
  *specs/000-constitution*|policy|./policy|*policy/*|*eval-isolated*|*Ring0/OuroborosKernel*)
    echo "[BLOCKED] Protected Ask First path. Requires signed human-intent approval." >&2
    exit 10
    ;;
esac

TS="$(date -u +%Y%m%dT%H%M%SZ)"
SHADOW_DIR="/tmp/ouroboros_shadow_${TS}"
BACKUP_DIR="/tmp/ouroboros_backup_${TS}"
SWAPPED=0

rollback() {
  local rc=$?
  if [ "$SWAPPED" -eq 1 ] && [ -d "$BACKUP_DIR" ]; then
    echo "[ROLLBACK] Fault detected (exit $rc). Restoring $BACKUP_DIR -> $TARGET_MODULE" >&2
    rsync -a --delete "$BACKUP_DIR/" "$TARGET_MODULE/" || true
  fi
  rm -rf "$SHADOW_DIR"
  exit "$rc"
}
trap rollback ERR INT TERM

echo "[RING 0] 1. Freezing trajectory state (context-mode PreCompact, if installed)..."
if command -v npx >/dev/null 2>&1 && npx --no-install context-mode --version >/dev/null 2>&1; then
  npx --no-install context-mode hook PreCompact || echo "  (warning: PreCompact hook skipped)"
fi

echo "[RING 2] 2. Cloning into shadow workspace: $SHADOW_DIR"
cp -a "$TARGET_MODULE" "$SHADOW_DIR"

echo "[RING 2] 3. Running static honesty, formal, and test gates inside shadow..."
if [ -f "scripts/ci-guard.sh" ]; then
  bash scripts/ci-guard.sh "$SHADOW_DIR"
fi

if find "$SHADOW_DIR" -name '*.lean' -print -quit | grep -q .; then
  # Fast pre-filter (strips '--' line comments; run #print axioms + lean4checker for authoritative check)
  LEAN_HITS=""
  while IFS= read -r lf; do
    HIT="$(sed 's/--.*$//' "$lf" | grep -nE '\b(sorry|admit|native_decide|axiom)\b' || true)"
    if [ -n "$HIT" ]; then
      LEAN_HITS="${LEAN_HITS}\n${lf}:\n${HIT}"
    fi
  done < <(find "$SHADOW_DIR" -name '*.lean')
  if [ -n "$LEAN_HITS" ]; then
    printf "[FAIL] Forbidden Lean token detected:%b\n" "$LEAN_HITS" >&2
    exit 20
  fi
  if [ -f "$SHADOW_DIR/lakefile.lean" ] || [ -f "$SHADOW_DIR/lakefile.toml" ]; then
    (cd "$SHADOW_DIR" && lake build --wfail)
  fi
  if command -v lean4checker >/dev/null 2>&1 && [ -f "$SHADOW_DIR/lakefile.lean" ]; then
    (cd "$SHADOW_DIR" && lean4checker)
  fi
fi

if [ -f "$SHADOW_DIR/Cargo.toml" ]; then
  (cd "$SHADOW_DIR" && cargo clippy --all-targets -- -D warnings && cargo test)
fi

if [ -f "$SHADOW_DIR/package.json" ]; then
  (cd "$SHADOW_DIR" && npm test)
fi

if command -v harness >/dev/null 2>&1 && [ -f "$SHADOW_DIR/package.json" ]; then
  harness doctor "$SHADOW_DIR"
  SCORE_JSON="$(harness score "$SHADOW_DIR" 2>/dev/null || true)"
  if [ -n "$SCORE_JSON" ]; then
    node -e '
      const raw = process.argv[1];
      const out = JSON.parse(raw);
      if (typeof out.schema === "string") {
        console.log("[SCORE] harness badge schema:", out.schema);
      } else if (out.schema === 1) {
        console.log("[SCORE] metaharness numeric scorecard schema: 1");
      } else {
        console.error("[FAIL] Unexpected score schema:", typeof out.schema, out.schema);
        process.exit(21);
      }
    ' "$SCORE_JSON"
  fi
fi

if [ "$MODE" = "--dry-run" ]; then
  echo "[DRY-RUN] All shadow gates passed. No live module modified."
  rm -rf "$SHADOW_DIR"
  exit 0
fi

echo "[RING 0] 4. Backing up live module -> $BACKUP_DIR and swapping atomically..."
cp -a "$TARGET_MODULE" "$BACKUP_DIR"
SWAPPED=1
rsync -a --delete "$SHADOW_DIR/" "$TARGET_MODULE/"

echo "[RING 0] 5. Post-swap smoke check & SessionStart hydration..."
if [ -f "$TARGET_MODULE/Cargo.toml" ]; then
  (cd "$TARGET_MODULE" && cargo test --quiet)
fi
if command -v npx >/dev/null 2>&1 && npx --no-install context-mode --version >/dev/null 2>&1; then
  npx --no-install context-mode hook SessionStart || true
fi

trap - ERR INT TERM
rm -rf "$SHADOW_DIR"
echo "=== LIVE HOT-SWAP COMPLETE (backup retained at $BACKUP_DIR) ==="

