# crates/kernel/AGENTS.md — Rust Kernel Package

- Build & test: `cargo test --all-targets && cargo clippy --all-targets -- -D warnings`.
- Quarantine all `unsafe` blocks (MMIO, DMA, FFI) with a `// SAFETY:` invariant statement; target zero `unsafe` in scheduler, capability, and receipt logic.
- Emit hash-chained receipts (`runId`, `step`, `inputHash`, `outputHash`, `prevHash`, `thisHash`, `agent`, `model`, `costUsd`, `latencyMs`, `verdict`) matching ADR-047.
- Keep bounded-model-checking harnesses (`Kani`) or functional specs (`Verus` / Aeneas-compatible subset) isolated from external I/O crates.

