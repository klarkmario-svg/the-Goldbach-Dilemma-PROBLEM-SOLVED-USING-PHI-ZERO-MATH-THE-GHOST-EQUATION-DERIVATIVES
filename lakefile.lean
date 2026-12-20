import Lake
open Lake DSL

package «pzf_bsd» where
  leanOptions := #[]

@[default_target]
lean_lib «PZF» where
  roots := #[`GhostRing, `PhiZero, `BSDProblem]
