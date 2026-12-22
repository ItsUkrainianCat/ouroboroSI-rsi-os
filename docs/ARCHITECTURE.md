# ARCHITECTURE.md — Unified 4-Ring Cognitive OS

## Overview
`ouroboros-rsi-os` separates probabilistic model proposals from deterministic operating-system execution using four privilege rings inspired by classical microkernels and hardened by MetaHarness ADR-047.

| Ring | Role | Core Subsystems | Isolation / Trust Level |
| :--- | :--- | :--- | :--- |
| **Ring 0** | Cognitive Microkernel & Scheduler | `@metaharness/kernel` (Rust->WASM/NAPI), `@metaharness/harness` (ADR-047), `context-mode` (SQLite FTS5 paging; transcript notes 17 coding hosts), `OpenBot` (FIFO swarm IPC), optional `leanvllm`/SGLang kernel, Lean 4 `VerifiedLivePatch` | Highest (immutable `TrustBoundary`; signed `dlopen` / dispatch swaps only) |
| **Ring 1** | Quad-Tier Memory Bus | `~/Vault-Root/`: L1 `FACT` stub, L2 `obsidian-brain` + `AIDefence`, L3 `RuVector` (`.rvf`) + `Ruflo` (`AgentDB`, `SONA`, `Brain`, `rvfOptimizer`), L4 `rupixel` (`MiniLM` + `CLIP`), plus `Titans`/`Nested Learning`/`field-memory` | Loopback-only (`127.0.0.1`), fail-closed screening, writer-provenance tagged |
| **Ring 2** | Ouroboros Self-Mutating Compiler | `REA-RE` (`morluto/rea` + `REA-Prompts`), `ruvn` (6-agent Grade A/B gate), `AI-Scientist-v2` (sandboxed BFTS), `@metaharness/darwin` / `flywheel` / `avo` / `redblue`, `REA-Evo`, `ASGM`, `AZR` | Ephemeral shadow workspace + gVisor/Firecracker/Kata sandbox; NO write access to Ring 0 live or `~/.ouroboros-eval-isolated/` |
| **Ring 3** | Symbiotic HCI, Supply Chain & Edge | Bluefin OS container layers, `bluefin_focus.py` Rich TUI, Wayland Eww, `inotifywait` systemd, Galaxy S24 KWGT/Tasker, Whisper+Piper/Kokoro Brain Buddy, `rss_pipe_with_pixels.py`, ESP32-C6 (`ADR-110`), `wifi-veil` (`SYNTHETIC/L0`) | User-facing approval plane; human intent signature authority |

## Deterministic Control-Plane Invariant (ADR-047)
In `@metaharness/harness`, single-agent loops fail because reasoning, tools, memory, routing, safety, evaluation, and recovery collapse into one loop. Every OS step executes a 10-step run lifecycle governed by:

`decision = argmax utility(action)`
`utility = quality - latency_cost - token_cost - risk_penalty + confidence_bonus`

Execution gate: `confidence >= threshold AND risk <= budget AND cost <= budget AND verification == pass`.

Every step emits a hash-chained receipt:
`{ runId, step, inputHash, outputHash, prevHash, thisHash, agent, model, costUsd, latencyMs, verdict }`.

## Zero-Downtime Self-Modification Loop
1. **Introspect (`REA-RE`):** Map AST, manifests (`package.json`, `Cargo.toml`, `pyproject.toml`, `Dockerfile`), or binaries with exact file/line citations.
2. **Freeze (`context-mode`):** `PreCompact` targets serializing 15 event categories (tasks, decisions, file edits, git ops, errors, etc.) into `<2 KB` priority-tiered SQLite FTS5 snapshot (transcript design target).
3. **Shadow Compile & Verify:** Clone module into isolated sandbox -> apply edit -> `AI-Scientist-v2` / `darwin` benchmark -> `npm/cargo/pytest` + `harness doctor` + `harness score` (checking schema discriminator) + Lean `lake build --wfail` (if formal).
4. **Gate & Attest:** Check `~/.ouroboros-eval-isolated/` outcome improvement on held-out tasks -> generate in-toto link + Sigstore Cosign signature -> pause for human intent approval if `Ask First`.
5. **Atomic Swap:** Swap versioned `.so` via `dlopen` (or immutable functor pointer / atomic dir rename) — never raw RWX byte patching.
6. **Hydrate & Rollback:** `SessionStart` restores state via BM25 (`p95 <= 30 ms` target per ADR-0009). Any `stderr` fault triggers automatic rollback via `OpenBot` / `ouroboros_live_swap.sh`.

## MetaHarness Host Matrix (10 Hosts)
1. `claude-code` (`CLAUDE.md` + `.claude/`)
2. `codex` (`AGENTS.md` + `.codex/config.toml`)
3. `copilot` (`.github/copilot-instructions.md` + `.github/instructions/*.instructions.md`)
4. `github-actions` (CI workflow recipes)
5. `opencode` (`.opencode/opencode.json` v1.17 shape: `mcp.<id> = {type, command:[...], enabled}` + top-level `permission`)
6. `pi-dev` (`AGENTS.md` discovery)
7. `hermes` (`model:` + `agent.personalities`)
8. `openclaw` (`mcp.servers.<id>` with `enabled`)
9. `rvm` (bare-metal AArch64; `rvm.manifest.toml`, `capability-table.json`; not headless-verifiable)
10. `prime-agent` (added in late-2026 MetaHarness 10-host release; June 2026 guide documented 9 hosts with 7/9 headless-verified)

## Meta-Proxy v0.4.0+ Worktree Routing Tiers
Scoped to a one-way worktree fingerprint (no path/metadata leaves machine; sidecar under `~/.metaharness/meta-proxy/`):
- `critical`: Suppress automatic Power Saver and Sponsored failover.
- `standard`: Power Saver at 80% utilization; Sponsored only after exhaustion with consent.
- `economy`: Power Saver at 60% utilization; preserves consent gates.

