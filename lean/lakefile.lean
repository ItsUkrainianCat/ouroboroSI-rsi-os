import Lake
open Lake DSL

package ouroboros where
  leanOptions := #[⟨`warningAsError, true⟩]

@[default_target]
lean_lib Ring0 where
  roots := #[`Ring0.OuroborosKernel]
