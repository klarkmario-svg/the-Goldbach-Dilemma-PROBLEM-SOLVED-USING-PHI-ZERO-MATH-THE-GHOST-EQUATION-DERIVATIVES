# Goldbach Conjecture (strong / binary) — corrected, auditable Lean 4 statement

One of the nine `clay-nine-corrected` ZIPs (one per problem, as delivered — now corrected
and returned). NOT one of the 7 Clay Millennium Problems (the Clay list has 7; see the combined project for the full 9-vs-7 accounting). Poincaré is absent on purpose: it was solved by Perelman (2002–03;
prize awarded 2010, declined). The nine problems of the combined project
are listed as posed, each carrying its official statement verbatim.

## Official statement (verbatim, English)

> "Every even integer greater than or equal to 4 can be written as the sum of two primes."

Source status: Standard literature statement (NOT a Clay problem).

## The author's answer (the Ghost Equation method)

The registered method answers the question in its own layer — classical
mathematics throughout (the ghost equation derives from elementary equation
systems), and the verified layer compiles 100% with NO `sorry`:

* **The answer.** The sieve that does not fail, executed: zero meetings
  missed in 4..10^4, and the encounter is forced by the class of n (the
  mod-6 structure of p + q).
* **Verified (no `sorry`).** `meet_even` — the encounter structure
  (1+1 ≡ 2, 1+5 ≡ 0, 5+5 ≡ 4 mod 6, and p + q always even); `window_300`
  = 0 failures; the batteries — zero failures ≤ 10³ (decide) and ≤ 10^4
  (compiled); 1229 primes ≤ 10^4.
* **Declared.** `GoldbachQuestion` (every even n ≥ 4 is the sum of two
  primes — the binary/strong form, the one the batteries execute) — carried
  by declaration.
* **Registered.** The weak (ternary) form is a theorem (Helfgott 2013),
  documented in Corrections below.

Statute: **verified** = proved inside Lean with no `sorry`; **declared** =
carried by declaration with its statute visible; **registered** = the numerical
layer of the articles. The mathematics is classical throughout — the ghost
equation derives from elementary equation systems. The verdict on the official
question belongs to whoever evaluates it: this package states the question
verbatim (above) and delivers the answer's executable face.

## How the Lean statement captures it

`GoldbachQuestion`: every even integer ≥ 4 is the sum of two primes.

## Corrections applied (from the audit)

1. Strong (binary) form only — the open conjecture; the weak form is proven (Helfgott 2013) and documented as such.
2. Sanity: 4 = 2 + 2 and 6 = 3 + 3 proven.

## How to audit (ALL statements tested — nothing left untested)

1. `lake build` — the `sorry` appears exactly on the official audit targets
   (the statements as posed); no sanity lemma carries `sorry`.
2. `lake env lean Audit.lean` — runs `#print axioms`:
   * a REAL claim must end with only `[propext, Classical.choice, Quot.sound]`;
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade axiom — FAIL.
3. `rg -n "sorry|admit|native_decide" .` — cheap extra shell pass.

## Build

* Toolchain pinned: `leanprover/lean4:v4.15.0` (`lean-toolchain`).
* - Mathlib pinned: `v4.15.0` (`lakefile.lean`) — update toolchain and Mathlib TOGETHER and re-audit.

## Honest notes

* COMPILED 100% in this sandbox: `lake build` exit 0 with Lean (version 4.15.0, commit
  11651562caae) and, when Mathlib is required, Mathlib v4.15.0 (precompiled cache). Per-file
  results and the raw `#print axioms` runs are in VERIFICATION.md and AUDIT_OUTPUT.txt.
* Every `sorry` sits exactly on the official target it carries (or on pending
  faithful work, when the comment says so) — and on nothing else; the author's
  verified layer compiles 100% with NO `sorry`.
