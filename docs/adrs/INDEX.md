# docs/adrs/INDEX.md — Architectural Decision Register

| ADR | Decision | Status | Core Rationale |
| :--- | :--- | :--- | :--- |
| ADR-001 | Plain Markdown `AGENTS.md` canonical + `@AGENTS.md` `CLAUDE.md` bridge | Accepted | Broadest 2026 multi-tool reach; stays under Codex 32 KiB cap; avoids frontmatter drift |
| ADR-002 | Split `REA-RE` (`morluto/rea`) from `REA-Evo` | Accepted | Resolves notebook acronym collision cleanly |
| ADR-003 | Default-deny MCP `2026-07-28` (stateless) + A2A v1.0 + AG-UI + AGNTCY; **ban IBM ACP** | Accepted | ACP merged into A2A (Aug 2025); stateless MCP removes sticky-session attack/scaling issues |
| ADR-004 | Enforce `SYNTHETIC` vs `LIVE` provenance state machine (`wifi-veil` L0) | Accepted | Mirrors `RuView` ADR-295 & `ci-guard.sh` honesty contract |
| ADR-005 | Out-of-reach `~/.ouroboros-eval-isolated/` + frozen-epoch rotation + outcome scoring | Accepted | Counters DGM self-blinding, Hugging Face July 2026 break-in, and proxy gaming |
| ADR-006 | Dual-LLM quarantine + mandatory fail-closed `AIDefence` | Accepted | Mitigates OWASP LLM01:2026 RAG/MCP/memory indirect prompt injection |
| ADR-007 | Pin Lean 4 `v4.32.0` + `lean4checker`/`SafeVerify` + 5-assumption disclosure | Accepted | Avoids Aeneas/Mathlib version drift and catches spoofed proofs / kernel caveats |
| ADR-008 | Ban raw `mprotect(RWX)` + `rep movsb` in Ring 0; use functor pointers / `dlopen` `.so` | Accepted | Complies with multicore x86 modification safety, W^X, and Intel CET |
| ADR-009 | Out-of-band tool dispatch for vLLM V1/V2 `LogitsProcessor` | Accepted | Prevents blocking forward pass or corrupting paged KV tensors |
| ADR-010 | Containerize `AI-Scientist-v2` inside Firecracker/Kata microVMs w/ bug shims | Accepted | Contains issues #122–#127/#133/#67 (notably #123 host-wide SIGTERM) |
| ADR-011 | SLSA + in-toto 3.1.0 + Sigstore + **human intent binding** | Accepted | Closes "provenance without intent" gap for high-blast-radius edits |
| ADR-012 | `harness score` vs `metaharness score` strict schema-type branching | Accepted | Prevents silent `0`-default bugs across incompatible JSON scorecards |

