# Erdős 963 · v0.5.0 · Edition AE

**17 December 2026 · Research prerelease for independent review**

[Manuscript in Spanish](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/audit/AE/Erdos963_AE.pdf) · [Reproduction package](https://github.com/sivouyair/erdos-963-dissociation/releases/download/v0.5.0/Erdos963_AE.zip) · [Review questions](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/audit/AE/REVISION.md) · [Previous version](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.4.0)

## What is being claimed

Edition AE proposes that any 512 distinct real numbers contain nine elements with 512 different subset sums, including the empty sum. The estimates 55, 65 and 135 would bound the size of an exceptional set by 255 positive integers and then by 511 distinct reals. The proof is under review. No claim of optimality, priority or a solution for arbitrary n is made.

## Correcciones respecto a v0.4.0

En grado cuatro, cambiar de lado preserva el residuo propio porque 4(α + m) ≡ 4α módulo 2m. En la versión anterior, una diferencia podía requerir el punto añadido en los dos sentidos. La edición AE incorpora los cambios siguientes.

- **U, página 9 del bloque.** La alternativa a ≥ 19 ahora exige también c ≥ 10. Al retirar por completo la alternativa quedan 16 repartos de tamaños. Con la regla corregida no queda ninguno. El recorrido en C++ examina 16 295 340 divisiones.
- **AE, página 3, y V, páginas 6, 8 y 12.** Se sustituyen las cotas de grado cuatro para seis y siete libres. Los dos recorridos completos de V consideran 161 090 159 divisiones y dejan únicamente ocho clases de 17. V, página 13, contiene el argumento escrito para excluirlas.
- **T.** Un comprobador adicional recorre las 18 276 listas numéricas, sus extensiones y los 404 sextetos testigo. La cobertura de las familias originales sigue requiriendo revisión.

The [review guide](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/audit/AE/REVISION.md) identifies three parts that can be examined separately. Please report gaps or counterexamples in [Issues](https://github.com/sivouyair/erdos-963-dissociation/issues), in English or Spanish, with the block, page and assumptions used.

## Reproduction

Place the PDF, ZIP and DOWNLOADS.sha256 from the release in one directory. Use Linux, Bash, GNU coreutils, cmp, diff, Python 3.10 or later and g++ with C++17 and UBSan.

```bash
sha256sum -c DOWNLOADS.sha256
python3 -m zipfile -e Erdos963_AE.zip reproduced
cd reproduced/AE
bash comprobar.sh --breve
bash comprobar.sh
```

The short check omits the long searches. The default command runs the Python and C++ checks. The separate `--lean` option requires Lean 4.19.0. Lean logs in this package come from v0.4.0 and were not regenerated for this edition. Formal verification covers selected results. The programs share mathematical assumptions.

## Credit and reuse

NoelSilva initiated the project, supplied instructions and authorized publication. OpenAI ChatGPT and Codex generated the mathematical arguments, code, calculations and writing. NoelSilva has not personally verified the mathematics. Original software is licensed under [MIT](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/LICENSE) and original writing under [CC BY 4.0](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/LICENSE-CC-BY-4.0.txt). See [citation metadata](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.5.0/CITATION.cff).
