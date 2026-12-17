# Erdős 963 · Nota O · Auditoría del caso 512

El archivo Erdos_963_auditoria_512.pdf contiene el manuscrito. La sección 3 da el argumento cíclico y la sección 5 detalla las hipótesis que siguen abiertas a revisión. Los fuentes de la nota O son nuevos. Erdos_963_nueve_512.zip conserva el paquete de la nota N con las notas anteriores anidadas. Extraer cada paquete en su propia carpeta.

## Reproducir los resultados de O

En Linux se necesitan Bash, Lean 4.19.0, Python 3.10 o posterior, diff, grep, mktemp, cat y tee. No se usa Mathlib. El archivo lean-toolchain permite elegir la versión en una instalación con elan. Para repetir el análisis en la carpeta extraída, usar

    sha256sum -c SHA256SUMS
    bash comprobar.sh

El programa genera los módulos en un directorio temporal y exige las salidas registradas en Lean.txt y Local.txt. No acepta advertencias ni pruebas con sorryAx. La orden puede tardar algunos minutos. No se requiere Typst para ejecutar las comprobaciones. Para editar el artículo se incluye Articulo.typ, compilado con Typst 0.15.2. El PDF regenerado puede variar en metadatos.

## Qué afirma cada teorema

- Ciclo.lean usa listas de enteros. Block da longitud, un nivel de congruencia común y un máximo de once entradas en cada residuo del nivel siguiente. El teorema noCycle demuestra que no existen ocho de estas listas con las coberturas de RingData. No usa las tablas.
- Recuento.lean recalcula las restricciones con naturales, con resta truncada en cero. En los casos relevantes las excepciones de tablas no aplicables reciben una cota inactiva de 200. best maximiza en las particiones u + v = n con u ≥ v ≥ 1 y u ≤ cap. La búsqueda recorre las dos mitades en ambas orientaciones. no66 y only136 usan native_decide, que confía en el compilador de Lean mediante Lean.ofReduceBool.
- Enlace.lean fija cada desigualdad y cada pertenencia en la estructura Row. found demuestra el paso de una fila a una búsqueda positiva cuando difiere de lo permitido. exclude66 y force136 descartan 66 y fuerzan la uniformidad en 136. conditional combina estas proposiciones con noCycle bajo las premisas del artículo. La reducción desde un conjunto de reales a estas premisas no se ha formalizado.
- Control.lean comprueba las multiplicidades de signos y un control positivo. En la prueba de sensibilidad d solo interviene en el filtro especial de x = 17. Darle valor cero en esa prueba local al evaluar x = 17 equivale a retirar el filtro, sin cambiar los otros. Las dos filas son controles de tamaños y no se afirma que se realicen por conjuntos de enteros.
- Coeficientes.lean hace la multiplicación de polinomios coeficiente a coeficiente y comprueba las listas resultantes para las rejillas indicadas. bound17 formaliza la suma de cupos, dadas las cotas parciales. La justificación de la cobertura geométrica y el teorema de interpolación quedan en el razonamiento escrito.

## Diferencias respecto de los filtros de N

En 66, g7 contiene de forma íntegra las nueve condiciones que se usan. Se retiraron las llamadas a siete, f7 y q7 del archivo siete.py de N, recuperando explícitamente solo la condición a ≥ 27, d > 0, a + d ≤ 43 en ese régimen. Entre las antiguas condiciones omitidas están las de a = 19, 20 o 21 con c grande, la prueba anterior para 22 a 26 y el límite adicional de b para a = 20 o 22 y c ≥ 19. Varias son redundantes. En f7 se conserva la prueba para el lado completo con los límites de k3, se eliminan versiones más débiles y se omiten los casos imposibles por los filtros globales. Para x ≥ 11 y h ≥ 1 se conserva la restricción y = 0. El límite por c ≥ 12 en un lado dividido se aplica solo cuando v ≥ 2. El filtro z + v > 18 es el mismo que h < c + v − 18.

En 136, f8 omite los tres filtros indicados en la sección 6 del PDF. El resto sigue las expresiones de ciclo.cpp de N. Se elige un tamaño máximo en la primera posición, admitiendo empates. Las pruebas de 67 y 137 no hacen falta en O porque la ausencia de la selección buscada se conserva al tomar subconjuntos.

## Otro cálculo local

Local.py no importa código de A–N. Enumera las formas por coeficientes ternarios, usa máscaras para contar ausencias y comprueba por búsqueda de combinaciones la existencia de cinco cuaternas que bastan en el caso de siete. Los máximos impresos son por columna, sin afirmar que ocurran juntos. Para cinco son tamaño de H común y de K. Para seis son tamaño de K con asterisco y cota combinada con el número de pares excepcionales dividido entre cuatro y redondeado hacia abajo. Para siete son tamaño de K con asterisco y cota del segundo residuo. En la prueba de diez se cuentan repeticiones antes de normalizar. El número de normalizaciones de estratos genéricos no es una clasificación intrínseca de todas las familias.

## Repeticiones de antecedentes

En registros se guardan salidas de los programas de H, J, K, L y N con bash comprobar.sh y de M con bash comprobar.sh --listas. Para M se usaron las listas guardadas. Los paquetes anidados contienen las instrucciones propias. Los registros corresponden a ejecuciones de cálculo, no a una revisión independiente de la cadena matemática completa. El control de O no vuelve a ejecutar esas notas ni modifica los archivos originales.

## Prioridades para una revisión externa

1. Justificar para todo conjunto admisible la regla de x = 17 en N, pp. 6–9. Los controles de sensibilidad muestran por qué importa incluso tras sustituir el cierre uniforme.
2. Revisar la clasificación de once y doce puntos y los criterios de descarte al especializar formas en L y M, junto con el límite de 55 de J y sus dependencias.
3. Formalizar la obtención de Row y RingData desde la ausencia de nueve disociados y la reducción de los reales a enteros. Una prueba de la implicación condicional por sí sola no verifica esas entradas.
