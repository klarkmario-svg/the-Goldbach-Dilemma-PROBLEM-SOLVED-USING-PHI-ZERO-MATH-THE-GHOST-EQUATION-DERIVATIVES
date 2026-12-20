# AUDIT — pzf_bsd (fresh build, this folder, Lean 4.14.0 core)

- modules built: 3 — Build completed successfully
- axiom audit: **16 declarations axiom-free / 11 standard-only**
  (`[propext, Classical.choice, Quot.sound]`) — zero `sorryAx`
- compiled batteries: 3 (diffed byte-for-byte by run_verify.sh)
- harness footprints: 14 axiom-free / 2 standard-only
  (16 re-checked declarations across 2 clusters)
- release integrity: MANIFEST.sha256 over all theory/test files
- source guard: no `sorry`, no `admit`, no own `axiom`, no `native_decide`

## Verbatim axiom listing (the fresh build log)

```
info: ././././PhiZero.lean:117:0: 'torre_congela' does not depend on any axioms
info: ././././PhiZero.lean:118:0: 'medir_um_e_medir_todos' does not depend on any axioms
info: ././././PhiZero.lean:119:0: 'modo_iguala_decider_e_verificador' does not depend on any axioms
info: ././././PhiZero.lean:120:0: 'damping' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:435:0: 'ghost_open' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:436:0: 'sq_eq_five_mul_self' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:437:0: 'mul_eq_zero' depends on axioms: [propext]
info: ././././GhostRing.lean:438:0: 'phi_pow' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:439:0: 'golden_damping_pair' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:440:0: 'twelve_products' does not depend on any axioms
info: ././././GhostRing.lean:441:0: 'quad_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:442:0: 'quad_roots' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:443:0: 'unique_positive' depends on axioms: [propext]
info: ././././BSDProblem.lean:204:0: 'inv4_battery' does not depend on any axioms
info: ././././BSDProblem.lean:205:0: 'ap_table_E0' does not depend on any axioms
info: ././././BSDProblem.lean:206:0: 'ap_table_E1' does not depend on any axioms
info: ././././BSDProblem.lean:207:0: 'disc_E1' does not depend on any axioms
info: ././././BSDProblem.lean:208:0: 'hasse_battery' does not depend on any axioms
info: ././././BSDProblem.lean:209:0: 'hecke_diff' depends on axioms: [propext, Quot.sound]
info: ././././BSDProblem.lean:210:0: 'local_factor_c2' depends on axioms: [propext, Quot.sound]
info: ././././BSDProblem.lean:211:0: 'hecke_battery' does not depend on any axioms
info: ././././BSDProblem.lean:212:0: 'group_law_slopes' does not depend on any axioms
info: ././././BSDProblem.lean:213:0: 'group_law_on_curve' does not depend on any axioms
info: ././././BSDProblem.lean:214:0: 'torsion_E0' does not depend on any axioms
info: ././././BSDProblem.lean:215:0: 'delta_pair' does not depend on any axioms
info: ././././BSDProblem.lean:216:0: 'closing_denominator' does not depend on any axioms
info: ././././BSDProblem.lean:217:0: 'BSD_faithful' does not depend on any axioms
```

## Compiled batteries (registered results)

| BSDProblem.lean:176: [(3, 4), (5, 8), (7, 8), (11, 12), (13, 8), (17, 16), (19, 20), (23, 24), (29, 40), (31, 32), (37, 40)] |
| BSDProblem.lean:179: [(3, 7), (5, 8), (7, 9), (11, 17), (13, 16), (17, 18), (19, 20), (23, 22), (29, 24), (31, 36)] |
| BSDProblem.lean:182: true |
