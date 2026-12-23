import Lake
open Lake DSL

package «goldbach» where
  -- PROJECT RULE: no `native_decide` — it introduces `Lean.ofReduceBool`
  -- and fails the axiom audit (see Audit.lean).

-- Pins frozen: toolchain and Mathlib MUST be updated TOGETHER,
-- consciously, and the audit redone after any update.
require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.15.0"

@[default_target]
lean_lib «Goldbach» where
  -- root module: Goldbach.lean
