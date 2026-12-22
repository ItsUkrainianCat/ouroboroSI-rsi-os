# HANDOFF.md — Cross-Model Session Continuity Log

Update at the end of every agent session so the next model (Claude, Codex, Gemini, DeepSeek, Cursor, Copilot, OpenCode, or local vLLM/SGLang) resumes with zero re-discovery waste. Follow the continuation record in [RLM_HANDOFF.md](RLM_HANDOFF.md). Also update [STATUS.md](../STATUS.md), [NEXT_STEPS.md](../NEXT_STEPS.md), and [tasks.json](../tasks.json).

## Latest Snapshot

- **Timestamp (UTC):** 2026-12-22
- **Active Branch / Worktree Tier:** `cursor/ouroboros-context-repo-dbcf` / `critical`
- **Active Human Focus (`%TODO_ACTIVE`, Rule of 1):** Land the public context-engineering repository and keep Phase 0 isolation work next.
- **Last Model / Host:** Cursor cloud agent building from the Gemini blueprint plus FORGE-RLM concepts
- **Completed:** Root context files, SDD specs, subsystem manuals, ADR index, proposed policy stubs, Lean/vLLM/swap stubs, public OSS docs, sponsorship docs, FORGE-RLM map, RLM handoff protocol, CI scripts
- **Pending Next Task:** [NEXT_STEPS.md](../NEXT_STEPS.md) item 1 — host permission hooks mirroring policy stubs
- **Known Unverified / Blockers:** `FACT` (`fact-engine`) has no external repo; `wifi-veil` remains `SYNTHETIC/L0`; original notebook binary was unreadable; Lean/Rust/MetaHarness toolchains may be absent on a given host
- **Commands Last Run & Exit Status:** Recorded in the pull request for this foundation change; re-run `bash scripts/ci.sh` on pickup
- **Files Requiring Human Approval Before Edit:** `specs/000-constitution.md`, `policy/*.json`, `policy/rvm.manifest.toml`, `lean/Ring0/OuroborosKernel.lean`

## Continuation record (RLM-style)

```yaml
root_goal: Governed RSI-adjacent OS and harness
active_subgoal: Phase 0 host permission hooks
loaded_manuals:
  - AGENTS.md
  - STATUS.md
  - NEXT_STEPS.md
  - specs/tasks.md
open_questions:
  - Which host hooks are available on the next agent machine?
contradictions: []
budget_note: Do not start evolution loops before evaluator isolation
next_action: Implement or document PreToolUse hooks for the active host
```
