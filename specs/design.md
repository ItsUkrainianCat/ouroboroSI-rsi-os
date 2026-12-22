# design.md — Unified Cross-Paradigm System Design

## Architecture Spine
All four tracks share **one control-plane contract**:
1. **Ring 0 (Microkernel & Scheduler):** `@metaharness/kernel` (Rust -> WASM/NAPI) + `@metaharness/harness` (ADR-047 deterministic decision engine) + `context-mode` (SQLite FTS5 paging) + `OpenBot` (FIFO swarm IPC) + optional `leanvllm`/SGLang inference-native backend.
2. **Ring 1 (Cognitive Memory Bus):** Quad-Tier `~/Vault-Root/` extended with `Titans`/`Nested Learning` fast-memory hooks, `Letta` sleep-time consolidation, `@metaharness/field-memory` (`contract_schema: 1`, fail-closed), and tamper-evident `.rvf` witness chains.
3. **Ring 2 (Ouroboros Compiler & Evolution):** `REA-RE` (`morluto/rea` + `REA-Prompts`) -> `ruvn` (6-agent Grade A/B gate) -> `AI-Scientist-v2` (sandboxed BFTS) + `@metaharness/darwin` / `@metaharness/flywheel` / `ASGM` / `AZR` -> Formal Gate (Lean 4 / Aeneas / Verus / Kani) -> `OpenBot` deployment.
4. **Ring 3 (Symbiotic HCI, Supply Chain & Edge):** Bluefin OS container layers + `bluefin_focus.py` + Eww + Galaxy S24 KWGT/Tasker + Whisper/Piper/Kokoro Brain Buddy + `rss_pipe_with_pixels.py` + `ESP32-C6` (`ADR-110`) paired with `SYNTHETIC/L0` `wifi-veil` simulation model.

## Core Data Flows & Isolation Boundaries
- **Untrusted Ingest Flow:** External source -> Quarantined Extractor LLM (zero tools, strict JSON schema) -> `AIDefence` PII/injection screen -> `00_RSS_Inbox/` or `.rvf` witness store (tagged `UNTRUSTED_DATA` + provenance).
- **Self-Modification Flow:** `REA-RE` AST/binary map -> Shadow workspace/microVM -> `REA-Evo` / `AI-Scientist-v2` / `darwin` mutation -> Static tests + `lake build --wfail` + `lean4checker` + `redblue` adversarial test -> Frozen-epoch held-out evaluator (out-of-band UID) -> In-toto link attestation + Sigstore Cosign + human-intent signature (if `Ask First`) -> `ouroboros_live_swap.sh`.
- **Inference-Native Syscall Flow (Out-of-Band):** Prompt + Prefix/Radix cache -> Model generates `<SYS_CALL>{json}</SYS_CALL>` -> Stop trigger / vLLM `LogitsProcessor` observes boundary token -> External capability-scoped scheduler validates schema + `trust.json` -> Executes inside Firecracker/gVisor -> Re-prefills `<SYS_RESULT>` into shared KV cache (HiCache/RadixAttention).

## Inter-Component Contracts
- **C-FFI / ABI:** Lean 4 `@[export]` emits C-ABI symbols linked into versioned `.so` libraries loaded via `dlopen` with ABI version check and epoch-based refcount drain (no unload while frames active).
- **Tool Bus:** MCP `2026-07-28` stateless JSON-RPC 2.0 over stdio or OAuth-2.1 Streamable HTTP; every request carries full auth/tenant scope (no sticky sessions).
- **Swarm Bus:** A2A v1.0 Agent Cards (`/.well-known/agent-card.json`), JSON-RPC/gRPC/HTTP+JSON, SSE task updates.
- **UI Bus:** AG-UI event stream driving Eww/TUI/S24 approval cards and Brain Buddy audio prompts.
- **Identity & Witnessing:** AGNTCY W3C DID + verifiable-credential badges anchored in ADR-011 witness manifests and Ed25519 promotion lineage.

## Failure & Degraded Modes
- `obsidian-brain` unreachable -> fail closed (queue note locally, do NOT bypass `AIDefence`).
- `field-memory` `contract_schema != 1` -> fail closed, require explicit migration.
- `harness score` vs `metaharness score` schema mismatch -> hard error, never default missing fields to `0`.
- `RET` reward-hacking monitor score crosses threshold -> pause rollout, capture hidden-state trace, trigger human review + monitor recalibration check.

