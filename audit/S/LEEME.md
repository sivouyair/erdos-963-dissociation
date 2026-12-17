# Nota S · Trece puntos sin seis libres

Proyecto NoelSilva, 17 de diciembre de 2026. El responsable dio instrucciones y la IA realizó la investigación, las comprobaciones y la redacción. Borrador para revisión independiente.

## Resultados

Erdos963_NotaS.pdf contiene dos argumentos con alcances distintos.

- S1 caracteriza el caso de trece números reales sin seis disociados en sentido afín. Las páginas 2–4 incluyen el modelo entero, la reducción a 22 razones, la tabla de compatibilidad y los nueve testigos. Esta parte se puede examinar sin las notas Q y R.
- S2 deduce condicionalmente la cota de 31 impares. Las páginas 5–9 incorporan S1 y reemplazan los filtros anteriores por una criba más corta. Depende de las tres cotas sobre conjuntos de 8, 9 y 10 puntos y de la inclusión en un intervalo para 8, formuladas en la página 1. La cota de 55 precisa además G(5) ≤ 24. Este paquete no demuestra el problema general de Erdős.

## Comprobaciones

Extraer el ZIP y ejecutar desde la carpeta extraída en Linux con Bash, Lean 4.19.0 y Std, Python 3.10 o posterior y las utilidades habituales de GNU, incluidas sha256sum, diff, tee, grep y mktemp. Con elan, lean-toolchain selecciona la versión de Lean. No hace falta Mathlib.

    bash comprobar.sh

El script verifica las huellas, compila los cinco archivos de Lean en un directorio temporal y compara la salida y el registro de axiomas con Lean.txt. Después ejecuta el control de Python y compara su salida con contraste.txt. El cálculo puede tardar varios minutos. Para verificar solo las huellas o repetir el cálculo alternativo se puede usar, respectivamente,

    sha256sum -c SHA256SUMS
    python3 -E contraste.py

Para generar otra copia del PDF con Typst 0.15.2 sin modificar el original se puede ejecutar

    typst compile Nota_S.typ copia.pdf

## Frontera de la verificación

Los enunciados exactos se encuentran en Hexagono.lean, Siete.lean, Trece.lean, Enlaces.lean y Criba.lean. Las pruebas finitas se comprueban en el núcleo de Lean. No se usa native_decide. El archivo contraste.py genera los valores por coeficientes ternarios y examina las 210 selecciones directamente, sin usar los nueve testigos. Incluye también el control de la distancia nueve de la página 8.

Conviene revisar por separado la transferencia del modelo entero, la cobertura de las razones no tabuladas, la reducción de las coordenadas semienteras, el paso de las congruencias a las intersecciones y las premisas externas de S2. La ejecución de los programas no formaliza estos argumentos escritos ni acredita prioridad bibliográfica.

Antecedente del lema de siete y del umbral de catorce en https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen

Notas previas del proyecto en https://github.com/sivouyair/erdos-963-dissociation/tree/v0.2.0 y en el borrador de la nota R.
