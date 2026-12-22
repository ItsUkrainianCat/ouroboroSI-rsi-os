---
name: ouroboros-self-mod
description: Run a shadow-compiled, gated self-modification across Ring 0/1/2 modules with PreCompact state freeze, verification gates, and rollback. Apply ONLY when editing runnable OS/harness code, MCP servers, or adapters. Do NOT apply to documentation-only edits, isolated read-only research, or policy files requiring human voice/S24 signature.
---
# Ouroboros Live Self-Modification Procedure

1. Confirm target is NOT in `Ask First` / protected set (`specs/000-constitution.md`, `policy/`, `eval-isolated/`, `lean/Ring0/OuroborosKernel.lean`). If protected, halt and request human-intent approval over AG-UI / Voice / S24.
2. Snapshot active trajectory (`PreCompact` hook via `context-mode` when mounted).
3. Clone target into an isolated shadow workspace (`/tmp/ouroboros_shadow_<ts>`) or Firecracker/Kata sandbox. Never mutate live files in place.
4. Apply patch inside shadow workspace. Run deterministic gates: build, unit tests, `harness doctor`, `harness score` (branch on `typeof out.schema === 'string'` vs `=== 1`), `scripts/ci-guard.sh` (once added in Phase 0), and `lake build --wfail` if Lean files changed.
5. Run empirical regression checks against epoch-frozen tasks (never touch held-out evaluator dirs).
6. Run `bash scripts/ouroboros_live_swap.sh <target>` (backup current -> atomic swap -> health check -> auto-rollback on non-zero exit/stderr fault).
7. Record Ed25519 receipt hash, files touched, and verdict in `docs/HANDOFF.md`, then trigger `SessionStart` hydration.

