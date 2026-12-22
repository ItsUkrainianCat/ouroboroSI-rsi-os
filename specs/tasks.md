# tasks.md — Phased Implementation Roadmap

## Phase 0 — Foundation, Governance & Isolation
- [x] Stand up the public context-engineering tree (`scripts/bootstrap_repo.sh --in-place`) and open a pull request into `main`.
- [ ] Enable branch protection on `main` after merge (require CI, no force-push).
- [ ] Configure `PreToolUse` / host permission hooks mirroring `policy/trust.json` and `policy/capability-table.json`.
- [ ] Provision isolated evaluator (`~/.ouroboros-eval-isolated/`) under separate OS UID / read-only bind-mount / microVM.
- [x] Implement `scripts/ci-guard.sh` (honesty labels, secret hygiene) and `scripts/verify-all-hosts.mjs` (context-file pickup check).
- [x] Add GitHub Actions CI for markdown links/lint, shellcheck, honesty guard, and host context files.
- [ ] Extend CI with Lean `lake build --wfail`, Rust `clippy`/`test`, SPDX-2.3 SBOM, and in-toto/Sigstore signing when those toolchains are required for a change.

## Phase 1 — Ring 0 Control Plane & Context Virtualization
- [ ] Scaffold `@metaharness` workspace (`harness analyze-repo . --scaffold`, `harness doctor`, schema-checked `harness score`).
- [ ] Implement ADR-047 4-gate utility decision loop + hash-chained receipts in `crates/kernel`.
- [ ] Wire `context-mode` hooks (`PreToolUse`, `PostToolUse`, `UserPromptSubmit`, `PreCompact`, `SessionStart`) across installed hosts.
- [ ] Validate all 10 host adapters (real-runtime headless check on 7+ hosts; document RVM bare-metal & interactive Copilot manually).

## Phase 2 — Ring 1 Quad-Tier Memory & Safety Firewall
- [ ] Configure `obsidian-brain` v0.1.0 loopback-only systemd units (`IPAddressDeny=any`, `IPAddressAllow=127.0.0.0/8`), `AIDefence` verification, and sync exclusion for `data.json`.
- [ ] Build `servers/fact-engine` MCP `2026-07-28` stateless stub with honest benchmark harness (confirm `<100 ms` target locally).
- [ ] Wire `RuVector` (`.rvf` + witness chains) + `Ruflo` (`AgentDB` + `SONA`/`Brain` + `rvfOptimizer`) + `rupixel` (`MiniLM` + `CLIP` on HNSW/IVF-Flat).
- [ ] Implement dual-LLM content quarantine extractor and test RAG/memory-poisoning suite (OWASP LLM01:2026).

## Phase 3 — Ring 2 Ouroboros Compiler & Bounded Evolution
- [ ] Integrate `REA-RE` (`morluto/rea`) MCP read-only server with mandatory path/line-number citation schema.
- [ ] Port `ruvn` 6-agent linear pipeline (`scout -> ... -> citer`) enforcing Grade A/B filter.
- [ ] Containerize `AI-Scientist-v2` with PID/network isolation and shims mitigating upstream bugs #122–#127, #133, #67.
- [ ] Wire `@metaharness/darwin` + `@metaharness/flywheel` + `@metaharness/redblue` against frozen-epoch benchmarks and held-out suites.
- [ ] Validate `scripts/ouroboros_live_swap.sh` (`--dry-run` + fault-injection rollback) with `dlopen` ABI guard.

## Phase 4 — Lean 4 Proof-Carrying Kernel & Verification Pipeline
- [ ] Pin `leanprover/lean4:v4.32.0` and build `lean/Ring0/OuroborosKernel.lean` with `lake build --wfail`.
- [ ] Integrate `lean4checker`, `Comparator`/`SafeVerify`, and project-wide `#print axioms` CI check banning `sorry`/`admit`/`native_decide`.
- [ ] Prototype Charon + Aeneas extraction on one pure `crates/kernel` receipt-hashing module; document extraction gaps.
- [ ] Stand up `h1`-style simple proving loop (plus optional Pantograph / Axle server) for iterative tactic repair.

## Phase 5 — Inference-Native OS (`leanvllm` / SGLang) & `REA-Evo` Model Optimization
- [ ] Validate `engine/vllm_kernel_hook.py` against target vLLM V1 `BatchUpdate` layout (or port to Model Runner V2 `LogitsContext`).
- [ ] Stand up SGLang v0.5.22 + RadixAttention + HiCache L3 (`Mooncake`/`3FS`/`NIXL`) or LMCache MP coordinator benchmark.
- [ ] Benchmark EAGLE-3/SpecForge speculative decoding and BitNet b1.58 / NVFP4 / Octave KV 3-bit memory-headroom trade-offs.
- [ ] Build `REA-Evo` model-pruning/fusion/quantization loop evaluated on held-out accuracy + GPU telemetry.

## Phase 6 — Bare-Metal, Hardware-Level `REA-RE`, DSL & Symbiotic HCI
- [ ] Build `hdl/riscv-rea` audit script targeting open-source RISC-V core (`RV64GC` / `Ibex` / `Rocket Chip` / `VexRiscv`) + Verilator simulation harness.
- [ ] Synthesize baseline custom instruction extension via Yosys + NextPNR (iCE40 / ECP5 / Artix-7 target; timing/area regression).
- [ ] Prototype `compiler/dsl-ir` e-graph (`egglog`/EquiForge-style) kernel fusion pass respecting effect-safe extraction limits.
- [ ] Implement `services/bluefin-tui/bluefin_focus.py`, Eww bar, `inotifywait` systemd units, Galaxy S24 KWGT/Tasker sync, Whisper/Piper/Kokoro Brain Buddy, and `rss_pipe_with_pixels.py`.
- [ ] Import `crates/wifi-veil-sim` maintaining `SYNTHETIC / L0` CI honesty checks and separate hardware ADR-110 ESP32-C6 track.

