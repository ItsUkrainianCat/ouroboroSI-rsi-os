# NEXT_STEPS.md — What the next agent should do

Read [AGENTS.md](AGENTS.md) and [STATUS.md](STATUS.md) first. Pick the first unchecked item unless a human assigned something else.

## Immediate (Phase 0 remainder)

1. [ ] Add host `PreToolUse` / permission hooks that mirror `policy/trust.json` and `policy/capability-table.json`.
2. [ ] Document and, on a maintainer machine, provision `~/.ouroboros-eval-isolated/` under a separate OS UID, read-only bind-mount, or microVM. Do not place held-out data in this repository.
3. [ ] Enable branch protection on `main` after this pull request merges (required CI, no force-push).
4. [ ] When Lean 4 `v4.32.0` is available, run `cd lean && lake build --wfail` and record the result in [docs/HANDOFF.md](docs/HANDOFF.md).

## Then (Phase 1)

5. [ ] Scaffold the `@metaharness` workspace if the toolchain is installed; otherwise record `unknown` and continue with local stubs.
6. [ ] Implement ADR-047 4-gate utility decision loop and hash-chained receipts in `crates/kernel`.
7. [ ] Wire `context-mode` hooks across installed hosts.

## Search / eval loop (FORGE-RLM concepts)

8. [ ] Add a public fixture eval split that agents may see, and keep any sealed holdout outside the repo.
9. [ ] Require one falsifiable mutation, equal budget, and repeated-seed comparison before any harness promotion.
10. [ ] Keep ignition (a self-improved agent becoming the next outer-loop driver) behind explicit human approval.

## Session close

- Update [STATUS.md](STATUS.md), [tasks.json](tasks.json), and [docs/HANDOFF.md](docs/HANDOFF.md).
- Run `bash scripts/ci.sh`.
- Do not edit Ask-First paths without signed human intent.
