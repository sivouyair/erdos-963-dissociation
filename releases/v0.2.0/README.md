# Erdős 963 · v0.2.0 · Notes P and Q

**17 December 2026 · Research draft for independent review**

[Note P · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/P/Erdos963_NotaP.pdf) · [Note Q · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/Erdos963_NotaQ.pdf) · [Source snapshot](https://github.com/sivouyair/erdos-963-dissociation/tree/v0.2.0) · [Previous release](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.1.0)

## Results and limits

**Note Q.** Let B = {1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 27, 29}. Among finite sets of positive integers containing B and having no six elements with distinct subset sums, there is a unique largest set. It consists of B together with all eight even numbers from 2 to 16. The Lean declarations [`exactFamily`, `bound22` and `dataC`](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/Saturacion.lean) establish this local result. The upper bound is independent of the native search. The converse uses `native_decide`. A separate [count of 32 odd integers](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/TreintaDos.lean) leaves only (8, 8, 8, 8) under the stated filters.

**Note P.** The revised search at 136 retains only the uniform row when the special rule at x = 17 permits y up to 18. The [new maximum argument](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/P/Maximo.lean) excludes a cycle satisfying the stated transition rule. The derivation of the inputs from arbitrary sets is still open to review.

**Scope.** The bound of 55 for positive integers without seven dissociated elements and the proposed 512-element result remain conditional. Independent review is pending. We make no claim of novelty, priority or a general solution to Erdős problem 963.

## Registro en español

La nota Q establece en Lean el máximo exacto de 22 para la familia descrita arriba. La nota P presenta la regla revisada de 17 y el argumento de máximo. Se incluyen los [404 testigos](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/testigos.txt), los informes de axiomas de [P](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/P/Lean.txt) y [Q](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/Lean.txt) y las guías de reproducción de [P](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/P/LEEME.md) y [Q](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/audit/Q/LEEME.md). La última página de cada nota identifica las premisas pendientes.

## Reproduction

From the root of a v0.2.0 checkout, with Lean 4.19.0, Bash, Python 3.10+, g++ with C++17 and GNU utilities, run

```bash
sha256sum -c releases/v0.2.0/SHA256SUMS
(cd audit/P && bash comprobar.sh)
(cd audit/Q && bash comprobar.sh)
```

For both original traversals of J and the computations of E, use `bash comprobar.sh --completo` inside `audit/Q` with unzip installed. For standalone downloads, save both PDFs, both ZIP files and `DOWNLOADS.sha256` together and run `sha256sum -c DOWNLOADS.sha256`. Extract each ZIP into a separate directory.

## Credit and citation

NoelSilva (project direction). *Towards Erdős Problem 963: A Cyclic Obstruction and Partial Lean Verification for the 512-Element Case*. Research draft v0.2.0, 17 December 2026. [GitHub](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.2.0).

NoelSilva initiated the project, provided instructions and authorized publication. OpenAI ChatGPT and Codex generated the mathematical arguments, computations, formal proofs and text. NoelSilva has not personally verified the mathematics. The project's original software is covered by the [MIT License](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/LICENSE) and its original text and notes by [CC BY 4.0](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.2.0/LICENSE-CC-BY-4.0.txt). Third-party terms remain in effect.
