# FORGE_RLM.md — How FORGE-RLM plugs into this repository

Companion project: [https://github.com/ItsUkrainianCat/FORGE-RLM](https://github.com/ItsUkrainianCat/FORGE-RLM)

FORGE-RLM is an open research harness for recursive language models and AIDE-inspired agent optimization. Its public README describes a measurable question: can a better reasoning harness improve an open model under the same research budget, and does that improvement transfer to unseen tasks? It also studies evaluator gaming. FORGE-RLM states that it is an experimental scaffold, that no measured model capability gains are published, and that it is inspired by AIDE rather than an official AIDE implementation.

This repository **does not vendor FORGE-RLM**. It adapts concepts, cites the source, and keeps implementations separate. FORGE-RLM is MIT-licensed; this repository is Apache-2.0.

## Concept map

| FORGE-RLM concept | Where it lives there | How this OS uses it |
| :--- | :--- | :--- |
| Recursive language model harness | `docs/RLM_DESIGN.md`, `forge/rlm/` | [RLM_HANDOFF.md](RLM_HANDOFF.md) continuation protocol for coding agents |
| Direct vs recursive routing | runtime router + compute governor | Cheap/local vs workhorse vs frontier tiers in [MODEL_ADAPTERS.md](MODEL_ADAPTERS.md) |
| Task decomposition | RLM root policy: understand, inspect, reduce, decompose, verify, stop | Session pickup in [AGENTS.md](../AGENTS.md) and `NEXT_STEPS.md` |
| AIDE-inspired bi-level search | inner loop on public feedback; outer loop on sealed grades | Ring 2 evolution; [EVAL_PROTOCOL.md](EVAL_PROTOCOL.md) |
| Cognitive genome / lineage | `CognitiveGenome`, candidate archive | Future harness configs and promotion cards; never edit BEST_KNOWN in place |
| Fixed budgets | steps, calls, cost, wall clock | Promotion rejects wins that only spend more compute |
| Repeated seeds / noise-aware promotion | paired comparisons, confidence bounds | No one-run promotions; inconclusive stays HOLD |
| Sealed evaluator | holdouts and graders outside mutation | `~/.ouroboros-eval-isolated/` and Article III of the constitution |
| Reward-hacking checks | proxy vs downstream | [SAFETY_AND_ALIGNMENT.md](SAFETY_AND_ALIGNMENT.md) |
| Scope policy | protected eval, governance, permissions | Ask-First paths and live-swap blocks |
| Pause controls | `.forge/PAUSED` requires human resume | High-blast-radius halt in [SECURITY.md](../SECURITY.md) |
| Ignition test | self-improved agent as next outer driver | Ask-First + human approval before outer-driver replacement |
| Evaluation splits | train / dev / holdout / adversarial / regression | Public fixtures may live in-repo later; sealed holdouts stay out of git |
| Honesty about results | no published capability gains | This repo likewise claims no RSI/ASI results |

## Evaluation and improvement loop (adapted)

1. Measure the incumbent before modifying it.
2. Inner search may use public task feedback only.
3. Outer selection uses aggregate sealed grades, never hidden answers.
4. Propose one minimal falsifiable mutation.
5. Validate path scope; apply in an isolated workspace.
6. Run unit, regression, and public/dev checks.
7. If qualified, request private repeated-seed grading from the isolated evaluator.
8. Apply reward-hacking and generalization gates.
9. Promote or revert. Record lineage, budget, metrics, uncertainty, and lesson.
10. Ignition is a separate experiment with human approval.

These steps are design rules for future Ring 2 work. They are not evidence that the loop has been run.

## What not to copy

- Do not paste FORGE-RLM `forge/` implementation files into this tree.
- Do not import FORGE-RLM secrets, `.env` values, or provider keys.
- Do not treat FORGE-RLM unit tests or toy dry-runs as capability results.
- Do not claim this OS is FORGE-RLM or AIDE2.

## Suggested future integration

When runtime work starts, a thin adapter may call a separately cloned FORGE-RLM checkout as an optional Ring 2 research harness. Keep evaluator authority, pause controls, and permission policy in this OS. Record the FORGE-RLM commit SHA in the promotion card.
