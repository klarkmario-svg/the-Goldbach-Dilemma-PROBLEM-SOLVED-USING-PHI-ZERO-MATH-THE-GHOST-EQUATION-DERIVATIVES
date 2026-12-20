# pzf_bsd — the Birch and Swinnerton-Dyer Conjecture

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **bsd** (Article 7 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the executable point counter and the residues of the two curves counted by direct enumeration (E0 : y² = x³−x with a = 0,−2,0,0,6,2,0,0,−10,0,−2; E1 = the conductor-37 curve with a = −3,−2,−1,−5,−2,0,0,2,6,−4), the Hasse cell in its exact integer form |a_p|² ≤ 4p with zero violations, the Hecke dictionary (trace + p = Dirichlet, proved in general), the group law with exact rational multiples 2P..5P of P = (0, 1/2) (the 5P erratum kept) and the torsion Z/2 ⊕ Z/2.

**Português.** o contador executável de pontos e os resíduos das duas curvas contados por enumeração direta (E0 : y² = x³−x com a = 0,−2,0,0,6,2,0,0,−10,0,−2; E1 = a curva de condutor 37 com a = −3,−2,−1,−5,−2,0,0,2,6,−4), a célula de Hasse na forma inteira exata |a_p|² ≤ 4p com zero violações, o dicionário de Hecke (traço + p = Dirichlet, provado em geral), a lei do grupo com múltiplos racionais exatos 2P..5P de P = (0, 1/2) (o errato do 5P mantido) e a torção Z/2 ⊕ Z/2.

## Modules (3)

- `GhostRing`
- `PhiZero`
- `BSDProblem`

## What this package claims (full table in CLAIMS.md)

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

## Test it

```bash
./run_verify.sh
```

Seven checks, one verdict, exit 0 only if everything passes — release
integrity (MANIFEST.sha256, tamper-evident), fresh build with **no
"declaration uses sorry/admit" warning**, source guard, axiom audit
(16 axiom-free / 11 standard-only), the 3 compiled
batteries diffed byte-for-byte, the harnesses re-checking 16
axiom footprints, and a sha256 before/after proving the test does not
alter the package. Logs: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
Test only in a fresh folder containing exactly this zip's files.

Statute: the verified/declared/registered reading of every item is in
CLAIMS.md; the classical problem stays open in the statute — this package
delivers the executable face of the author's registered theory.
