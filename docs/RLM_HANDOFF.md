# RLM_HANDOFF.md — Recursive context handoff and continuation

This protocol adapts recursive-language-model ideas from [FORGE-RLM](https://github.com/ItsUkrainianCat/FORGE-RLM) and the public RLM pattern: keep a large workspace outside the prompt, inspect it programmatically, recurse only when needed, and leave a compact continuation for the next call.

FORGE-RLM describes RLM as useful for large or noisy context and recursive sub-model analysis, with explicit budgets (`max_iters`, `max_llm_calls`, `max_output_chars`) and a preference for stopping when more calls add little information. This repository applies that pattern to **multi-agent, multi-session engineering**, without vendoring FORGE-RLM code.

Credit: [ItsUkrainianCat/FORGE-RLM](https://github.com/ItsUkrainianCat/FORGE-RLM). See [FORGE_RLM.md](FORGE_RLM.md).

## Roles

| Role | Responsibility |
| :--- | :--- |
| Root agent | Holds the human goal, reads `AGENTS.md` + `STATUS.md` + `docs/HANDOFF.md`, decomposes work |
| Sub-agent | Receives one bounded subgoal, a file allow-list, and a budget |
| Deterministic tools | `scripts/ci.sh`, compilers, tests — preferred over another model call |
| Next session | Rehydrates only from committed continuation files, not from chat memory |

## Continuation record

Every session writes the YAML block in [HANDOFF.md](HANDOFF.md):

- `root_goal` — unchanged human objective
- `active_subgoal` — the single Rule-of-1 task
- `loaded_manuals` — files actually read
- `open_questions` / `contradictions`
- `budget_note` — remaining steps, cost, or stop reason
- `next_action` — exact first step for the successor

Also update [STATUS.md](../STATUS.md), [NEXT_STEPS.md](../NEXT_STEPS.md), and [tasks.json](../tasks.json).

## Decomposition rules

1. Understand the goal from `AGENTS.md` and `STATUS.md`.
2. Inspect the repository; do not preload every manual.
3. Reduce the task to one falsifiable change.
4. Decompose only if the change spans independent leaves.
5. Retrieve the matching `docs/` manual or `specs/` contract.
6. Delegate independent leaves; keep shared contracts in the root agent.
7. Verify with deterministic commands.
8. Synthesize a short handoff.
9. Calibrate claims as measured / inferred / unknown.
10. Stop when the Definition of Done is met or the budget is exhausted.

## Budget and stop

- Prefer `bash scripts/ci.sh` and file reads over recursive model calls.
- Do not recurse to rewrite governance, evaluators, or Ask-First files.
- If three attempts fail to improve a check, stop and diagnose (missing toolchain, bad spec, contaminated eval) instead of prompt-tuning in a loop.
- A continuation is successful when the next agent can start from `next_action` without rediscovering the tree.

## What this is not

This protocol does not run FORGE-RLM, DSPy, or a live RLM interpreter. It is a context-engineering contract so Claude Code, Codex, Gemini CLI, Cursor, Copilot, OpenCode, and local agents can share one workspace.
