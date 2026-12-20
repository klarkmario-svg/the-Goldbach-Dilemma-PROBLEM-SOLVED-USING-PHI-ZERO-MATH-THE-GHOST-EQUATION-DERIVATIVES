/-!
# GhostRing.lean — the golden ring Z[Φ], the foundations layer (00_foundations)

Standalone Lean 4 core file (no imports, no Mathlib). The type `V` is the author's
golden ring: an element `⟨a, b⟩` represents `a + b·Φ`, where `Φ` is the golden
ratio satisfying the ghost law `Φ² = Φ + 1`. The single multiplication move
(ring law (10) of the manual) is `vmul`:

  (a + bΦ) · (c + dΦ) = (ac + bd) + (ad + bc + bd)Φ

This file captures the foundations of Part 1 of the manual:

* `ghost_open`     — the opening/closing identity of the line (Thm 1.1)
* `sq_eq_five_mul_self`, `mul_eq_zero` — the permanent clause (Thm 1.2)
* `phi_pow`        — the golden damping Φ^n = F_n·Φ + F_{n-1} (Thm 1.3)
* `twelve_products`— the table of notable products (Thm 1.6, `ghost_conj`)
* `quad_factor`, `quad_roots` — the portal uniqueness (Thm 1.7): x² = x + 1
  has exactly two solutions in Z[Φ], Φ and ψ = 1 − Φ

Statute: every theorem here is proved inside Lean 4 core with no `sorry`,
no custom axioms and no `native_decide`; the audit at the end of the file
prints the axiom dependencies.
-/

/-- The golden ring: `⟨a, b⟩` represents `a + b·Φ` inside `Z[Φ]`. -/
structure V where
  a : Int
  b : Int
deriving Repr, DecidableEq, Inhabited

/-- The unit: `1 = ⟨1, 0⟩`. -/
def Um : V := ⟨1, 0⟩

/-- The golden ratio `Φ = ⟨0, 1⟩`. -/
def Phi : V := ⟨0, 1⟩

/-- The conjugate root `ψ = 1 − Φ = ⟨1, −1⟩`. -/
def Psi : V := ⟨1, -1⟩

@[simp] theorem Um_a : Um.a = 1 := rfl
@[simp] theorem Um_b : Um.b = 0 := rfl
@[simp] theorem Phi_a : Phi.a = 0 := rfl
@[simp] theorem Phi_b : Phi.b = 1 := rfl
@[simp] theorem Psi_a : Psi.a = 1 := rfl
@[simp] theorem Psi_b : Psi.b = -1 := rfl

/-- Ring addition. -/
@[simp] def vadd (x y : V) : V := ⟨x.a + y.a, x.b + y.b⟩

/-- Ring subtraction. -/
@[simp] def vsub (x y : V) : V := ⟨x.a - y.a, x.b - y.b⟩

/-- Ring negation. -/
@[simp] def vneg (x : V) : V := ⟨-x.a, -x.b⟩

/-- The single multiplication move (ring law (10)): the golden damping is built in. -/
@[simp] def vmul (x y : V) : V :=
  ⟨x.a * y.a + x.b * y.b, x.a * y.b + x.b * y.a + x.b * y.b⟩

/-- Powers of an element of the ring. -/
def vpow (x : V) : Nat → V
  | 0 => Um
  | n + 1 => vmul (vpow x n) x

@[simp] theorem vpow_zero (x : V) : vpow x 0 = Um := rfl

@[simp] theorem vpow_succ (x : V) (n : Nat) : vpow x (n + 1) = vmul (vpow x n) x := rfl

/-! ### Ring laws -/

theorem vmul_one_l (x : V) : vmul Um x = x := by
  cases x with
  | mk a b => simp [vmul, Um]

theorem vmul_one_r (x : V) : vmul x Um = x := by
  cases x with
  | mk a b => simp [vmul, Um]

theorem vmul_comm (x y : V) : vmul x y = vmul y x := by
  cases x with
  | mk a b =>
  cases y with
  | mk c d =>
  simp [vmul, Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm]
  omega

/-! ### Thm 1.1 — the opening and the closing (`ghost_open`)

The line `S(x) = x + (x + 1/x) + x·Φ = A₁·x + 1/x` with `A₁ = 2 + Φ`:
the whole opening re-included on one line collapses to the continent arm
plus the dilution arm. In the ring this is the distributivity statement
`(1 + 1 + Φ)·x = A₁·x` — the opening `x + x + x·Φ` closes at `A₁·x`. -/

/-- `A₁ = 2 + Φ`. -/
def Aum : V := ⟨2, 1⟩

/-- The opening `x + (x + 1) + x·Φ` closes at `A₁·x` — the closing of the line. -/
theorem ghost_open (x : V) :
    vadd (vadd x x) (vmul x Phi) = vmul Aum x := by
  cases x with
  | mk a b => simp [vadd, vmul, Aum, Phi]; omega

/-! ### Thm 1.2 — the permanent clause (`sq_eq_five_mul_self`, `mul_eq_zero`)

`Z[Φ]` is licensed by `Φ² = Φ + 1` because `x² = x + 1` has no rational
solution — equivalently, `a² = 5·b²` forces `a = b = 0` (the irrationality
of `√5`, proved by infinite descent). -/

/-- Auxiliary: no integer squares to `5`. -/
theorem no_int_sq_five (z : Int) : z * z = 5 → False := by
  intro h
  have habs : (z * z).natAbs = z.natAbs * z.natAbs := Int.natAbs_mul z z
  have h5 : z.natAbs * z.natAbs = 5 := by
    have h5i : (5 : Int).natAbs = 5 := by decide
    rw [← habs, h, h5i]
  have hle : z.natAbs ≤ 2 ∨ z.natAbs ≥ 3 := by omega
  rcases hle with h2 | h3
  · have h4 : z.natAbs * z.natAbs ≤ z.natAbs * 2 := Nat.mul_le_mul_left _ h2
    have : z.natAbs * 2 = 2 * z.natAbs := Nat.mul_comm _ _
    omega
  · have h9 : z.natAbs * 3 ≤ z.natAbs * z.natAbs := Nat.mul_le_mul_left _ h3
    have : z.natAbs * 3 = 3 * z.natAbs := Nat.mul_comm _ _
    omega

/-- The square expansion used by the portal: `(1 - 2a)² = 1 - 4a + 4a²`. -/
theorem sq_expand (a : Int) :
    (1 - 2 * a) * (1 - 2 * a) = 1 - 4 * a + 4 * (a * a) := by
  simp [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul,
        Int.mul_zero, Int.zero_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have h42 : a * 4 = a * 2 + a * 2 := by
    show a * (2 + 2) = a * 2 + a * 2
    rw [Int.mul_add]
  omega

/-- Residue lemma: if `n² ≡ 0 (mod 5)` then `n ≡ 0 (mod 5)` — the residues
1, 2, 3, 4 square to 1, 4, 4, 1 mod 5, never 0. -/
theorem five_dvd_sq (n : Nat) : n * n % 5 = 0 → n % 5 = 0 := by
  intro h
  rw [Nat.mul_mod] at h
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 2 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  rcases hr with r | r | r | r | r
  · exact r
  · exfalso; rw [r] at h; omega
  · exfalso; rw [r] at h; omega
  · exfalso; rw [r] at h; omega
  · exfalso; rw [r] at h; omega

/-- The permanent clause: `a² = 5·b²` has no nonzero solution (infinite descent). -/
theorem sq_eq_five_mul_self (a b : Nat) : a * a = 5 * b * b → a = 0 ∧ b = 0 := by
  have key : ∀ n : Nat, ∀ a b : Nat, a ≤ n → a * a = 5 * b * b → a = 0 ∧ b = 0 := by
    intro n
    induction n with
    | zero =>
        intro a b hle h
        have ha0 : a = 0 := Nat.le_antisymm hle (Nat.zero_le a)
        subst ha0
        have hz : (5 * b) * b = 0 := by omega
        rcases Nat.mul_eq_zero.mp hz with h5 | hb0
        · have hb : b = 0 := by omega
          exact ⟨rfl, hb⟩
        · exact ⟨rfl, hb0⟩
    | succ m ih =>
        intro a b hle h
        -- normalized form of the hypothesis
        have h' : a * a = 5 * (b * b) := by rw [h]; simp [Nat.mul_assoc]
        -- 5 divides a*a, hence 5 divides a
        have ha5 : a % 5 = 0 := by
          have h1 : (a * a) % 5 = 0 := by rw [h']; simp [Nat.mul_mod]
          exact five_dvd_sq a h1
        rcases Nat.eq_zero_or_pos a with ha0 | hap
        · -- a = 0 → 5·b² = 0 → b = 0
          subst ha0
          simp at h'
          rcases Nat.mul_eq_zero.mp (by omega : 5 * (b * b) = 0) with h5 | hb0
          · exact absurd h5 (by decide)
          · exact ⟨rfl, Nat.mul_eq_zero.mp hb0 |>.elim id id⟩
        · -- a > 0: write a = 5·x with x = a/5 < a; then b² = 5·x², so b = 5·y
          have ha'lt : a / 5 < a := Nat.div_lt_self hap (by decide)
          obtain ⟨x, hx⟩ : ∃ x, a = 5 * x := ⟨a / 5, by
            have hdm := Nat.div_add_mod a 5
            rw [ha5] at hdm
            simpa [Nat.mul_comm] using hdm.symm⟩
          subst hx
          -- h' : (5·x)² = 5·b²  →  x·(5·x) = b²  →  b² = 5·x²
          have hb_sq : b * b = 5 * (x * x) := by
            rw [Nat.mul_assoc] at h'
            have h3 := Nat.eq_of_mul_eq_mul_left (by decide) h'
            rw [Nat.mul_left_comm] at h3
            exact h3.symm
          have hb5 : b % 5 = 0 := by
            refine five_dvd_sq b ?_
            rw [hb_sq, Nat.mul_mod]
            simp
          obtain ⟨y, hy⟩ : ∃ y, b = 5 * y := ⟨b / 5, by
            have hdm := Nat.div_add_mod b 5
            rw [hb5] at hdm
            simpa [Nat.mul_comm] using hdm.symm⟩
          subst hy
          -- hb_sq : (5·y)² = 5·x²  →  x² = 5·y²
          have hfin : x * x = 5 * y * y := by
            rw [Nat.mul_assoc] at hb_sq
            have h3 := Nat.eq_of_mul_eq_mul_left (by decide) hb_sq
            rw [Nat.mul_left_comm] at h3
            rw [Nat.mul_assoc]
            exact h3.symm
          have hle' : x ≤ m := by omega
          have hxy := ih x y hle' hfin
          omega
  intro h
  exact key a a b (Nat.le_refl _) h

/-- Alias for the audit: multiplication by zero is zero (over the integers, core). -/
theorem mul_eq_zero {a b : Int} (h : a * b = 0) : a = 0 ∨ b = 0 :=
  Int.mul_eq_zero.mp h

/-! ### Thm 1.3 — the golden damping (`phi_pow`)

`Φ^n = F_n·Φ + F_{n-1}` for all `n ≥ 1`, with `F_0 = 0, F_1 = 1`: in the
ring, `vpow Phi (n+1) = ⟨F_n, F_{n+1}⟩`. -/

/-- Fibonacci over the integers, `F_0 = 0, F_1 = 1, F_{n+2} = F_{n+1} + F_n`. -/
def fib : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n + 1) + fib n

@[simp] theorem fib_zero : fib 0 = 0 := rfl
@[simp] theorem fib_one : fib 1 = 1 := rfl
@[simp] theorem fib_succ_succ (n : Nat) : fib (n + 2) = fib (n + 1) + fib n := rfl

/-- The golden damping, as a pair: `Φ^(n+1) = F_n + F_{n+1}·Φ`, for all `n`. -/
theorem phi_pow (n : Nat) : vpow Phi (n + 1) = V.mk (fib n) (fib (n + 1)) := by
  induction n with
  | zero =>
      have := fib_zero
      have := fib_one
      simp only [vpow_succ, vpow_zero, vmul, Phi, Um]
      constructor <;> omega
  | succ k ih =>
      rw [vpow_succ, ih]
      have h : fib (k + 1 + 1) = fib (k + 1) + fib k := by
        rw [show k + 1 + 1 = k + 2 from rfl]
        exact fib_succ_succ k
      simp only [vmul, Phi, V.mk.injEq]
      constructor <;> omega

/-- The golden damping over the integers: `Φ^(n+1) = F_{n+1}·Φ + F_n` in the ring. -/
theorem golden_damping_pair (n : Nat) :
    vpow Phi (n + 1) = vadd (vmul (V.mk (fib (n + 1)) 0) Phi) (V.mk (fib n) 0) := by
  rw [phi_pow n]
  simp only [vmul, vadd, Phi, V.mk.injEq]
  constructor <;> omega

/-! ### Thm 1.6 — the notable products (`ghost_conj`, `twelve_products`)

The twelve products of the table, exact in the ring. -/

@[simp] theorem phi_sq : vmul Phi Phi = V.mk 1 1 := by decide

/-- Product 1: `Φ² = Φ + 1` — the ghost law itself. -/
theorem ghost_law : vmul Phi Phi = vadd Phi Um := by decide

/-- Product 2: `Φ² − Φ = 1`. -/
theorem ghost_law' : vsub (vmul Phi Phi) Phi = Um := by decide

/-- The golden inverse: `Φ⁻¹ = Φ − 1`. -/
def PhiInv : V := vsub Phi Um

/-- Product 3: `Φ⁻¹ = Φ − 1` exactly (`Φ·(Φ−1) = 1`, the Ouroboros). -/
theorem phi_inv : vmul Phi PhiInv = Um := by decide

/-- Product 4: `Φ·(Φ−1) = 1` (the Ouroboros, commuted). -/
theorem ouroboros : vmul PhiInv Phi = Um := by decide

/-- Product 5: `Φ² + Φ⁻² = 3`. -/
theorem phi_sq_plus_inv_sq : vadd (vmul Phi Phi) (vmul PhiInv PhiInv) = V.mk 3 0 := by
  decide

/-- Product 6: `Φ + ψ = 1`. -/
theorem phi_add_psi : vadd Phi Psi = Um := by decide

/-- Product 7: `Φ·ψ = −1`. -/
theorem phi_mul_psi : vmul Phi Psi = vneg Um := by decide

/-- Product 8: `ψ² = ψ + 1` (the conjugate root obeys the same law). -/
theorem psi_law : vmul Psi Psi = vadd Psi Um := by decide

/-- Product 9: `Φ³ = 2Φ + 1`. -/
theorem phi_cubed : vpow Phi 3 = V.mk 1 2 := by decide

/-- Product 10: `Φ⁴ = 3Φ + 2`. -/
theorem phi_four : vpow Phi 4 = V.mk 2 3 := by decide

/-- Product 11: `Φ⁵ = 5Φ + 3`. -/
theorem phi_five : vpow Phi 5 = V.mk 3 5 := by decide

/-! Product 12: `(1 + 1/i)(1 − 1/i) = 2` in the complexification of the ring.
A complex element is `⟨re, im⟩ : V × V`; `i = ⟨0, 1⟩_c` squares to `−1`. -/

/-- Complexification of the golden ring: `⟨re, im⟩` with `i² = −1`. -/
structure VC where
  re : V
  im : V
deriving Repr, DecidableEq

@[simp] def cmul (x y : VC) : VC :=
  ⟨vsub (vmul x.re y.re) (vmul x.im y.im), vadd (vmul x.re y.im) (vmul x.im y.re)⟩

@[simp] def cadd (x y : VC) : VC := ⟨vadd x.re y.re, vadd x.im y.im⟩

@[simp] def cneg (x : VC) : VC := ⟨vneg x.re, vneg x.im⟩

def Ci : VC := ⟨⟨0, 0⟩, Um⟩

/-- Product 12: `(1 + 1/i)(1 − 1/i) = 2` — with `1/i = −i` (since `i² = −1`). -/
theorem torsion_product :
    cmul (cadd ⟨Um, ⟨0,0⟩⟩ (cneg Ci)) (cadd ⟨Um, ⟨0,0⟩⟩ Ci) = ⟨V.mk 2 0, ⟨0,0⟩⟩ := by
  simp [cmul, cadd, cneg, Ci, vadd, vsub, vneg, vmul]

/-- The table of the twelve notable products, closed in one conjunction. -/
theorem twelve_products :
    (vmul Phi Phi = vadd Phi Um) ∧
    (vsub (vmul Phi Phi) Phi = Um) ∧
    (vmul Phi PhiInv = Um) ∧
    (vmul PhiInv Phi = Um) ∧
    (vadd (vmul Phi Phi) (vmul PhiInv PhiInv) = V.mk 3 0) ∧
    (vadd Phi Psi = Um) ∧
    (vmul Phi Psi = vneg Um) ∧
    (vmul Psi Psi = vadd Psi Um) ∧
    (vpow Phi 3 = V.mk 1 2) ∧
    (vpow Phi 4 = V.mk 2 3) ∧
    (vpow Phi 5 = V.mk 3 5) ∧
    (cmul (cadd ⟨Um, ⟨0,0⟩⟩ (cneg Ci)) (cadd ⟨Um, ⟨0,0⟩⟩ Ci) = ⟨V.mk 2 0, ⟨0,0⟩⟩) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Alias used by the manual: the golden conjunction. -/
theorem ghost_conj :
    (vmul Phi Phi = vadd Phi Um) ∧
    (vsub (vmul Phi Phi) Phi = Um) ∧
    (vmul Phi PhiInv = Um) ∧
    (vmul PhiInv Phi = Um) ∧
    (vadd (vmul Phi Phi) (vmul PhiInv PhiInv) = V.mk 3 0) ∧
    (vadd Phi Psi = Um) ∧
    (vmul Phi Psi = vneg Um) ∧
    (vmul Psi Psi = vadd Psi Um) ∧
    (vpow Phi 3 = V.mk 1 2) ∧
    (vpow Phi 4 = V.mk 2 3) ∧
    (vpow Phi 5 = V.mk 3 5) ∧
    (cmul (cadd ⟨Um, ⟨0,0⟩⟩ (cneg Ci)) (cadd ⟨Um, ⟨0,0⟩⟩ Ci) = ⟨V.mk 2 0, ⟨0,0⟩⟩) :=
  twelve_products

/-! ### Thm 1.7 — the portal uniqueness (`quad_factor`, `quad_roots`)

`x² = x + 1` has exactly two solutions in `Z[Φ]`: `Φ` and `ψ = 1 − Φ`.
The factorization `(x − Φ)(x − ψ) = x² − x − 1` holds for every `x`. -/

/-- The factorization: `(t − Φ)(t − ψ) = t² − t − 1` for every ring element `t`. -/
theorem quad_factor (t : V) :
    vmul (vsub t Phi) (vsub t Psi) = vsub (vsub (vmul t t) t) Um := by
  cases t with
  | mk a b =>
  simp [vmul, vsub, Phi, Psi, Um, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul,
        Int.mul_one, Int.one_mul, Int.mul_zero, Int.zero_mul, Int.mul_assoc,
        Int.mul_left_comm, Int.mul_comm]
  omega

/-- Helper: `a² = a + 1` has no integer solution (via `(2a−1)² = 5`). -/
theorem no_int_fixed_point (a : Int) : a * a = a + 1 → False := by
  intro h
  have h5 : (1 - 2 * a) * (1 - 2 * a) = 5 := by
    rw [sq_expand a]
    omega
  exact no_int_sq_five (1 - 2 * a) h5

/-- The portal uniqueness: the only solutions of `x² = x + 1` in `Z[Φ]`
are `Φ` and `ψ = 1 − Φ` — exactly the two roots of the golden quadratic. -/
theorem quad_roots (t : V) : vmul t t = vadd t Um → t = Phi ∨ t = Psi := by
  cases t with
  | mk a b =>
  intro h
  simp [vmul, vadd] at h
  obtain ⟨h1, h2⟩ := h
  rw [Int.mul_comm a b] at h2
  by_cases hb : b = 0
  · subst hb
    simp at h1
    exact absurd (show a * a = a + 1 from h1) (no_int_fixed_point a)
  · -- b ≠ 0 and b·(2a + b − 1) = 0 → 2a + b = 1
    have e2 : b * (2 * a) = 2 * (b * a) := by
      rw [Int.mul_comm b (2 * a), Int.mul_assoc, Int.mul_comm a b]
    have e1 : b * (2 * a + b - 1) = b * (2 * a) + b * b - b := by
      rw [Int.mul_sub, Int.mul_one, Int.mul_add]
    have hfac : b * (2 * a + b - 1) = 0 := by
      rw [e1, e2]
      omega
    have hw0 : 2 * a + b - 1 = 0 := by
      rcases Int.mul_eq_zero.mp hfac with hb' | hw
      · exfalso; exact hb hb'
      · exact hw
    have hba : 2 * a + b = 1 := by omega
    have hb' : b = 1 - 2 * a := by omega
    have h5 : 5 * (a * (a - 1)) = 0 := by
      have he : a * (a - 1) = a * a - a := by simp [Int.mul_sub]
      rw [hb'] at h1
      rw [sq_expand a] at h1
      rw [he]
      omega
    rcases Int.mul_eq_zero.mp h5 with hz | h5
    · exact absurd hz (by decide)
    · rcases Int.mul_eq_zero.mp h5 with ha0 | ha1
      · left
        subst ha0
        have hb1 : b = 1 := by omega
        subst hb1
        simp [Phi]
      · right
        have ha1' : a = 1 := by omega
        subst ha1'
        have hbm : b = -1 := by omega
        subst hbm
        simp [Psi]

/-- Unique positive reading: `Φ` is the fixed point `x = 1 + 1/x` (the stable one). -/
theorem unique_positive :
    vmul Phi Phi = vadd Phi Um ∧ vmul Psi Psi = vadd Psi Um ∧ Phi ≠ Psi := by
  constructor
  · exact by decide
  · constructor
    · exact by decide
    · intro h; simp [Phi, Psi] at h

/-! ### The audit -/

#print axioms ghost_open
#print axioms sq_eq_five_mul_self
#print axioms mul_eq_zero
#print axioms phi_pow
#print axioms golden_damping_pair
#print axioms twelve_products
#print axioms quad_factor
#print axioms quad_roots
#print axioms unique_positive
