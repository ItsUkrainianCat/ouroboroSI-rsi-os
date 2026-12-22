# 000-constitution.md — Immutable System Constitution

Changes to this file require explicit human-intent approval signed via an isolated approval device/channel (Voice Brain Buddy confirmation + S24 Tasker/hardware key). No autonomous loop may amend this file.

## Article I — Control-Plane Primacy (ADR-047)
The model proposes; the deterministic harness decides; algorithms and formal checkers verify. No action executes unless all four gates pass simultaneously:
`confidence >= threshold AND risk <= budget AND cost <= budget AND verification == pass`.

## Article II — Strict Provenance State Machine
Every measurement, sensor stream, benchmark, and research claim carries an immutable tag: `SYNTHETIC`, `EMULATED`, or `LIVE`.
- `SYNTHETIC` (including `wifi-veil` L0 reference output) may NEVER be promoted or presented as `LIVE` hardware evidence.
- Missing evidence yields `unknown` and **fails closed** — never coerced to `pass`.

## Article III — Evaluator, Logging & Rollback Isolation
All grading benchmarks, held-out task families, tamper-evident logs, reward functions, and known-good rollback baselines MUST live outside the self-modifying agent's filesystem, network, and process reach (`~/.ouroboros-eval-isolated/`).
- Evaluators stay **frozen within an epoch** and rotate deliberately **between epochs**.
- Score **outcomes** (generalization on held-out families at fixed cost), never activity counts.

## Article IV — Trust Separation & Dual-LLM Quarantine
All external inputs (web pages, RSS feeds, RAG chunks, emails, third-party MCP descriptors, git repos, persistent memory recalls) are untrusted data.
- A privileged planning model with tool access MUST NOT ingest raw untrusted bytes directly; untrusted text passes through a tool-less quarantined extractor emitting schema-validated JSON/typed objects.
- MCP tool access is **default-deny**.

## Article V — Human Focus & Intent Binding
- Active human focus follows the **"Rule of 1"** (`%TODO_ACTIVE`): autonomous background mutations must never silently drop, overwrite, or interrupt the user's single active focus task except on `Ask First` safety gates or critical faults.
- Supply-chain provenance (SLSA/in-toto/Sigstore) alone is insufficient for high-blast-radius promotion: **human intent** must be cryptographically bound to the approval artifact.

## Article VI — Non-Regression & Safe Failure
- Formal proofs reject `sorry`, `admit`, `native_decide`, and non-standard `axiom`.
- Live swaps are always transactional: backup -> atomic swap -> health verification -> automatic rollback on fault.
- `AI-Scientist-v2` and untrusted generated code execute strictly inside PID/network-isolated sandboxes (gVisor / Firecracker / Kata).

