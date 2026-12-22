---
applyTo: "**/*.{lean,rs}"
---
# Lean 4 & Rust Scoped Rules

- Lean 4 toolchain is pinned to `leanprover/lean4:v4.32.0`. Run `lake build --wfail`.
- Reject `sorry`, `admit`, `native_decide`, and non-standard `axiom` declarations.
- For Rust crates destined for Aeneas/Charon translation into Lean 4: use monomorphized concrete types (no generic trait bounds across extraction boundaries), isolate external crate I/O behind explicit shims, avoid complex `while` loops without documented termination measures, and quarantine any `unsafe` MMIO/DMA block with explicit safety comments.
- Keep `crates/wifi-veil-sim/` dependency-free (empty `[workspace]`, no committed `Cargo.lock`) and preserve `SYNTHETIC / L0` labels.

