# Erdős 963 · Dissociated subsets of real numbers

**Research draft for review · Partial Lean 4 verification · 17 December 2026**

[**v0.1.0 · Credit, citation and checksums / Créditos y verificación**](releases/v0.1.0/README.md) · [Snapshot of the 39 files](https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9)

Does every set of 512 distinct real numbers contain nine elements whose 512 subset sums are all different? We study this finite case of [Erdős problem 963](https://www.erdosproblems.com/963). **The proposed bound remains conditional.** The gap is the passage from a hypothetical counterexample to the numerical and modular data used in the proof.

[English manuscript](paper.md) · [Artículo en español (PDF)](audit/Erdos_963_auditoria_512.pdf) · [Notes A–O](notes/README.md) · [Reproduction details in Spanish](audit/LEEME.md)

## What Lean checks

| Statement | Source | Scope |
| --- | --- | --- |
| A cycle of eight blocks of size 17 is impossible under explicit residue covers | [Ciclo.lean](audit/Ciclo.lean) | A standalone lemma about lists of integers |
| The numerical filters exclude 66 and force the uniform split at 136 | [Recuento.lean](audit/Recuento.lean) | Finite searches using `native_decide` |
| The size bound is 511 under the stated assumptions | [Enlace.lean](audit/Enlace.lean) | See the inputs of `Auditoria.conditional` |
| Tests with a filter removed, term counts and interpolation coefficients | [Control.lean](audit/Control.lean) and [Coeficientes.lean](audit/Coeficientes.lean) | Checks of specific computations |

The formal files do not define the extremal function on arbitrary real sets. Passing all checks does not establish the proposed 512-element result or the general conjecture. The search proofs depend on the Lean compiler through `Lean.ofReduceBool`. See the full [axiom report](audit/Lean.txt).

## Reproduce the audit

Use Linux with Bash, Lean 4.19.0, Python 3.10 or newer, and the usual GNU command-line tools. Mathlib is unnecessary. From a clone of this repository run

```bash
cd audit
sha256sum -c SHA256SUMS
bash comprobar.sh
```

This compiles the five Lean files in a temporary directory and runs [Local.py](audit/Local.py). It compares results with the recorded output. The script checks note O only. Earlier notes include separate programs and instructions in the [historical archive](audit/Erdos_963_nueve_512.zip).

## Requests for review

Please open an issue with the relevant note, page or theorem name and a concrete calculation or argument. Reports in English or Spanish are welcome. The highest priority is the rule for **x = 17** in [note N, pages 6–9](notes/N.pdf). The cyclic lemma handles the uniform case, but the rule still matters for nonuniform rows. Two test cases reappear when it is removed.

The [manuscript](paper.md) lists all three outstanding reductions. Independent mathematical review is pending. No priority claim is made.

## Research provenance

**NoelSilva** (GitHub account `sivouyair`) initiated the project, gave instructions and authorized publication. **OpenAI ChatGPT and Codex** generated the proposed mathematical arguments, programs, Lean proofs, computational checks and exposition. NoelSilva has not personally verified the mathematics. Repeated computations share mathematical assumptions. Independent review remains pending.

## Licensing and credit

These terms cover the original project material, including the corresponding files in [v0.1.0](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.1.0), to the extent that rights are held by the licensor.

- The original software, including Lean, Python, C++, shell programs and build scripts, is available under the [MIT License](LICENSE).
- The original manuscript, its Typst source, research notes and explanatory text are available under [Creative Commons Attribution 4.0 International](LICENSE-CC-BY-4.0.txt). Please credit NoelSilva for project direction, retain the AI disclosure, link to the [source](https://github.com/sivouyair/erdos-963-dissociation) and [license](https://creativecommons.org/licenses/by/4.0/), and indicate changes.
- The same division applies inside archived project files. Third-party material retains its own terms. Citations do not license the referenced works.

## Resumen en español

Se investiga el caso de 512 números reales. Lean comprueba un lema cíclico y dos búsquedas numéricas bajo hipótesis explícitas. **La demostración completa está pendiente.** Las tres premisas que requieren revisión aparecen en la página 4 del [manuscrito en español](audit/Erdos_963_auditoria_512.pdf). Se agradecen contraejemplos, objeciones y comprobaciones independientes.

**Créditos y licencias.** NoelSilva inició el proyecto, dio instrucciones y autorizó su publicación. ChatGPT y Codex de OpenAI generaron los argumentos, las pruebas formales, los programas y la redacción. NoelSilva no ha verificado personalmente los resultados. El código original se distribuye bajo MIT y el manuscrito y las notas originales bajo CC BY 4.0.
