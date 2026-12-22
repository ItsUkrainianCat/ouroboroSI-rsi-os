---
name: lean-proof-loop
description: Iterative autoformalization and theorem-proving loop for Lean 4 v4.32.0 and Aeneas-extracted Rust modules. Apply ONLY when writing, repairing, or auditing `.lean` files or Charon/Aeneas extractions. Do NOT apply to pure Python/TS scripts or unverified conceptual prose.
---
# Lean 4 Proof-Carrying Development Loop

1. Confirm `lean/lean-toolchain` reads `leanprover/lean4:v4.32.0`. Never mix mismatched Mathlib4/Aeneas/Hax pins in one Lake workspace.
2. If verifying Rust via Aeneas: confirm concrete monomorphized types, explicit termination measures for `while` loops, and no opaque external crate calls inside extracted functions. Document any manual rewrite as an explicit trust assumption.
3. Draft specification FIRST, run adversarial spec-intent review (check wrap-around, empty-state, and liveness bugs against plain-English requirement).
4. Run iterative prove loop (direct Lean LSP / Pantograph / Axle / `lake build --wfail`): feed exact stderr goal state back into prover until zero unsolved goals remain (using tactics such as `simp`, `omega`, `aesop`, `induction`). Keep the loop simple (per `h1` harness findings) before reaching for multi-agent blueprints.
5. Audit proof: check for `sorry`, `admit`, `native_decide`, custom `axiom`. Run `#print axioms` on EVERY exported theorem/definition plus full clean-clone check with `lean4checker` / `Comparator` / `SafeVerify`.
6. Report all 5 trust assumptions (spec intent, model fidelity, translation fidelity, axiom completeness, kernel/runtime soundness) in the PR/handoff receipt.

