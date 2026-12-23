import Mathlib.Data.Nat.Prime.Basic

/-!
# Goldbach.lean — Goldbach conjecture (strong / binary)

NOT one of the 7 Clay Mathematics Institute problems (see README.md).
Standard literature statement, as compiled in CLAIMS.md.

Note: the WEAK (ternary) Goldbach conjecture — every odd integer ≥ 7 is
the sum of three primes — was proven by Helfgott (2013) and is NOT part
of this file; the open conjecture is the strong (binary) one below.
-/

/--
Standard statement (literature; NOT a Clay problem):

"Every even integer greater than or equal to 4 can be written as the sum
of two primes."
-/
def GoldbachQuestion : Prop :=
  ∀ n : Nat, n ≥ 4 → n % 2 = 0 → ∃ p q : Nat, Nat.Prime p ∧ Nat.Prime q ∧ n = p + q

/-- AUDIT TARGET (`#print axioms pzf_goldbach` in Audit.lean).
    The `sorry` sits exactly on the official target it carries. -/
theorem pzf_goldbach : GoldbachQuestion := by sorry

/-! ### Sanity tests (PROVEN — no sorry here) -/
-- 4 = 2 + 2 and 6 = 3 + 3:
theorem sanity_goldbach_4 : ∃ p q : Nat, Nat.Prime p ∧ Nat.Prime q ∧ 4 = p + q :=
  ⟨2, 2, Nat.prime_two, Nat.prime_two, rfl⟩
theorem sanity_goldbach_6 : ∃ p q : Nat, Nat.Prime p ∧ Nat.Prime q ∧ 6 = p + q :=
  ⟨3, 3, Nat.prime_three, Nat.prime_three, rfl⟩
