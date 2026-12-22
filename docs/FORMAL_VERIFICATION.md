# FORMAL_VERIFICATION.md — Proof-Carrying Lean 4 OS & Verified Rust

## Why Lean 4 for Live Self-Modification
Empirical tests (`npm test`, `cargo test`) and LLM reviews (`perform_review`) reveal bugs on tested inputs, never their absence across all states. **Lean 4** (pinned `leanprover/lean4:v4.32.0`, stable July 13, 2026) combines Dependent Type Theory, homoiconic metaprogramming (parser/elaborator/tactics written in Lean itself), and native C code emission with deterministic reference counting—turning Ring 0 invariants (`TrustBoundary`, `<2 KB` snapshot bound, ADHD "Rule of 1", bisimulation equivalence across `PreCompact`/`SessionStart`) into compile-time obligations.

## Dual Verification Strategy
1. **Write-in-Lean (Ring 0 Spec & Small State Machines):** Core transition logic, capability proofs, and FNV-1a/witness-chain checks reside in `lean/Ring0/`, exporting C-ABI symbols via `@[export]` (and binding external C via `@[extern]`) compiled to versioned `.so` libraries loaded via `dlopen`.
2. **Verify-Existing-Rust (Performance & Systems Code):**
   - **Kani:** Automated bounded model checking for quick panic/bounds checks.
   - **Verus / Creusot:** Full functional correctness inside Rust (used with HAMR on seL4 Rust drivers).
   - **Charon + Aeneas -> Lean 4:** Translates safe Rust MIR into pure functional Lean 4 (used in Microsoft SymCrypt SHA-3 / ML-KEM, July 13, 2026, and Certora Lusterna). *Known extraction limits (Runtime Verification, May 18, 2026):* generic trait bounds require monomorphization; external crates are opaque to Charon; `while` loops become recursive functions needing explicit termination measures; `u128` casts require careful proof work; cross-repo Lean version drift (Aeneas/Hax/ArkLib/CompPoly/Mathlib4 `BitVec.toNat_pow` collisions) mandates single-toolchain pinning.

## Lessons from seL4 (2025–2026)
- seL4 maintains binary-level correctness and security proofs (AArch64 security proofs completed July 24, 2026; RISC-V functional correctness porting to AArch64 under DARPA PROVERS, June 1, 2026; seL4 15.0.0 Microkit boot-time domain schedule, May 21, 2026).
- High-assurance targets (Common Criteria EAL7, ISO 26262 ASIL-D, DO-178C + DO-333) layer memory-safe Rust + formal architectural contracts (HAMR+Verus, isolating only minimal `unsafe` blocks for MMIO/DMA). Adopt seL4's **architecture-split** lesson to cut proof-maintenance cost across self-modifications.

## Neural Theorem Proving & Prover Harness Architecture
| System / Tool | Role | Reported Benchmark / Engineering Insight |
| :--- | :--- | :--- |
| **DeepSeek-Prover-V2** | Open Lean 4 prover (subgoal decomp + RL) | 88.9% miniF2F (self-reported); ProofGate passed all 438 audited items with zero hard failures or `native_decide` |
| **Kimina-Prover-72B** | RL Lean 4 prover (+ Kimina Lean Server HTTP) | 92.2% miniF2F (self-reported); warm mathlib server cuts check latency |
| **Goedel-Prover-V2 / Architect** | Open prover + dependency blueprint | 88.1–90.4% miniF2F (note minor arXiv `pass@184` vs README `Pass@192` discrepancy flagged by ProofGate) |
| **AlphaProof / Seed-Prover / Aristotle / Leanstral 1.5** | Frontier neural ATP | Hybrid RL + search (AlphaProof closed-source) |
| **DSP+** (NeurIPS 2025, Lean `v4.17.0-rc1`) | Draft–Sketch–Prove + Aesop + Lean Copilot | 80.7% miniF2F, 32.8% ProofNet, 24/644 PutnamBench without retraining |
| **`h1` Simple Harness** (Sep 2026 preprint) | Unstructured LLM + validator retry loop | PutnamBench (672): 598 solves w/ DeepSeek V4 Flash (~$1.08/prob) vs Goedel-Architect pass@4 (597, ~$1.47); 642 w/ Gemini 3.1 Pro ($6.32 vs $5.80). **Start with simple retry loops first.** |
| **Pantograph** (arXiv:2410.16429, TACAS 2025) | M2M Lean 4 interaction API | Decouples metavariables and supports tactic backtracking for MCTS |
| **Axle** (arXiv:2606.26442v1) | 14 Lean 4 metaprograms | Proof verification, lemma extraction, deterministic repair/simplification |
| **`lean4checker` / `Comparator` / `SafeVerify`** | Strict external verifiers | Catch environment-manipulation and spoofed-import attacks |
| **ProofGate** (OpenReview) | Faithfulness/alignment/vacuity audit | Flags ~15.2% misalignment on DeepSeek miniF2F-test at SBERT threshold τ = 0.40 (doubles by τ = 0.45 — read qualitatively) |

**Expectation Calibration (VeriContest, Oct 2026 — arXiv:2610.03994):** At commit `b9657ed` (1007 Rust problems; later restructured to 1006), GPT-5.5 pass@1 scored `CodeGen` = 92.18%, `SpecGen` = 48.31%, **`ProofGen` = 13.95%**, `End2End` = 5.29%. Proof generation—not coding—is the throughput bottleneck; budget iterative compute accordingly (Rust-Prover ultimately solved all 1325 theorems with Lean 4).

## Mandatory Guardrail: The 5 Lean Trust Assumptions (Certora, 2026)
Every proof accepted by Ring 0 MUST document:
1. **Statement matches intent:** Kernel cannot detect flawed specs (e.g., unsigned wrap-around, missing empty-state liveness condition). Require adversarial LLM spec review + property-based tests against mutant inputs.
2. **Model matches reality:** Distributed message delays, crashes, Byzantine peers, and clock drift must be modeled explicitly or excluded loudly.
3. **Translation fidelity:** Charon/Aeneas or manual rewrites are trusted components; verify translated programs on test vectors.
4. **Proof completeness:** `#print axioms` checks only reachable dependencies of *one* target — run project-wide scans banning `sorry`, `admit`, `native_decide`, custom `axiom`, PLUS clean-clone `lean4checker`/`Comparator`/`SafeVerify`.
5. **Lean kernel & runtime soundness:** Not infallible — in July 2026 a bug allowed a fake Collatz "disproof" through the Lean 4 kernel (~1 hr patch), and fuzzing found a heap buffer overflow in the Lean 4 runtime beneath verified `lean-zip`. Cross-check critical proofs and sandbox compiled runtime binaries!

