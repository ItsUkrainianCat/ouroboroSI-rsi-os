@AGENTS.md

Pickup: read `STATUS.md`, `NEXT_STEPS.md`, `tasks.json`, and `docs/HANDOFF.md` before editing.

## Claude Code Specific
- Use Plan Mode before editing `lean/`, `policy/`, `crates/kernel/`, or `specs/000-constitution.md`.
- Invoke progressive skills in `.claude/skills/ouroboros-self-mod/SKILL.md` and `.claude/skills/lean-proof-loop/SKILL.md` only when matching the task.
- Remember: `CLAUDE.md` is context, **not** enforced authorization. Hard denials belong in `PreToolUse` hooks and host permission rules.
- Put personal verbosity/style preferences in gitignored `CLAUDE.local.md` or `~/.claude/CLAUDE.md`, never here.
- When `context-mode` is installed, prefer consolidated scripts (`ctx_execute`) over dozens of individual file reads ("Think in Code" pattern).

