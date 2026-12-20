# VERIFY — test the package with one command

**English** · [Português abaixo](#português)

```bash
./run_verify.sh
```

One command, seven checks, one verdict — the script exits **0** only if
everything passes: release integrity against `MANIFEST.sha256`
(tamper-evident); fresh build under the locked toolchain
`leanprover/lean4:v4.14.0` with **no "declaration uses sorry/admit"
warning**; source guard (code-level patterns — the statute comments are not
tripped); axiom audit (exactly 16 declarations with no axiom at all,
11 inside the three standard axioms `[propext, Classical.choice,
Quot.sound]`, zero `sorryAx`); the 3 compiled `#eval` results diffed
against `verify/expected_batteries.txt`; the import-cluster harnesses
re-checking 16 axiom footprints; and a sha256 before/after proving
that **the test does not alter the package** (only the gitignored `.lake/`
build cache changes).

**Test only in a fresh folder containing exactly this zip's files** — a
plain `lake build` inside an older/mixed project reports success for the
wrong file set. The fingerprint of a correct run on this package: project
name `pzf_bsd`; exactly 3 modules built; the build ends with
`Build completed successfully.` Save the logs with
`PHI_SAVE_DIR=<dir> ./run_verify.sh`. Windows: run inside WSL or Git Bash.

## Português

```bash
./run_verify.sh
```

Um comando, sete checagens, um veredicto — o script só sai com **código 0**
se tudo passar: integridade do release contra `MANIFEST.sha256` (à prova de
adulteração); build fresco com a toolchain travada
(`leanprover/lean4:v4.14.0`) e **sem aviso "declaration uses sorry/admit"**;
guard de atalhos no código; auditoria de axiomas (exatamente **16
declarações sem axioma algum**, 11 só com os três axiomas padrão, zero
`sorryAx`); os 3 valores das baterias confrontados byte a byte com
`verify/expected_batteries.txt`; os harnesses de cluster re-checando
16 pegadas de axioma; e um sha256 antes/depois provando que **o teste
não altera o pacote** (só muda o cache `.lake/`, ignorado pelo git).

**Teste apenas numa pasta nova contendo exatamente os arquivos deste zip.**
Logs como evidência: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
