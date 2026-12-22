# requirements.md — EARS Acceptance Criteria

Notation: EARS (*Easy Approach to Requirements Syntax*: Ubiquitous, Event-driven `WHEN`, State-driven `WHILE`, Unwanted `IF/THEN`, Optional `WHERE`).

## R1 — Ring 0 Cognitive Microkernel & MetaHarness Control Plane
- **R1.1 (Ubiquitous):** The microkernel SHALL decouple orchestration, routing, memory, and trajectories from hardcoded model calls, supporting 10 host adapters (`claude-code`, `codex`, `copilot`, `github-actions`, `hermes`, `openclaw`, `opencode`, `pi-dev`, `rvm`, `prime-agent`).
- **R1.2 (Event-driven):** WHEN a context-compaction interrupt (`PreCompact`) fires, the kernel SHALL target snapshotting the 15 notebook-specified session event categories into a priority-tiered SQLite FTS5 payload under 2048 bytes (`p95 <= 30 ms` lookup budget on `ctx_search` per `context-mode` ADR-0009).
- **R1.3 (Event-driven):** WHEN any step completes, the harness SHALL emit a hash-chained receipt `{runId, step, inputHash, outputHash, prevHash, thisHash, agent, model, costUsd, latencyMs, verdict}`.
- **R1.4 (Unwanted):** IF an MCP tool configuration requests undeclared shell, filesystem-write, or external network authority, THEN the gateway SHALL deny execution and log the violation.

## R2 — Live Self-Modification & Ouroboros Compiler (Ring 2)
- **R2.1 (Event-driven):** WHEN `REA-RE` analyzes a codebase or binary, every architectural claim SHALL cite exact file paths, line numbers (or binary offsets), and epistemic label (`observed`/`measured`/`inferred`/`unknown`).
- **R2.2 (Ubiquitous):** Research synthesis via `ruvn` SHALL pass through the 6-agent linear pipeline (`scout -> web-searcher -> source-grader -> synthesizer -> fact-checker -> citer`) where the synthesizer consumes only Grade A (primary, under ~2 yrs) and Grade B (reputable secondary, under ~5 yrs) sources.
- **R2.3 (Unwanted):** IF an empirical candidate from `AI-Scientist-v2` triggers a worker failure, corrupts `template.tex`, lacks an explicit `experiment_data.npy` schema manifest, or emits cleanup SIGTERMs, THEN the sandbox supervisor SHALL contain the fault without aborting sibling nodes or host processes.
- **R2.4 (Event-driven):** WHEN a hot-swap emits any build or runtime error on `stderr`, `OpenBot`/swap-daemon SHALL revert automatically to the known-good snapshot and enqueue the trace for repair.

## R3 — Formal Verification Track (Lean 4 `v4.32.0`)
- **R3.1 (Ubiquitous):** Verified kernel patches SHALL compile under `leanprover/lean4:v4.32.0` with `lake build --wfail` and pass clean-clone checking (`lean4checker`/`Comparator`/`SafeVerify`) with only Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **R3.2 (Unwanted):** IF a candidate patch weakens `TrustBoundary`, allows `fts5SnapshotBytes > 2048`, drops `todoActive`, promotes `synthetic` to `live`, or contains `sorry`/`admit`/`native_decide`, THEN the build gate SHALL reject it.
- **R3.3 (Optional):** WHERE Rust code is translated via Charon/Aeneas, the pipeline SHALL record non-extractable functions and runtime assumptions in an explicit trust manifest.

## R4 — Inference-Native OS Track (`leanvllm` / SGLang)
- **R4.1 (Ubiquitous):** Hot-path token scheduling, block allocation, and request routing SHALL be architected for lock-free compiled execution (Rust/C++) outside Python's GIL.
- **R4.2 (Event-driven):** WHEN a vLLM V1/V2 `LogitsProcessor` detects a structured system-call delimiter, the engine SHALL dispatch execution **out-of-band** to the sandboxed host scheduler and re-inject validated results via prefix/radix cache rather than blocking the forward pass or mutating GPU KV tensors unsafely.
- **R4.3 (Optional):** WHERE multi-tier KV caching is deployed, the runtime SHALL support SGLang RadixAttention + HiCache L3 (`Mooncake Store`, `3FS`, `NIXL`) or LMCache MP coordinator with Pin/Unpin/Delete APIs.

## R5 — Model, Assembly, Hardware & DSL Evolution (`REA-Evo`)
- **R5.1 (Optional):** WHERE `REA-Evo` compresses an existing model into a `lean model`, it SHALL evaluate structural pruning, operator fusion/layer folding, mixed-precision/ternary quantization (`BitNet b1.58`), and static dependency stripping against held-out accuracy + hardware latency metrics.
- **R5.2 (Unwanted):** IF an assembly optimization violates calling conventions, cache-line atomicity, or W^X protection, THEN the verifier SHALL reject it; live Ring 0 replacement SHALL use immutable dispatch/functor pointers or `dlopen` `.so` libraries.
- **R5.3 (Optional):** WHERE hardware evolution targets RISC-V FPGA/ASIC, synthesized RTL SHALL pass Verilator simulation and Yosys/NextPNR timing/area checks before bitstream generation.

## R6 — Cognitive Memory, Protocols, Safety & HCI
- **R6.1 (Ubiquitous):** Quad-Tier `~/Vault-Root/` memory (`L1 FACT stub`, `L2 obsidian-brain` loopback-only + `AIDefence`, `L3 RuVector .rvf / Ruflo AgentDB + SONA + Brain`, `L4 rupixel MiniLM+CLIP`) SHALL fail closed if `AIDefence` screening is unreachable.
- **R6.2 (Ubiquitous):** External protocol interfaces SHALL implement stateless MCP `2026-07-28`, A2A v1.0, AG-UI, and AGNTCY DID badges. IBM ACP SHALL NOT be implemented.
- **R6.3 (Event-driven):** WHEN `obsidian-brain` operates locally, systemd units SHALL restrict traffic to loopback (`IPAddressDeny=any`, `IPAddressAllow=127.0.0.0/8`), and Obsidian Sync exclusions SHALL protect `data.json`.
- **R6.4 (Ubiquitous):** HCI surfaces (Bluefin Rich TUI, Wayland Eww, Galaxy S24 KWGT/Tasker, Voice Brain Buddy) SHALL reflect `%TODO_ACTIVE` ("Rule of 1") via `inotifywait` or WebSocket/AG-UI events and pause `Ask First` actions for explicit user approval.
- **R6.5 (Ubiquitous):** `wifi-veil` simulations SHALL display `SYNTHETIC / L0 — never jamming` and pass `ci-guard.sh` before merge.

