# CHANGELOG — pzf_bsd

## v1.0 (this release)

- The problem package **bsd** (Article 7 of 9), split from
  the proven `phi-zero-formal` v1.1 test base (the P versus NP package).
- Shared modules reused from the base without source changes:
  `GhostRing`, `PhiZero`.
- New modules written for this package:
  `BSDProblem`.
- Harnesses per import cluster: verify/verify_a.lean, verify/verify_b.lean.
- run_verify.sh: the non-mutating one-command test (integrity, fresh build,
  source guard, axiom audit, battery diff, harness footprints, sha256
  before/after) — the v1.1 script adapted to this package's counts.
