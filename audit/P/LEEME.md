# Problema 963 de Erdős · Nota P

Borrador de revisión del proyecto NoelSilva, 17 de diciembre de 2026. La IA realizó la investigación, redactó los argumentos y ejecutó los cálculos bajo instrucciones del responsable. El documento principal es Erdos963_NotaP.pdf. La nota trata dos pasos del caso 512. Quedan premisas pendientes de justificación. El texto no pretende establecer prioridad ni revisión externa.

## Reproducción

Extraer en una carpeta y ejecutar desde esa carpeta en Linux con Bash, Lean 4.19.0, GNU g++ con C++17, Python 3.10 o posterior y las utilidades de GNU habituales. No se necesitan Mathlib ni bibliotecas externas de Python. Con elan se selecciona la versión indicada en lean-toolchain.

    sha256sum -c SHA256SUMS
    bash comprobar.sh

El script dura unos minutos. Compila desde los fuentes en un directorio temporal, rechaza advertencias de Lean y usos de sorryAx en el informe, repite las dos búsquedas, las comprobaciones de control y los cálculos auxiliares. Exige igualdad con Lean.txt, filas.txt y Calculos.txt. Una salida distinta hace fallar la comprobación. Para editar el PDF se incluye Nota_P.typ, compilado con Typst 0.15.2. No se necesita Typst para verificar los cálculos.

## Cómo revisar la prueba

1. Leer las páginas 2 y 3 para comprobar la disyunción de grados y el argumento sobre los 13 puntos. Las premisas de 8 y 14 se toman de la cadena anterior.
2. Revisar pares.py y propio.py junto con las páginas 4 y 7. La primera tabla de Python da tamaño de R, número de representantes y máximos de q, d₀ y su suma. No tienen por qué ocurrir juntos. El número de representantes depende de la elección del vector genérico. El código verifica además los límites de H₀ y K*. Para cuatro puntos P las funciones D, L y H son respectivamente D₁, D₂ y D₃.
3. En propio.py cada línea de salida da R normalizado, número de formas de J₀ y número de valores críticos del desplazamiento, sumado sobre esas formas. Los valores se prueban con aritmética exacta. Se admiten incluso desplazamientos sin las congruencias originales para obtener una cota superior. Si una candidata se descarta para un quinteto genérico, solo puede reaparecer por una coincidencia de parejas o una nueva igualdad de grado tres en ese quinteto. De ahí que sea suficiente comprobar las raíces de las ecuaciones indicadas. No se hacen cortes por magnitud de coordenadas.
4. Revisar la cobertura por rectas y la interpolación de las páginas 5 y 6. Cuadriculas.lean comprueba los coeficientes no nulos mediante multiplicación de polinomios, la suficiencia de los cupos y la suma final de los dos residuos. La prueba escrita de cobertura queda fuera de Lean.
5. Maximo.lean formaliza el aumento del rango y la contradicción por máximo para la relación stepP. El teorema conditionalP recibe como premisas las filas y la transición entre bloques en el caso uniforme. La primera división de un conjunto y la obtención de stepP desde los enteros se razonan en el texto.
6. Recuento.lean cambia únicamente el umbral del filtro especial de 17 de la nota O. Las búsquedas no66 y only136 usan native_decide, que requiere confiar en el compilador de Lean. Enlace.lean conserva la implicación anterior conditional. La versión nueva es conditionalP, que utiliza force136 y exclude66 pero sustituye el paso cíclico. Ciclo.lean se conserva para reproducir el enlace previo.
7. sin17.cpp es un diagnóstico auxiliar basado en ciclo.cpp de N. Omite el filtro especial y normaliza por 2x ≤ a. La última línea de filas.txt cuenta cuaternas antes y después del recorrido. Hay 19 cuaternas finales y 24 filas completas. filas.py examina sus ocho rotaciones. Lean comprueba por separado la uniformidad con la regla nueva sin imponer 2x ≤ a. En Control.lean se corrigió la segunda llamada de sensibilidad de O para usar los cuatro tamaños de la rotación real. La nueva llamada f8 37 37 28 34 17 20 6 tiene h = 22. La anterior, f8 34 37 37 28 17 20 6, tenía h = 31 y no correspondía a esa rotación.

## Antecedentes

El punto de comparación es la revisión e94207e25d209d8ec7c8f25b68baa88bbc3938e9 del repositorio público https://github.com/sivouyair/erdos-963-dissociation . Las notas A–N están en notes y la O en audit. Este paquete se puede ejecutar por separado. No incluye una nueva comprobación de las demás notas. La huella de los archivos sirve para comprobar su integridad y no constituye una certificación externa.
