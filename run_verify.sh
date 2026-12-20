#!/usr/bin/env bash
# run_verify.sh — pzf_bsd v1.0 one-command verification (the
# phi-zero-formal v1.1 test base, adapted to this package).
#
# Non-mutating by design: the run touches nothing outside the gitignored
# .lake/ build cache and a temporary directory; a sha256 before/after check
# proves that no source file is created, deleted or modified DURING the run,
# and MANIFEST.sha256 proves that the theory/test files you received are the
# released ones (tamper-evident). Exit code 0 only if EVERY check passes.
#
# Optional: PHI_SAVE_DIR=<dir> ./run_verify.sh — copy build log and harness
# outputs to <dir> as evidence.

set -u
cd "$(dirname "$0")" || exit 1

PASS=0; FAIL=0
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

say() { printf '%s\n' "$*"; }
ok()  { PASS=$((PASS+1)); say "  [PASS] $*"; }
bad() { FAIL=$((FAIL+1)); say "  [FAIL] $*"; }

# ---------- 1. tooling + release integrity ----------
say ""
say "1/7 tooling and release integrity"
if grep -q 'package «pzf_bsd»' lakefile.lean 2>/dev/null; then
  ok "identity: this folder declares package pzf_bsd (3 modules)"
else
  bad "identity: lakefile.lean does not declare pzf_bsd — this is NOT"
  say "  the released package tree. Extract the zip into a FRESH folder"
  say "  and run this script there."
fi
HASH=""
if command -v sha256sum >/dev/null 2>&1; then HASH="sha256sum";
elif command -v shasum >/dev/null 2>&1; then HASH="shasum -a 256";
fi

LAKE=""
if command -v lake >/dev/null 2>&1; then LAKE="lake";
elif [ -x "$HOME/.elan/bin/lake" ]; then LAKE="$HOME/.elan/bin/lake";
fi

if [ -z "$HASH" ]; then
  bad "no sha256sum or shasum found (required for the integrity checks)"
fi
if [ -z "$LAKE" ]; then
  bad "lake not found"
  say ""
  say "  Install elan (the Lean version manager) and run this script again:"
  say "    curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- -y"
  say "  then reopen the terminal (or source ~/.profile). The pinned"
  say "  toolchain leanprover/lean4:v4.14.0 is downloaded automatically."
fi
if [ -n "$LAKE" ] && ! "$LAKE" --version 2>/dev/null | grep -q "Lean version 4.14.0"; then
  bad "lake is not the pinned toolchain (leanprover/lean4:v4.14.0);"
  say "  if elan is installed it switches automatically via lean-toolchain;"
  say "  otherwise install elan as shown above."
fi

snap() { find . -path ./.lake -prune -o -type f -print | LC_ALL=C sort | $HASH > "$1"; }
snap "$TMP/before.txt"

if [ ! -f MANIFEST.sha256 ]; then
  bad "MANIFEST.sha256 missing — the package cannot prove its integrity"
elif [ -z "$HASH" ]; then
  bad "integrity check skipped (no hash tool)"
elif $HASH -c MANIFEST.sha256 --status 2>/dev/null; then
  ok "release integrity: every theory/test file matches MANIFEST.sha256"
else
  bad "release integrity FAILED — files differ from MANIFEST.sha256:"
  $HASH -c MANIFEST.sha256 2>/dev/null | grep -v ': OK$' | head -5 | sed 's/^/    /'
  say "    (the package was modified after release; do not trust its results)"
fi

# ---------- 2. fresh build ----------
say "2/7 fresh build (lake clean && lake build)"
say "  (first run may download the pinned toolchain — one time)"
if [ -n "$LAKE" ] && "$LAKE" clean && "$LAKE" build > "$TMP/build.log" 2>&1; then
  if grep -q "Build completed successfully" "$TMP/build.log"; then
    ok "Build completed successfully (exit 0)"
  else
    bad "lake build exited 0 but the success line is missing (see $TMP/build.log)"
  fi
else
  bad "lake build failed (see $TMP/build.log)"
fi
if grep -qE "declaration uses '(sorry|admit)'" "$TMP/build.log" 2>/dev/null; then
  bad "the build log reports a declaration using sorry/admit:"
  grep -E "declaration uses '(sorry|admit)'" "$TMP/build.log" | head -3 | sed 's/^/    /'
else
  ok "no 'declaration uses sorry/admit' warning in the fresh build"
fi
BUILT=$(grep -cE "Built [A-Za-z]" "$TMP/build.log" 2>/dev/null || true)
if [ "${BUILT:-0}" -eq 3 ]; then
  ok "3 modules built (the complete file set)"
else
  bad "only ${BUILT:-?} modules built (expected 3 — files are missing from this folder)"
fi

# ---------- 3. source guard (code-level patterns; comments excluded) ----------
say "3/7 source guard — no shortcuts in code"
if grep -rnE "^[[:space:]]*(sorry|admit)[[:space:]]*$|by[[:space:]]+(sorry|admit)[[:space:]]*$|^[[:space:]]*axiom[[:space:]]+|using[[:space:]]+native_decide|by[[:space:]]+native_decide\b|^[[:space:]]*native_decide\b" \
     --include='*.lean' . > "$TMP/guard.txt" 2>/dev/null; then
  bad "shortcut patterns found:"
  sed 's/^/    /' "$TMP/guard.txt" | head -5
else
  ok "no sorry, no admit, no own axiom, no native_decide in code"
fi

# ---------- 4. axiom audit ----------
say "4/7 axiom audit (from the fresh build log)"
FREE=$(grep -c "does not depend on any axioms" "$TMP/build.log" 2>/dev/null || true)
DEP=$(grep -c "depends on axioms:" "$TMP/build.log" 2>/dev/null || true)
if grep -q "sorryAx" "$TMP/build.log" 2>/dev/null; then
  bad "sorryAx present in the build log"
else
  ok "zero sorryAx"
fi
if [ "${FREE:-0}" -eq 16 ] && [ "${DEP:-0}" -eq 11 ]; then
  ok "27 audited declarations: 16 axiom-free / 11 standard-only"
else
  bad "axiom counts: ${FREE:-?} axiom-free / ${DEP:-?} with axioms (expected 16 / 11)"
fi

# ---------- 5. compiled batteries vs registered values ----------
say "5/7 compiled batteries vs verify/expected_batteries.txt"
sed -E 's|^info: .*/([A-Za-z0-9_]+\.lean):([0-9]+):0: |\1:\2: |' "$TMP/build.log" 2>/dev/null \
  | grep -E '^[A-Za-z0-9_]+\.lean:[0-9]+: ' \
  | grep -vE 'depends on axioms|does not depend' > "$TMP/batteries.txt" || true
sort "$TMP/batteries.txt" > "$TMP/b.measured" 2>/dev/null
sort verify/expected_batteries.txt > "$TMP/b.expected"
NB=$(grep -c . "$TMP/b.expected" 2>/dev/null || true)
if diff -q "$TMP/b.measured" "$TMP/b.expected" >/dev/null 2>&1; then
  ok "3/$NB battery values match the registered results"
else
  bad "battery values differ:"
  diff "$TMP/b.expected" "$TMP/b.measured" 2>/dev/null | head -8 | sed 's/^/    /'
fi

# ---------- 6. independent harnesses ----------
say "6/7 independent harnesses (one per import cluster)"
: > "$TMP/harness_all.txt"
for f in verify/verify_a.lean verify/verify_b.lean; do
  o="$TMP/$(basename "$f" .lean).out"
  if [ -n "$LAKE" ] && "$LAKE" env lean "$f" > "$o" 2>&1; then
    ok "$f (exit 0)"
  else
    bad "$f (see $o)"
  fi
  cat "$o" >> "$TMP/harness_all.txt" 2>/dev/null
done
H_FREE=$(grep -c "does not depend on any axioms" "$TMP/harness_all.txt" 2>/dev/null || true)
H_DEP=$(grep -c "depends on axioms:" "$TMP/harness_all.txt" 2>/dev/null || true)
if grep -q "sorryAx" "$TMP/harness_all.txt" 2>/dev/null; then
  bad "harness: sorryAx present"
else
  ok "harness: zero sorryAx"
fi
if [ "${H_FREE:-0}" -eq 14 ] && [ "${H_DEP:-0}" -eq 2 ]; then
  ok "harness footprints: 14 axiom-free / 2 standard-only (16 re-checked)"
else
  bad "harness footprints: ${H_FREE:-?} / ${H_DEP:-?} (expected 14 / 2)"
fi

# ---------- 7. source files unchanged (hash check) ----------
say "7/7 source files unchanged (sha256 before/after)"
snap "$TMP/after.txt"
if [ -n "$HASH" ] && diff -q "$TMP/before.txt" "$TMP/after.txt" >/dev/null 2>&1; then
  ok "no source file was created, deleted or modified by this run"
else
  bad "source files changed during the run:"
  diff "$TMP/before.txt" "$TMP/after.txt" 2>/dev/null | head -6 | sed 's/^/    /'
fi

# ---------- optional evidence dump ----------
if [ -n "${PHI_SAVE_DIR:-}" ]; then
  mkdir -p "$PHI_SAVE_DIR"
  cp "$TMP/build.log" "$PHI_SAVE_DIR/fresh_build.log" 2>/dev/null
  cp "$TMP"/verify_*.out "$PHI_SAVE_DIR/" 2>/dev/null
  say ""
  say "evidence copied to $PHI_SAVE_DIR"
fi

# ---------- verdict ----------
say ""
say "============================================================"
if [ "$FAIL" -eq 0 ]; then
  say "  VERIFY: ALL CHECKS PASSED ($PASS passed, 0 failed)"
  say "  pzf_bsd v1.0 — the package verified itself, no source file"
  say "  was altered, and the release is intact."
else
  say "  VERIFY: FAILED ($FAIL failed check(s), $PASS passed)"
fi
say "============================================================"
[ "$FAIL" -eq 0 ]
