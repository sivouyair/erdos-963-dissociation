# Erdős 963 · Research record v0.1.0

**17 December 2026 · Draft for independent review**  
[Original revision](https://github.com/sivouyair/erdos-963-dissociation/commit/e94207e25d209d8ec7c8f25b68baa88bbc3938e9) · [English manuscript](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/paper.md) · [Manuscrito en español](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Erdos_963_auditoria_512.pdf) · [Notes A–O](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/notes/README.md)

## Credit and suggested citation

> sivouyair (project direction). *Towards Erdős Problem 963: A Cyclic Obstruction and Partial Lean Verification for the 512-Element Case*. Research draft v0.1.0, 17 December 2026. Substantial AI assistance from OpenAI ChatGPT and Codex. [GitHub, revision e94207e25d20](https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9).

**Contributions.** The holder of the GitHub account `sivouyair` directed the project and decided to publish the draft for review. OpenAI ChatGPT and Codex generated substantial portions of the proposed arguments, computational checks, Lean 4 formalizations, code and exposition. This disclosure is part of the [original record](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/README.md#research-provenance). Independent mathematical review remains pending. This record makes no claim of priority or novelty.

## What a reviewer can check

| Question | Evidence in this revision |
| --- | --- |
| Why is the cycle impossible? | In [Ciclo.lean](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Ciclo.lean), `noCycle` excludes eight blocks of 17 integers under explicit residue-cover hypotheses. The common congruence level would have to increase strictly all the way around the cycle. |
| What did the searches establish? | [Enlace.lean](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Enlace.lean) rules out a row of size 66 and forces a uniform row at 136 under the encoded filters. Both searches rely on the Lean compiler via [Lean.ofReduceBool](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Lean.txt). |
| Does this settle the 512-element case? | **It remains open in this draft.** The bound of 511 for a hypothetical counterexample depends on the three reductions in [section 4](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/paper.md#4-outstanding-proof-obligations). |

Start with **the rule for x = 17** in [note N, pp. 6–9](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/notes/N.pdf#page=6). Removing that rule admits [two nonuniform numerical patterns](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Control.lean). Whether actual sets realize these patterns is unknown. A review report should identify the exact step checked, its hypotheses and any independent argument or counterexample. [Open a review issue](https://github.com/sivouyair/erdos-963-dissociation/issues/new).

## Registro en español

La cuenta **sivouyair** dirigió el proyecto y decidió publicar el borrador. **ChatGPT y Codex de OpenAI** generaron partes sustanciales de los argumentos propuestos, el código, las formalizaciones en Lean 4, las comprobaciones y la redacción.

Quedan tres pasos por justificar para aplicar el resultado a conjuntos de números reales. P1 requiere acotar el resto por 55. P2 requiere deducir los filtros de la búsqueda de 66 elementos. P3 requiere deducir los filtros para 136 elementos y las coberturas del caso uniforme. La [página 4 del manuscrito](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/audit/Erdos_963_auditoria_512.pdf#page=4) detalla estas obligaciones. La revisión matemática independiente sigue pendiente.

## Verify the original files

The snapshot contains 39 files. Its Git tree is `1b9bac3fbca5f3bb6492c1cfbbc4f5e86cb09504`. The following commands use a clean checkout because the current README may have changed. Run from a clone containing the original revision.

```bash
git worktree add --detach ../erdos963-v010 e94207e25d209d8ec7c8f25b68baa88bbc3938e9
cd ../erdos963-v010
curl -fsSL https://raw.githubusercontent.com/sivouyair/erdos-963-dissociation/main/releases/v0.1.0/SHA256SUMS -o ../erdos963-v010.sha256
echo 'd05d01976e4a14fbeda3d0527c8fbc7e89d828e7a9565f4bbee22146263afe05  ../erdos963-v010.sha256' | sha256sum -c - && sha256sum -c ../erdos963-v010.sha256
```

A successful comparison confirms file integrity. To repeat the mathematical computations, follow the separate [audit instructions](https://github.com/sivouyair/erdos-963-dissociation/blob/e94207e25d209d8ec7c8f25b68baa88bbc3938e9/README.md#reproduce-the-audit).
