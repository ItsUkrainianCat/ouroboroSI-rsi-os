# ouroboros-rsi-os

Local-first, governed, **RSI-adjacent** agentic operating system and pluggable model harness unifying four execution paradigms:
1. **Ring 0–3 Live Agentic OS** (`@metaharness/kernel` + `context-mode` + `OpenBot` + Quad-Tier `~/Vault-Root/`).
2. **Formally Verified Kernel Core** (Lean 4 `v4.32.0` + Charon/Aeneas Rust-to-Lean + Verus/Kani).
3. **Bare-Metal & Custom Silicon Pipeline** (`REA-RE` / `REA-Evo` + RISC-V HDL/Chisel + Yosys/NextPNR/Verilator + DSL transmutation).
4. **Inference-Native Engine** (`leanvllm` / vLLM V1–V2 `LogitsProcessor` shim + SGLang RadixAttention/HiCache + Mooncake/LMCache + EAGLE-3 + BitNet b1.58).

> **Honesty & Provenance Notice:** No open-ended autonomous RSI system has been demonstrated publicly as of late 2026. This repository enforces strict separation between `SYNTHETIC` (e.g., `wifi-veil` L0 simulation) and `LIVE` signals, blocks reward-hacking access to evaluators, and binds high-blast-radius changes to human intent approval.

## Quick Start (Any SOTA Model or Coding Agent)
1. Read `AGENTS.md` (canonical cross-tool contract). Tool-specific bridges (`CLAUDE.md`, `GEMINI.md`, `.cursor/rules/`, `.github/copilot-instructions.md`) automatically point to it.
2. Review immutable boundaries in `specs/000-constitution.md` and task graph in `specs/tasks.md`.
3. Inspect the current cross-model status in `docs/HANDOFF.md` before modifying code.
4. Run verification before finishing any change: see `docs/BUILD_RUNBOOK.md`.

## Key Documentation
- `llms.txt` — Compact curated index for AI IDEs & RAG ingest
- `docs/ARCHITECTURE.md` — 4-ring microkernel, utility gates, and lifecycle
- `docs/RESEARCH_LEDGER.md` — 1965–2026 RSI/ASI taxonomy and evidence status
- `docs/FORMAL_VERIFICATION.md` — Lean 4 `v4.32.0`, Aeneas, ATP, and 5 trust assumptions
- `docs/INFERENCE_OS.md` — vLLM V1/V2 & SGLang HiCache inference-native OS
- `docs/SAFETY_AND_ALIGNMENT.md` — Reward hacking, RET monitoring, sandboxing, evaluator isolation
- `docs/MODEL_ADAPTERS.md` — Plugging any frontier or local model into builder & runtime loops

