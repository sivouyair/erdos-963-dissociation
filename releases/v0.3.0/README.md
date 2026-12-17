# Erdős 963 · v0.3.0 · Notes R and S

**17 December 2026 · Research draft for independent review**

[Note R · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/R/Erdos963_NotaR.pdf) · [Note S · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/S/Erdos963_NotaS.pdf) · [Source snapshot](https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0) · [Previous release](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.2.0)

## Results and scope

**Note S.** The proposed equality case states that thirteen distinct real numbers contain no affinely dissociated six-element subset if and only if they form an arithmetic progression. A set is affinely dissociated if two different subsets of equal size always have different sums. The argument builds on the [seven-point lemma and fourteen-point threshold of Plasma AI](https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen). After a written reduction, nine explicit witnesses exclude 209 of 210 choices. Lean checks these witnesses and all 1,716 six-element subsets of the surviving progression. The calculations in S use the Lean kernel. See [Trece.lean](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/S/Trece.lean) and the [axiom report](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/S/Lean.txt).

**Note R.** For eight distinct reals, take the intersection of the values of signed sums with coefficients in {−1, 0, 1} summing to three over all affinely dissociated five-element subsets. The proposed classification gives at least eight common values exactly for translates of the eight distinct subset sums of three generators. The necessity argument uses [a finite search in Python](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/R/cubos.py). A separate C++ check covers 346,104 bounded integer sets. Lean proves selected lemmas and the cycle contradiction under explicit assumptions. The inherited count from Q uses native evaluation. See the [axiom report](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/R/Lean.txt).

**Open checks.** Note S reduces the 31-odd-integer bound to intersection estimates for sizes 8, 9 and 10 and an interval inclusion for size 8. The proposed bound of 55 also needs the upper bound of 24 in dimension five. The 512-element case remains conditional. Independent review is pending. No claim of priority or general solution is made.

## Registro en español

La nota S propone que los únicos conjuntos de trece reales distintos sin seis libres son las progresiones aritméticas. La nota R propone una caracterización de los cubos aditivos de ocho puntos. Agradecemos en especial la revisión de las especializaciones en R, páginas 4–5, y del paso a las 22 razones y las 210 posibilidades en S, páginas 3–4. Los cálculos finitos y los lemas formales están disponibles junto con los argumentos escritos. Las cotas de 31 y 55 y la propuesta para 512 reales siguen condicionadas.

## Reproduction

From the root of the tagged checkout, use Bash, Lean 4.19.0, Python 3.10+, GNU utilities and g++ with C++17 for R.

```bash
sha256sum -c releases/v0.3.0/SHA256SUMS
(cd audit/R && bash comprobar.sh)
(cd audit/S && bash comprobar.sh)
```

For standalone downloads, save the two PDFs, both ZIPs and `DOWNLOADS.sha256` together. Run `sha256sum -c DOWNLOADS.sha256`. Extract each ZIP into a separate directory. See the guides for [R](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/R/LEEME.md) and [S](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/audit/S/LEEME.md).
## Credit and citation

NoelSilva (project direction). *Towards Erdős Problem 963: A Cyclic Obstruction and Partial Lean Verification for the 512-Element Case*. Research draft v0.3.0, 17 December 2026. [GitHub](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.3.0).

NoelSilva initiated the project, provided instructions and authorized publication. OpenAI ChatGPT and Codex generated the mathematical arguments, computations, formal proofs and text. NoelSilva has not personally verified the mathematics. The project's original software is covered by the [MIT License](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/LICENSE) and its original text and notes by [CC BY 4.0](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/LICENSE-CC-BY-4.0.txt). Third-party terms remain in effect.
