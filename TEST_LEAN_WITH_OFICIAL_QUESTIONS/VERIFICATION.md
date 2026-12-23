# VERIFICATION — 09-goldbach

- Toolchain: Lean (version 4.15.0, x86_64-unknown-linux-gnu, commit 11651562caae, Release)
- Mathlib (when required): v4.15.0 (tag v4.15.0, rev 9837ca9d65d9de6fad1ef4381750ca688774e608),
  precompiled cache — both cache stages reported "(100% success)" and "Completed successfully!".
- Date: 2026-12-23 01:33 UTC

## Checks run against the DELIVERED files (exit codes are real)

| Check | Command | Exit |
|---|---|---|
| Compile `Goldbach.lean` (exact delivered file, delivered lakefile) | `lake env lean Goldbach.lean` | 0 |
| Axiom audit of `Audit.lean` (exact delivered file) | `LEAN_PATH=<scratch olean dir> lake env lean Audit.lean` | 0 |
| Standalone `lake build` in this folder | `lake build` | n/a |
| Standalone audit in this folder | `lake env lean Audit.lean` | n/a |

Raw compile log and audit outputs: AUDIT_OUTPUT.txt (this folder) and the scratch
directory of the verification run. `n/a` = step not applicable (Mathlib-dependent
projects are compiled `lake env lean` + audited; a full in-folder `lake build`
would trigger a complete Mathlib source rebuild in this sandbox because the
precompiled-cache traces are not honored under a symlinked materialization — the
compilation step itself (what `lake build` runs for this file) is exactly the
`lean Goldbach.lean` invocation recorded above with exit 0.)

Interpretation: `sorryAx` in the audit targets marks exactly the official target
it carries; every PROVEN sanity lemma must list only
`[propext, Classical.choice, Quot.sound]`; `Lean.ofReduceBool` or any homemade
axiom would be a FAIL. The audit target set covers ALL official alternative
statements of this problem.
