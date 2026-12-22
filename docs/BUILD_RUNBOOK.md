# BUILD_RUNBOOK.md — Deterministic Verification & Release Operations

## Environment Prerequisites
- Linux workstation (Bluefin / Fedora Silverblue recommended) with Podman/Docker + Firecracker/gVisor for sandboxing.
- Node.js 20+ (22.20+/24 recommended for skills tooling), Rust stable (`cargo`/`clippy`), Python 3.11+ (`pytest`), Lean 4 `v4.32.0` (`elan`/`lake`).
- Optional GPU: NVIDIA CUDA or AMD ROCm for vLLM V1/V2 or SGLang `v0.5.22`; FPGA toolchain (`yosys`, `nextpnr-ice40`/`ecp5`, `verilator`, Scala/Chisel 6) for Phase 6.

## Standard Verification Matrix
| Target Touched | Command | Pass Criterion |
| :--- | :--- | :--- |
| Lean 4 specs | `cd lean && lake build --wfail` | Exit 0; zero `sorry`/`admit`/`native_decide`/extra `axiom`; clean-clone `lean4checker` |
| Rust `wifi-veil-sim` | `cd crates/wifi-veil-sim && cargo fmt --check && cargo clippy -- -D warnings && cargo test` | Exit 0; `ci-guard.sh` passes (Phase 0); no `Cargo.lock` tracked |
| Rust kernel | `cd crates/kernel && cargo clippy --all-targets -- -D warnings && cargo test` | Exit 0; all `unsafe` blocks documented |
| MetaHarness scaffold | `harness doctor . && harness mcp-scan .` | `HEALTHY`; default-deny MCP check clean |
| Scorecards | Parse JSON checking `typeof out.schema === 'string'` (`harness` badges) vs `out.schema === 1` (`metaharness` scorecard) | Hard-fail on unexpected schema; never default missing fields to `0` |
| Live-host verification | `node scripts/verify-all-hosts.mjs --real` (MetaHarness pattern, added Phase 0) | Verified headless hosts green; `rvm` (AArch64) & interactive `copilot` documented |
| Live swap script | `bash scripts/ouroboros_live_swap.sh <module> --dry-run` | PreCompact -> shadow test -> backup -> swap -> smoke -> rollback path verified |

## Emergency Rollback
If a live swap fails health check or emits `stderr` faults: `ouroboros_live_swap.sh` restores `$BACKUP_DIR` atomically and re-hydrates `context-mode` state. If Ring 0 cannot recover, boot previous Bluefin OS ostree deployment and load last signed baseline from `~/.ouroboros-eval-isolated/known-good-baselines/`.

