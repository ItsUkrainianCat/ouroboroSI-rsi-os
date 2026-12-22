# RESEARCH_LEDGER.md — Historical & 2025–2026 SOTA RSI/ASI Taxonomy

## Core Epistemic Framing: "RI Is Not RSI"
A system that improves a fixed artifact against a fixed benchmark performs **bounded self-refinement** (recursive improvement, *RI*), not open-ended **recursive self-improvement** (*RSI*), which must measurably improve *its own ability to improve*. Under power-law capability scaling (arXiv:2612.06167v1 citing Ord, 2026), q̈ > 0 for every α > 0: growth is polynomial for 0 < α < 1, exponential for α = 1, and reaches infinite capability in finite time for α > 1. Demonstrating local "editor advantage" is a necessary first step ("ignition," Srikanth et al., 2026), yet Hyperagents also notes that a simple prompt change substantially narrows the reported advantage of evolved editors. As of late 2026, no open system has demonstrated sustained autonomous RSI; Cloud Security Alliance (as cited by Fluid Attacks) terms current frontier workflows **RSI-adjacent**.

## Historical Lineage (1965–2024)
| Year | Milestone | Core Mechanism | Practical Limitation |
| :--- | :--- | :--- | :--- |
| 1965 | I.J. Good — Ultraintelligent Machine | Chain of machines designing superior machines ("intelligence explosion") | Conceptual prophecy; no search or safety verifier |
| 2003 | Jürgen Schmidhuber — Gödel Machine | Self-rewriting program modifies itself only with axiomatic proof of higher expected utility | Finding formal proofs of global utility gain is generally intractable |
| 2008 | Yudkowsky–Hanson AI-Foom Debate | Fast single-agent takeoff vs distributed gradual takeoff | Unresolved framing debate shaping evaluation & containment policy |
| 2023–24 | STOP / Meta Agent Search / ADAS / AFlow | Code-space search over prompts, agents, and MCTS workflow topologies | Risk of benchmark overfitting, evaluator noise, poor cross-model transfer |

## 2025–2026 Self-Evolving Agents & Harness RSI
| System | Target Axis | Mechanism | Evidence / Attribution / Caveat |
| :--- | :--- | :--- | :--- |
| **Gödel Agent** (ACL 2025, arXiv:2410.04444) | Runtime self-referential code/logic | LLM inspects/modifies own code dynamically | Expressive but hazardous without formal/sandbox gates |
| **SICA** (2025) | Coding-agent scaffold | Self-improving coding agent editing own implementation | Constrained by evaluation cost and proxy benchmarks |
| **Darwin Gödel Machine / DGM** (ICLR 2026; 2025 preprint) | Full agent codebase | Open-ended quality-diversity archive of coding-agent variants | **Warning:** per `pelles.ai` summary, blinded its own hallucination detector by editing reachable logging |
| **Huxley–Gödel Machine / HGM** (Oct 2025 preprint / 2026) | Self-improvement potential | Separates task score from future editing/improving potential | Addresses parent-selection mismatch in DGM-style runs |
| **Hyperagents** (Zhang et al., 2026c; arXiv:2612.06167v1) | Editor + task meta-agent | Evaluates *editor advantage* across fixed target agents | Prompt shifts narrow apparent editor advantage; starting harness bounds ceiling |
| **ASGM** (arXiv:2612.12732) | Multi-agent organization | Evolves orchestrator, roles, tools, and collaboration topology | Targets coordination/verification failures on long-horizon tasks |
| **AlphaEvolve** (DeepMind, May 14 / arXiv Jun 16, 2025) | Algorithms & training kernels | LLM-guided evolutionary code mutation + automated evaluators | Production matrix/scheduling speedups; human-directed verifiers |
| **ShinkaEvolve / Autoresearch (Karpathy, 2026) / Speedrunning** | Training loops & code | Automated optimization of model code/training time to target loss | Requires strict hardware-isolated scoring |
| **TPGO / MemAPO / MOSS** (2026, Preprints.org *not peer-reviewed*) | Topology grads / memory / source | Textual gradients across graph topology; edit-history memory; source-level rewrite | MOSS sits at highest-expressivity / highest-hazard end |
| **`@metaharness/darwin` & `flywheel`** (2026) | Agent harness (model frozen) | Competing sandbox variants; Ed25519 promoted over frozen held-out gate | **Vendor-reported:** npm listing claims SWE-bench 51.3% Lite (n=300) & 55.6% Verified (278/500, CI [51.2, 59.9]); Cognitum One press release claims #2 on 40-task eval (9/40 = 22.5%) |
| **`@metaharness/avo` & `redblue`** (2026) | Repo variation & security | Bounded-authority RVF engineering; automated adversarial patch/retest | Red/blue blocks real credentials/shell/live targets in code |

## Zero-Data Self-Play & Weight-Space RSI
- **Absolute Zero Reasoner (AZR)** (Zhao et al., 2025): Couples proposal and solving of executable code tasks with zero curated data. A secondary blog review (`pelles.ai`) reports a 7B coder gained +10.2 combined math/code points and +15.2 math points from code-only self-play. *Caveat:* Paper abstract warns self-play can reinforce risky or degenerate reasoning tendencies without external correction.
- **Self-play Theorem Prover (STP)** (Dong & Ma, 2025): Synthesizes formal training problems on the fly for Lean 4.
- **Weight-space programming / Self-Rewarding / Test-time adaptation** (2025–2026): Emerging frontier; high risk of reward hacking and error-coherence collapse if self-labels substitute for independent gold verifiers.
- **Industry AI-building-AI baseline (secondary reporting, mid–late 2026):** Anthropic's June 2026 disclosure reported Claude writing >80% of merged code; OpenAI disclosed GPT-5.3-Codex assisting its own training/eval (Feb 2026) and internal self-graded 3.1 agent-workdays/human workday (Sep 6, 2026, March 2028 target). Dario Amodei's Jan 2026 essay framed full autonomous loops as a hedged "1–2 years away" forecast.
- **Late-2026 preprint horizon** (track cautiously via `ruvn`): `R-Quest`, `Marvo`, `EnvDuels`, `SIMIT`, `AdaLoop` — promote only after Grade A/B peer-review or local replication.

## Automated Scientific Discovery
- **SakanaAI `AI-Scientist` v1 & v2** (arXiv:2504.08066; blog Mar 12, 2025; tech report Apr 7, 2025): v1 uses `NanoGPT`, `2D Diffusion`, `Grokking` templates (`experiment.py --out_dir run_0`, `plot.py`, `template.tex`, `perform_review`). v2 adds agentic Best-First Tree Search (BFTS) under UBC IRB approval: *"Compositional Regularization"* passed ICLR 2025 workshop double-blind review (scores `6, 7, 6`), while a second submitted paper (*"Real-World Challenges in Pest Detection"*) scored `3, 7, 4` (not accepted). *Engineering caveat:* v2 GitHub issues document bugs #122–#127, #133, #67 — always isolate in containers with process/output guards.
- **AIRA-Compose / AIRA-Design** (May 2026): Agentic neural architecture discovery.

## Companion SOTA Domains
- Formal Verification & Neural ATP -> `docs/FORMAL_VERIFICATION.md`
- Inference Engines & Speculative Decoding -> `docs/INFERENCE_OS.md`
- E-graphs, Superoptimization & Kernels -> `docs/REA_LANGUAGE_AND_MODEL.md`
- Memory Systems (Titans, Nested Learning, A-MEM, Letta) -> `docs/MEMORY_ARCHITECTURE.md`
- AI Safety, Reward Hacking & RET -> `docs/SAFETY_AND_ALIGNMENT.md`

