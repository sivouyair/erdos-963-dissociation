# Erdős 963 · Dissociated subsets of real numbers

**Research draft v0.5.0 · 17 December 2026 · Independent review requested**

[**AE · 48-page manuscript in Spanish**](audit/AE/Erdos963_AE.pdf) · [Reproduction package](releases/v0.5.0/Erdos963_AE.zip) · [Release notes](releases/v0.5.0/README.md) · [Review questions](audit/AE/REVISION.md)

Does every set of 512 distinct real numbers contain nine elements whose 512 subset sums are all different, including the empty sum? **Edition AE proposes a computer-assisted proof of this finite case of [Erdős problem 963](https://www.erdosproblems.com/963).** Independent review is pending. The general conjecture remains outside the claim.

**Correction to v0.4.0.** Please use the [AE text and programs](audit/AE/) for U and V. In degree four, interchanging the two residue classes preserves the residue associated with omitting the added point. U now uses a weaker exclusion. V replaces two bounds and recomputes the affected tables. See [the changes and verification results](releases/v0.5.0/README.md).

NoelSilva initiated and directed the project through instructions. OpenAI ChatGPT and Codex generated the arguments, computations and text. NoelSilva has not personally verified the mathematics.

**18 December 2026 · [AQ supplement for review](audit/AQ/)** — Can one always choose seven elements from 23 distinct integers so that their 35 triple sums are distinct? AQ gives a second computer-assisted argument for the local lemma in AE. [Spanish PDF](audit/AQ/Erdos963_AQ.pdf) · [Download code and witnesses](audit/Erdos963_AQ.zip) · [Review discussion](https://github.com/sivouyair/erdos-963-dissociation/issues/1)

## Review v0.5.0

Start with the first four pages of the [PDF](audit/AE/Erdos963_AE.pdf). Each block then has its own page numbers. The table describes a set with no dissociated subset of the indicated size.

| Block in AE | Domain and excluded subset | Proposed upper bound | PDF pages |
| --- | --- | ---: | ---: |
| [T](audit/AE/T/) | Positive integers, no dissociated seven | 55 | 15–25 |
| [U](audit/AE/U/) | Positive odd integers, no dissociated eight | 65 | 26–34 |
| [V](audit/AE/V/) | Positive odd integers, no dissociated nine | 135 | 35–48 |

The three estimates would imply at most 255 positive integers and at most 511 distinct reals without a dissociated nine. See [reproduction instructions](audit/AE/LEEME.md) and [report findings in English or Spanish](https://github.com/sivouyair/erdos-963-dissociation/issues).

```bash
cd audit/AE
bash comprobar.sh --breve
```

## Earlier versions

[**v0.4.0 · Research record / Registro de avances**](releases/v0.4.0/README.md) · [Note V (PDF)](audit/V/Erdos963_NotaV.pdf) · [Note U (PDF)](audit/U/Erdos963_NotaU.pdf) · [Note T (PDF)](audit/T/Erdos963_NotaT.pdf) · [Complete V archive including U, T and S](releases/v0.4.0/Erdos963_NotaV.zip)

[**v0.3.0 · Research record / Registro de avances**](releases/v0.3.0/README.md) · [Note R (PDF)](audit/R/Erdos963_NotaR.pdf) · [Note S (PDF)](audit/S/Erdos963_NotaS.pdf) · [Download files](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.3.0)

[**v0.2.0 · Research record / Registro de avances**](releases/v0.2.0/README.md) · [Note P (PDF)](audit/P/Erdos963_NotaP.pdf) · [Note Q (PDF)](audit/Q/Erdos963_NotaQ.pdf)

[**v0.1.0 · Credit, citation and checksums / Créditos y verificación**](releases/v0.1.0/README.md) · [Snapshot of the 39 files](https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9)

[Earlier English manuscript](paper.md) · [Artículo anterior en español (PDF)](audit/Erdos_963_auditoria_512.pdf) · [Notes A–V](notes/README.md) · [Original audit in Spanish](audit/LEEME.md)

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

Please open an issue with the relevant note, page or theorem name and a concrete calculation or argument. Reports in English or Spanish are welcome. For v0.5.0, please examine the [three review questions](audit/AE/REVISION.md), especially the corrected argument in AE, page 3. For v0.3.0, please review the specialization argument in R, pages 4–5, and the reduction to 22 ratios and 210 choices in S, pages 3–4. For earlier work, please check how the hypotheses of [Note P](audit/P/Erdos963_NotaP.pdf) follow from the residue classes and how the exceptional families in [Note J](notes/J.pdf) are covered. [Note Q](audit/Q/Erdos963_NotaQ.pdf) lists the remaining inputs for the bound of 55.

The [earlier manuscript](paper.md) lists the three reductions addressed by T, U and V. Independent mathematical review is pending. No priority claim is made.

## Research provenance

**NoelSilva** (GitHub account `sivouyair`) initiated the project, gave instructions and authorized publication. **OpenAI ChatGPT and Codex** generated the proposed mathematical arguments, programs, Lean proofs, computational checks and exposition. NoelSilva has not personally verified the mathematics. Repeated computations share mathematical assumptions. Independent review remains pending.

## Licensing and credit

These terms cover the original project material, including the corresponding files in [v0.1.0](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.1.0), to the extent that rights are held by the licensor.

- The original software, including Lean, Python, C++, shell programs and build scripts, is available under the [MIT License](LICENSE).
- The original manuscript, its Typst source, research notes and explanatory text are available under [Creative Commons Attribution 4.0 International](LICENSE-CC-BY-4.0.txt). Please credit NoelSilva for project direction, retain the AI disclosure, link to the [source](https://github.com/sivouyair/erdos-963-dissociation) and [license](https://creativecommons.org/licenses/by/4.0/), and indicate changes.
- The same division applies inside archived project files. Third-party material retains its own terms. Citations do not license the referenced works.

## Resumen en español

**Suplemento AQ del 18 de diciembre de 2026.** La [nota de seis páginas](audit/AQ/Erdos963_AQ.pdf) propone una segunda prueba del umbral de 23 enteros para siete elementos con todas sus sumas de tres distintas. El [paquete reproducible](audit/Erdos963_AQ.zip) incluye los 129 ejemplos del filtro de parejas de U y un testigo por caso. Se solicita revisión independiente de la cobertura de las familias.

La [edición AE](audit/AE/Erdos963_AE.pdf) integra las cotas propuestas de 55, 65 y 135 y corrige dos usos de la paridad en el argumento de grado cuatro. Si se validan todas las reducciones, entre 512 reales distintos habría nueve con todas sus sumas de subconjuntos diferentes. La revisión matemática independiente sigue pendiente. El [registro v0.5.0](releases/v0.5.0/README.md) documenta los cambios y las [preguntas para revisores](audit/AE/REVISION.md) indican los pasos prioritarios.

### Antecedentes hasta v0.3.0

La [nota S](audit/S/Erdos963_NotaS.pdf) propone que las únicas configuraciones de trece reales distintos sin seis libres son las progresiones aritméticas. La [nota R](audit/R/Erdos963_NotaR.pdf) estudia los cubos aditivos de ocho puntos. Lean comprueba cálculos finitos y lemas concretos. Falta revisar los argumentos escritos que conectan estos cálculos con conjuntos arbitrarios. Las cotas de 31 y 55 y la propuesta para 512 reales siguen condicionadas. El [registro de v0.3.0](releases/v0.3.0/README.md) detalla las dependencias.

La [nota Q](audit/Q/Erdos963_NotaQ.pdf) prueba que el máximo es 22 para los conjuntos de enteros positivos que contienen los 14 impares especificados y carecen de seis disociados. La [nota P](audit/P/Erdos963_NotaP.pdf) revisa el filtro de 17 en el caso de 512 números reales. Lean comprueba un lema cíclico y dos búsquedas numéricas bajo hipótesis explícitas. **La demostración completa está pendiente.** Las tres premisas que requieren revisión aparecen en la página 4 del [manuscrito en español](audit/Erdos_963_auditoria_512.pdf). Se agradecen contraejemplos, objeciones y comprobaciones independientes.

**Créditos y licencias.** NoelSilva inició el proyecto, dio instrucciones y autorizó su publicación. ChatGPT y Codex de OpenAI generaron los argumentos, las pruebas formales, los programas y la redacción. NoelSilva no ha verificado personalmente los resultados. El código original se distribuye bajo MIT y el manuscrito y las notas originales bajo CC BY 4.0.
