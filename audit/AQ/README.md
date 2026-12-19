# Seven affinely dissociated elements among 23 integers

**AQ · 18 December 2026 · Computer-assisted argument submitted for public review**

[Six-page note in Spanish](Erdos963_AQ.pdf) · [Instrucciones en español](LEEME.md) · [Report an error or a partial check](https://github.com/sivouyair/erdos-963-dissociation/issues/1)

Does every set of 23 distinct integers contain seven whose 35 three-element sums are distinct? AQ proposes a proof of this sharp threshold. For seven points the triple-sum condition is equivalent to distinct subset sums **within each fixed cardinality**. Ordinary dissociation also requires comparisons across cardinalities. The claim here concerns the local lemma in sections S and U of [edition AE](https://github.com/sivouyair/erdos-963-dissociation/tree/v0.5.0/audit/AE). The proposed result for 512 reals needs further arguments. No priority claim is made.

## A small check

There are no such sevens in the integers from 0 through 21. In the interval from 0 through 22 there are exactly two, interchanged by reflection. One is {0, 1, 2, 10, 16, 19, 22}. The file [testigos.tsv](testigos.tsv) also supplies a seven for each of the [129 cases](casos_U.tsv) in the earlier pair test. The first column is the one-based case number.

From this directory on Linux with Bash, GNU utilities, Python 3.10+ and g++ supporting C++20, run the following checks.

```bash
bash reproducir.sh --rapido
bash reproducir.sh --ambos
```

The first command checks the intervals, witnesses and listed models. The second also runs the symbolic search twice, reversing candidate order. The two runs share code. The earlier search is available separately through `bash reproducir.sh --anterior`.

## Where a review would help

1. In [ampliar.cpp](ampliar.cpp), inspect the projection when the first reference loses freedom and when a later pair fails. Does every realization pass to at least one branch?
2. In [comparar.py](comparar.py), check that the affine images preserve all twelve distinct points. Both orders of the search reduce to [two families, thirteen exceptional lists and the thirteen-point progression](minimo).
3. In [cierre.cpp](cierre.cpp), check the coverage of both parity splits, 12 + 11 and 13 + 10. A successful run checks the implementation under the mathematical reductions in the note.

Independent mathematical review is pending. NoelSilva initiated and directed the project through instructions. OpenAI ChatGPT and Codex generated the arguments, code and writing. NoelSilva has not personally verified the mathematics. Original text and notes are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Original code is under [MIT](LICENSE).
