# Erdős 963 · Dissociated subsets of real numbers

**Research draft v0.3.0 · Partial Lean 4 verification · 17 December 2026**

[**v0.3.0 · Research record / Registro de avances**](releases/v0.3.0/README.md) · [Note R (PDF)](audit/R/Erdos963_NotaR.pdf) · [Note S (PDF)](audit/S/Erdos963_NotaS.pdf) · [Download files](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.3.0)

[**v0.2.0 · Research record / Registro de avances**](releases/v0.2.0/README.md) · [Note P (PDF)](audit/P/Erdos963_NotaP.pdf) · [Note Q (PDF)](audit/Q/Erdos963_NotaQ.pdf)

[**v0.1.0 · Credit, citation and checksums / Créditos y verificación**](releases/v0.1.0/README.md) · [Snapshot of the 39 files](https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9)

Does every set of 512 distinct real numbers contain nine elements whose 512 subset sums are all different? We study this finite case of [Erdős problem 963](https://www.erdosproblems.com/963). **The proposed bound remains conditional.** The gap is the passage from a hypothetical counterexample to the numerical and modular data used in the proof.

[English manuscript](paper.md) · [Artículo en español (PDF)](audit/Erdos_963_auditoria_512.pdf) · [Notes A–S](notes/README.md) · [Reproduction details in Spanish](audit/LEEME.md)

## What changed in v0.3.0

[Note S](audit/S/Erdos963_NotaS.pdf) proposes a characterization of the thirteen-point case. A set of thirteen distinct reals contains no affinely dissociated six-element subset if and only if it is an arithmetic progression. Here affine dissociation requires distinct sums among subsets of the same size. Pages 2–4 give the reduction and the finite checks. [Lean](audit/S/Trece.lean) verifies the nine witnesses covering 209 of the 210 final choices and checks all 1,716 six-element subsets of the progression. The reduction from arbitrary real sets is a written argument awaiting independent review.

[Note R](audit/R/Erdos963_NotaR.pdf) proposes a classification of eight-point sets by the values common to all their affinely dissociated five-element subsets at coefficient sum three. The classification relies on [a symbolic Python search](audit/R/cubos.py). [Lean](audit/R/Interseccion.lean) proves the diameter contradiction under explicit hypotheses.

For the bound on 32 odd integers, Note S still needs the three intersection bounds for sizes 8, 9 and 10 and the interval inclusion for size 8. The proposed bound of 55 also needs the bound of 24 for positive integers without six dissociated elements. The 512-element result remains conditional.

From the repository root, use Bash, Lean 4.19.0, Python 3.10+, GNU utilities and g++ with C++17 for Note R.

```bash
sha256sum -c releases/v0.3.0/SHA256SUMS
(cd audit/R && bash comprobar.sh)
(cd audit/S && bash comprobar.sh)
```

## What changed in v0.2.0

[Note Q](audit/Q/Erdos963_NotaQ.pdf) proves an exact result for **one fixed set**. Let B consist of the odd numbers from 1 through 23, together with 27 and 29. A finite set of positive integers containing B has no six elements with distinct subset sums if and only if every additional element belongs to {2, 4, 6, 8, 10, 12, 14, 16}. The maximum for this family is 22. See [the Lean proof](audit/Q/Saturacion.lean) and its [axiom report](audit/Q/Lean.txt). [The 32-point count](audit/Q/TreintaDos.lean) forces four equal groups under explicit numerical hypotheses.

[Note P](audit/P/Erdos963_NotaP.pdf) relaxes the special filter at x = 17 to y ≤ 18. It also gives a maximum argument for the eight uniform blocks. See [Maximo.lean](audit/P/Maximo.lean) for the conditional implication and [Lean.txt](audit/P/Lean.txt) for the axioms used.

Run each new audit from the repository root in its own subshell. Both require GNU g++ with C++17 in addition to Bash, Lean 4.19.0, Python 3.10+ and standard GNU utilities.

```bash
(cd audit/P && sha256sum -c SHA256SUMS && bash comprobar.sh)
(cd audit/Q && bash comprobar.sh)
```

The [v0.2.0 record](releases/v0.2.0/README.md) describes the remaining assumptions and the extended replication option.

## What Lean checks in the original audit

| Statement | Source | Scope |
| --- | --- | --- |
| A cycle of eight blocks of size 17 is impossible under explicit residue covers | [Ciclo.lean](audit/Ciclo.lean) | A standalone lemma about lists of integers |
| The numerical filters exclude 66 and force the uniform split at 136 | [Recuento.lean](audit/Recuento.lean) | Finite searches using `native_decide` |
| The size bound is 511 under the stated assumptions | [Enlace.lean](audit/Enlace.lean) | See the inputs of `Auditoria.conditional` |
| Tests with a filter removed, term counts and interpolation coefficients | [Control.lean](audit/Control.lean) and [Coeficientes.lean](audit/Coeficientes.lean) | Checks of specific computations |

The formal files do not define the extremal function on arbitrary real sets. Passing all checks does not establish the proposed 512-element result or the general conjecture. The search proofs depend on the Lean compiler through `Lean.ofReduceBool`. See the full [axiom report](audit/Lean.txt).

## Reproduce the original audit

Use Linux with Bash, Lean 4.19.0, Python 3.10 or newer, and the usual GNU command-line tools. Mathlib is unnecessary. From a clone of this repository run

```bash
cd audit
sha256sum -c SHA256SUMS
bash comprobar.sh
```

This compiles the five Lean files in a temporary directory and runs [Local.py](audit/Local.py). It compares results with the recorded output. The script checks note O only. Earlier notes include separate programs and instructions in the [historical archive](audit/Erdos_963_nueve_512.zip).

## Requests for review

Please open an issue with the relevant note, page or theorem name and a concrete calculation or argument. Reports in English or Spanish are welcome. For v0.3.0, please review the specialization argument in R, pages 4–5, and the reduction to 22 ratios and 210 choices in S, pages 3–4. For earlier work, please check how the hypotheses of [Note P](audit/P/Erdos963_NotaP.pdf) follow from the residue classes and how the exceptional families in [Note J](notes/J.pdf) are covered. [Note Q](audit/Q/Erdos963_NotaQ.pdf) lists the remaining inputs for the bound of 55.

The [manuscript](paper.md) lists all three outstanding reductions. Independent mathematical review is pending. No priority claim is made.

## Research provenance

**NoelSilva** (GitHub account `sivouyair`) initiated the project, gave instructions and authorized publication. **OpenAI ChatGPT and Codex** generated the proposed mathematical arguments, programs, Lean proofs, computational checks and exposition. NoelSilva has not personally verified the mathematics. Repeated computations share mathematical assumptions. Independent review remains pending.

## Licensing and credit

These terms cover the original project material, including the corresponding files in [v0.1.0](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.1.0), to the extent that rights are held by the licensor.

- The original software, including Lean, Python, C++, shell programs and build scripts, is available under the [MIT License](LICENSE).
- The original manuscript, its Typst source, research notes and explanatory text are available under [Creative Commons Attribution 4.0 International](LICENSE-CC-BY-4.0.txt). Please credit NoelSilva for project direction, retain the AI disclosure, link to the [source](https://github.com/sivouyair/erdos-963-dissociation) and [license](https://creativecommons.org/licenses/by/4.0/), and indicate changes.
- The same division applies inside archived project files. Third-party material retains its own terms. Citations do not license the referenced works.

## Resumen en español

La [nota S](audit/S/Erdos963_NotaS.pdf) propone que las únicas configuraciones de trece reales distintos sin seis libres son las progresiones aritméticas. La [nota R](audit/R/Erdos963_NotaR.pdf) estudia los cubos aditivos de ocho puntos. Lean comprueba cálculos finitos y lemas concretos. Falta revisar los argumentos escritos que conectan estos cálculos con conjuntos arbitrarios. Las cotas de 31 y 55 y la propuesta para 512 reales siguen condicionadas. El [registro de v0.3.0](releases/v0.3.0/README.md) detalla las dependencias.

La [nota Q](audit/Q/Erdos963_NotaQ.pdf) prueba que el máximo es 22 para los conjuntos de enteros positivos que contienen los 14 impares especificados y carecen de seis disociados. La [nota P](audit/P/Erdos963_NotaP.pdf) revisa el filtro de 17 en el caso de 512 números reales. Lean comprueba un lema cíclico y dos búsquedas numéricas bajo hipótesis explícitas. **La demostración completa está pendiente.** Las tres premisas que requieren revisión aparecen en la página 4 del [manuscrito en español](audit/Erdos_963_auditoria_512.pdf). Se agradecen contraejemplos, objeciones y comprobaciones independientes.

**Créditos y licencias.** NoelSilva inició el proyecto, dio instrucciones y autorizó su publicación. ChatGPT y Codex de OpenAI generaron los argumentos, las pruebas formales, los programas y la redacción. NoelSilva no ha verificado personalmente los resultados. El código original se distribuye bajo MIT y el manuscrito y las notas originales bajo CC BY 4.0.
