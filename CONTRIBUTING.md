# CONTRIBUTING.md

Both human engineers and autonomous coding agents follow the same contribution rules.

1. **Pickup first:** Read [AGENTS.md](AGENTS.md), [STATUS.md](STATUS.md), [NEXT_STEPS.md](NEXT_STEPS.md), and [docs/HANDOFF.md](docs/HANDOFF.md).
2. **Spec-first:** Any architectural change opens or updates an ADR in `docs/adrs/` and a matching EARS requirement in `specs/requirements.md` before code changes.
3. **One concern per branch/PR:** Keep diffs focused. Autonomous edits should use isolated git worktrees.
4. **Evidence over assertion:** Every PR includes exact commands executed, exit codes, and provenance tags (`SYNTHETIC` / `EMULATED` / `LIVE`). Unverified claims are labeled `unknown`.
5. **Honesty check:** No PR may remove `SYNTHETIC / L0` labels, silence linter or Lean warnings (`--wfail`), bypass `scripts/ci-guard.sh`, or alter evaluator isolation.
6. **Signed promotions:** Promoted flywheel candidates require lineage signatures, SPDX-2.3 SBOM, in-toto attestations, and human-intent approval when touching Ask-First paths.
7. **FORGE-RLM credit:** If you adapt recursive-harness or AIDE-inspired search ideas, cite [FORGE-RLM](https://github.com/ItsUkrainianCat/FORGE-RLM) and do not copy large source trees.
8. **Public hygiene:** Do not commit secrets, personal paths, home-network details, or held-out evaluator data.

## Workflow

1. Create a branch from `main`.
2. Make the change and run `bash scripts/ci.sh`.
3. Update `STATUS.md`, `NEXT_STEPS.md`, `tasks.json`, and `docs/HANDOFF.md`.
4. Open a pull request using the template.

Ask-First files require explicit human approval before edit. See [AGENTS.md](AGENTS.md).
