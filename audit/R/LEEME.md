# Nota R · Ocho puntos y cubos aditivos

Proyecto NoelSilva, 17 de diciembre de 2026. Borrador de investigación. El responsable dio instrucciones y la IA realizó el trabajo matemático, el código y la redacción. Pendiente de revisión independiente.

El documento principal es Erdos963_NotaR.pdf. Propone una clasificación para ocho reales distintos y una prueba por diámetros para el reparto de 32 impares en cuatro grupos de ocho. La clasificación depende del razonamiento de las páginas 2 a 5 y 7 y de un cálculo finito en Python. La aplicación global a 55 depende también de los filtros de la nota Q y de la cota para G(5). El paquete deja abiertas la revisión de esas premisas y la cuestión de prioridad.

## Reproducir las comprobaciones

Extraer el archivo ZIP en una carpeta. Usar Linux con Bash, GNU coreutils, grep y diff, Lean 4.19.0 con Std, Python 3.10 o posterior y GNU g++ con C++17. Con elan, lean-toolchain selecciona la versión. Desde la carpeta extraída, ejecutar

    bash comprobar.sh

El script comprueba SHA256SUMS, compila en un directorio temporal, coteja los resultados con Lean.txt, cubos.txt y contraste.txt y termina con «Nota R comprobada.» si todo coincide. Los registros conservan el texto y las dependencias de axiomas que emite Lean. Para recomponer el artículo se puede usar Typst 0.15.2 por separado, con otro nombre de salida para conservar la huella original.

    typst compile Nota_R.typ copia.pdf

## Qué conviene auditar

- Seis.lean formaliza la contradicción para seis puntos bajo las hipótesis detalladas en la página 7.
- cubos.py genera las 545 ecuaciones, reduce por permutaciones, filtra las familias y examina los cortes de dimensiones menores. Usar Python con las aserciones activadas. Las 922 rectas son las que examina el programa tras reducir las familias. La revisión principal consiste en verificar la cobertura de las especializaciones y las cotas de las codificaciones enteras.
- contraste.cpp recorre por otra vía 346 104 conjuntos de ocho enteros con mínimo cero y máximo hasta 24. El control acotado solo sirve para detectar errores.
- TreintaDos.lean procede de Q. El cálculo de uniformidad usa native_decide y depende de Lean.ofReduceBool. El teorema presupone los filtros de Q.
- Diametro.lean e Interseccion.lean comprueban la contradicción geométrica bajo las hipótesis indicadas en sus enunciados. Puente.lean formaliza el paso desde las cuatro alternativas de residuos a la inclusión con seis o más opciones. La derivación de esas alternativas desde la dependencia de siete puntos está en la página 6.
- La clasificación por cubos sigue fuera de Lean. El script permite repetir los cálculos, sin certificar por sí mismo la exhaustividad del razonamiento matemático.

Antecedentes del proyecto en https://github.com/sivouyair/erdos-963-dissociation/tree/v0.2.0
