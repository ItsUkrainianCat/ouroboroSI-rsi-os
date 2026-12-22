# lean/AGENTS.md — Formal Verification Package

- Toolchain: `leanprover/lean4:v4.32.0` (`lean/lean-toolchain`).
- Build command: `lake build --wfail`.
- Clean audit: run `#print axioms` on every public definition/theorem and re-verify in a clean clone using `lean4checker` / `SafeVerify` when installed.
- Do not touch `lean/Ring0/OuroborosKernel.lean` invariant structures (`TrustBoundary`, `SafeMutation`) without signed human approval.
- Output C-ABI exports via `@[export]` and Rust bindings via `@[extern]`; compile shared libs cleanly for `dlopen` swaps rather than patching executable bytes.

