#!/usr/bin/env bash
# scripts/bootstrap_repo.sh — Scaffold the public ouroboroSI-rsi-os tree
set -euo pipefail

IN_PLACE=0
REPO_NAME="ouroboroSI-rsi-os"
if [ "${1:-}" = "--in-place" ]; then
  IN_PLACE=1
elif [ -n "${1:-}" ]; then
  REPO_NAME="$1"
fi

VAULT_ROOT="${VAULT_ROOT:-$HOME/Vault-Root}"
EVAL_ROOT="${EVAL_ROOT:-$HOME/.ouroboros-eval-isolated}"
CREATE_LOCAL_STATE="${CREATE_LOCAL_STATE:-0}"

ROOT_DIR="$REPO_NAME"
if [ "$IN_PLACE" -eq 1 ]; then
  ROOT_DIR="."
fi

echo "[1/7] Ensuring repository directory tree: $ROOT_DIR"
mkdir -p "$ROOT_DIR"/{.github/instructions,.github/workflows,.github/ISSUE_TEMPLATE,.cursor/rules,.codex,.opencode,.gemini,.claude/skills/ouroboros-self-mod,.claude/skills/lean-proof-loop,specs,docs/adrs,docs/source,policy,scripts,lean/Ring0,crates/kernel,crates/wifi-veil-sim,engine,servers/fact-engine,services/bluefin-tui,services/rss-ingest,services/voice-bridge,hdl/riscv-rea,compiler/dsl-ir,harness/hosts}

if [ "$CREATE_LOCAL_STATE" = "1" ]; then
  echo "[2/7] Creating isolated evaluator root OUTSIDE agent writable workspace: $EVAL_ROOT"
  mkdir -p "$EVAL_ROOT"/{frozen-benchmarks,held-out-private,audit-logs,known-good-baselines}
  chmod 700 "$EVAL_ROOT"
  echo "[3/7] Creating local Vault-Root cognitive memory hierarchy: $VAULT_ROOT"
  mkdir -p "$VAULT_ROOT"/{00_RSS_Inbox,01_AI_Chats,02_Research_Dossiers,03_Visual_Assets,99_RVF_Store,Brain/Pi}
else
  echo "[2/7] Skipping isolated evaluator creation (set CREATE_LOCAL_STATE=1 on a maintainer machine)"
  echo "[3/7] Skipping Vault-Root creation (set CREATE_LOCAL_STATE=1 on a maintainer machine)"
fi

echo "[4/7] Ensuring .gitignore exists"
if [ ! -f "$ROOT_DIR/.gitignore" ]; then
  cat << 'EOF' > "$ROOT_DIR/.gitignore"
# Secrets & tokens — NEVER commit (global ~/.metaharness/ must stay outside repo)
.env
.env.*
*.pem
*.key
*credentials*
.obsidian/plugins/obsidian-brain/data.json
.metaharness/

# Isolated evaluator / held-out sets — MUST remain outside repo
eval-isolated/
*.heldout.jsonl

# Runtime stores & large artifacts
*.rvf
*.rvf.wal
.swarm/
*.sqlite
*.sqlite-wal
*.sqlite-shm
target/
node_modules/
.lake/build/
__pycache__/
*.so
*.asc
*.bin

# Enforce dependency-free leaf crate hygiene (mirroring ruvnet/RuView wifi-veil)
crates/wifi-veil-sim/Cargo.lock
EOF
fi

echo "[5/7] Ensuring default-deny MCP template exists (never auto-enable remote)"
if [ ! -f "$ROOT_DIR/.mcp.example.json" ]; then
  cat << 'EOF' > "$ROOT_DIR/.mcp.example.json"
{
  "schema": "mcp-2026-07-28-stateless",
  "defaultPolicy": "deny",
  "mcpServers": {
    "context-mode": {
      "transport": "stdio",
      "command": "npx",
      "args": ["-y", "context-mode"],
      "enabled": true,
      "timeoutMs": 30000
    },
    "obsidian-brain": {
      "transport": "streamable-http",
      "url": "http://127.0.0.1:9876",
      "enabled": false,
      "notes": "Requires systemd IPAddressDeny=any + IPAddressAllow=127.0.0.0/8"
    },
    "fact-engine": {
      "transport": "stdio",
      "command": "node",
      "args": ["servers/fact-engine/dist/index.js"],
      "enabled": false,
      "notes": "UNVERIFIED local interface stub — implement before enabling"
    },
    "rea-re": {
      "transport": "stdio",
      "command": "npx",
      "args": ["-y", "rea"],
      "enabled": false,
      "notes": "Reverse Engineer Anything (morluto/rea) read-only inspection scope"
    }
  }
}
EOF
fi

echo "[6/7] Optional: initialize RuVector RVF store manually after auditing package provenance"
if command -v npx >/dev/null 2>&1; then
  echo "  (Skipped auto-download; run manually once audited: npx -y ruvector@0.3.3 rvf create \"$VAULT_ROOT/99_RVF_Store/knowledge-base.rvf\")"
fi

echo "[7/7] Git status"
if [ "$IN_PLACE" -eq 0 ]; then
  cd "$REPO_NAME"
fi
if [ ! -d .git ]; then
  git init -b main
fi
echo "Next steps:"
echo "  1. Read AGENTS.md, STATUS.md, NEXT_STEPS.md, and docs/HANDOFF.md."
echo "  2. Run: bash scripts/ci.sh"
echo "  3. Push to the public GitHub repository and enable branch protection on main."
echo "=== BOOTSTRAP COMPLETE ==="
