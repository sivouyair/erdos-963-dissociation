# Erdős 963 · v0.4.0 · Notes T, U and V

**17 December 2026 · Research prerelease for independent review**

[Note V · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/V/Erdos963_NotaV.pdf) · [Note U · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/U/Erdos963_NotaU.pdf) · [Note T · PDF](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/T/Erdos963_NotaT.pdf) · [Source snapshot](https://github.com/sivouyair/erdos-963-dissociation/tree/v0.4.0) · [Previous version](https://github.com/sivouyair/erdos-963-dissociation/releases/tag/v0.3.0)

## Qué se propone

¿De cualesquiera 512 números reales distintos se pueden elegir nueve cuyas 512 sumas de subconjuntos sean todas diferentes, incluida la suma vacía? La [nota V](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/V/Erdos963_NotaV.pdf) propone una demostración asistida por computadora de este caso finito del [problema 963 de Erdős](https://www.erdosproblems.com/963). **La propuesta está pendiente de revisión independiente.** No se afirma una solución para todo n, optimalidad de las cotas ni prioridad bibliográfica.

Sea G(k) el tamaño máximo de un conjunto de enteros positivos sin k + 1 elementos disociados y sea F(k) su análogo entre los impares positivos. La propiedad de disociación exige que todas las sumas de subconjuntos sean distintas.

| Nota | Cota propuesta | Qué conviene revisar |
| --- | --- | --- |
| [T](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/T/Erdos963_NotaT.pdf) | G(6) ≤ 55 | Cobertura de las intersecciones y del argumento para 25 positivos, págs. 2–5 y 8–11. Revisar también la dependencia de [S](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/T/S/Erdos963_NotaS.pdf). |
| [U](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/U/Erdos963_NotaU.pdf) | F(7) ≤ 65 | Generación de familias y pruebas locales, págs. 3–5. Paso a las restricciones modulares, págs. 6–9. |
| [V](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/V/Erdos963_NotaV.pdf) | F(8) ≤ 135 | Cota para 17 puntos, págs. 4–5. Restricciones de las clases, interpolación y cierre cíclico, págs. 8 y 10–13. |

Al dividir por la mayor potencia común de dos queda algún impar. Añadirlo a una selección disociada de pares preserva la disociación por paridad. Se divide la parte par por dos y se repite la normalización si hace falta. Con las cotas propuestas se obtendría G(8) ≤ 135 + 65 + 55 = 255. La página 1 de V explica el paso a magnitudes positivas y su representación por enteros. Admitiendo ambos signos y el cero, el máximo para reales sin nueve disociados sería a lo sumo 2 × 255 + 1 = 511.

**Corrección en U.** La búsqueda vuelve a ensayar sextetos con cuatro puntos originales y dos puntos adicionales posteriores al primero. La omisión en ramas de L y M podía dejar candidatos de más. Para auditar V deben usarse las listas incluidas en U.

**Qué comprueban los programas de V.** Con las restricciones propuestas, C++ y Python dejan un único reparto de 136 impares en ocho clases, todas de tamaño 17. Los recorridos se solapan y comparten premisas. El descarte de ese reparto es un argumento escrito en la página 13. La página 14 muestra que al relajar un límite de 20 a 22 aparece otro reparto numérico. Su aparición no demuestra la existencia de un contraejemplo.

## Scope and review

This is a proposed computer-assisted argument for the finite case of 512 distinct real numbers. The three proposed upper bounds concern positive integers with no dissociated seven, odd positive integers with no dissociated eight, and odd positive integers with no dissociated nine, respectively. The counts in V agree on the uniform split under the stated constraints. Reviewers should check why every hypothetical counterexample must obey those constraints and why the uniform split is impossible. Lean verifies selected parts of S and T. A complete formal proof remains outstanding.

[Open a review issue](https://github.com/sivouyair/erdos-963-dissociation/issues/new) in Spanish or English with the note, page, proposed correction or counterexample, and the command and output if relevant.

## Reproducción / Reproduction

The V archive contains U, which contains T, which includes S. Each note has its own checks. For V alone extract Erdos963_NotaV.zip and run `bash comprobar.sh` inside Erdos963_NotaV. To verify all six downloaded files, put the three PDFs, three ZIPs and DOWNLOADS.sha256 together and run `sha256sum -c DOWNLOADS.sha256`.

Desde la raíz de una copia de la etiqueta v0.4.0, ejecutar en Linux con Bash, utilidades GNU, Python 3.10 o posterior, g++ con C++17 y UBSan. Para T y su anexo S se requiere además Lean 4.19.0. Las búsquedas completas pueden tardar varios minutos.

```bash
sha256sum -c releases/v0.4.0/SHA256SUMS
(cd audit/T && bash comprobar.sh)
(cd audit/U && bash comprobar.sh)
(cd audit/V && bash comprobar.sh)
```

El modo `--rapido` de cada script omite parte de los cálculos. Véanse las instrucciones de [T](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/T/LEEME.md), [U](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/U/LEEME.md) y [V](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/audit/V/LEEME.md). Las huellas verifican la integridad de los archivos. La revisión matemática de los pasos escritos sigue pendiente.

## Créditos / Credit

NoelSilva initiated the project, provided instructions and authorized publication. OpenAI ChatGPT and Codex generated the mathematical arguments, code, formal checks and text. NoelSilva has not personally verified the mathematics. Original software is under [MIT](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/LICENSE) and original writing under [CC BY 4.0](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/LICENSE-CC-BY-4.0.txt), subject to the [repository terms](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/README.md#licensing-and-credit). See [CITATION.cff](https://github.com/sivouyair/erdos-963-dissociation/blob/v0.4.0/CITATION.cff).
