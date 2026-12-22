# EVAL_PROTOCOL.md — Frozen-Epoch Evaluation & Promotion Card

This protocol is compatible with the evaluation rules in [FORGE-RLM](https://github.com/ItsUkrainianCat/FORGE-RLM): public feedback for search, sealed grades for selection, fixed budgets, repeated seeds, and no one-run promotions. See [FORGE_RLM.md](FORGE_RLM.md). Held-out answers stay outside this repository.

## Epoch Lifecycle
1. **Freeze Epoch (`E_n`):** Snapshot immutable evaluation tasks + private held-out suites into `~/.ouroboros-eval-isolated/frozen-benchmarks/E_n/` and record SHA-256 manifest + expiry date.
2. **Search & Compete:** Candidate harnesses/models run strictly against *public selection* tasks in microVMs with blocked outbound retrieval.
3. **Blind Held-Out Scoring:** Isolated evaluator runs surviving candidates on *held-out* task families the loop never saw (e.g., coding, long-horizon planning, adversarial injection resistance, cost/latency).
4. **Promote or Reject:** Accept ONLY if candidate beats incumbent on held-out outcomes at fixed/lower cost, passes `redblue`, passes formal checks (if Lean), and emits valid Ed25519 receipt.
5. **Rotate Epoch (`E_{n+1}`):** Deliberately swap benchmark families and recalibrate `RET` monitors on schedule to defeat Goodhart drift and silent proxy saturation.

## Required Promotion Card (YAML)
```yaml
operator_id: "darwin-flywheel-vX"
epoch: "E_2026_Q4"
parent_hash: "<sha256>"
candidate_hash: "<sha256>"
provenance: "EMULATED" # SYNTHETIC | EMULATED | LIVE
blast_radius: "ring2_only" # ring2_only | ring1_memory | ring0_kernel | hardware_flash
held_out_delta_accuracy: 0.0
held_out_cost_ratio: 1.0
formal_check: "n/a" # pass | fail | unknown | n/a
redblue_verdict: "pass"
ret_monitor_max_score: 0.0
rollback_baseline_ref: "known-good-baselines/<id>"
human_intent_signature: null # REQUIRED for Ask First blast radii
```

