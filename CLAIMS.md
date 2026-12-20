# CLAIMS — pzf_bsd (bsd)

Statute of every item: **verified** = proved inside this package's Lean 4
core (no `sorry`, no custom axiom, no `native_decide`); **declared** = the
author's structural reading, carried by the package as a `def : Prop` bridge
with the verified cores as its audit anchor; **registered** = the paper's
own compiled/float layer, quoted and re-executed where the kernel decides.

| File | Claim | Statute |
|---|---|---|
| `BSDProblem.lean` | the a_p tables of E0 and E1 by direct point counting | verified (decide + #eval) |
| `BSDProblem.lean` | the Hasse cell |a_p|² ≤ 4p on the full tables | verified (the theorem cited classical) |
| `BSDProblem.lean` | the Hecke dictionary: trace + p = Dirichlet, in general | verified |
| `BSDProblem.lean` | the group law: 2P..5P exact rationals, each on the curve | verified |
| `BSDProblem.lean` | the torsion of E0 = Z/2 ⊕ Z/2 | verified |
| `BSDProblem.lean` | the D* = 8 closing: Δ = 56 − 4Φ | verified |
| `BSDProblem.lean` | 'the two residues count the same thing' | author's structural reading |
| `BSDProblem.lean` | the rank-signature statistic (3.59 / −5.14) | registered (float) |
| `BSDProblem.lean` | the full BSD conjecture (rank ≥ 2, Sha) | open in the statute |

The items marked "author's structural reading" above are the package's
declared bridges (each carried as a `def : Prop` in the corresponding
module, with the verified cores as its audit anchor).
The classical problem stays open in the statute.
