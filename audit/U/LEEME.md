# Nota U · Ocho disociados entre 66 impares

Proyecto NoelSilva, 17 de diciembre de 2026. Borrador para revisión con demostración asistida por computadora. NoelSilva dio las instrucciones y la IA llevó a cabo el trabajo matemático, los programas, la verificación y la exposición. Falta una revisión independiente.

## Lectura

Erdos963_NotaU.pdf desarrolla la cota F(7) ≤ 65. La página 2 identifica sus entradas de S y T. Se incluye el archivo original Erdos963_NotaT.zip, que contiene también S. Se puede extraer por separado para consultar ambas notas y repetir sus pruebas. Para U solo se necesitan los lemas indicados sobre conjuntos sin seis libres. La consecuencia G(7) ≤ 120 utiliza además la propuesta G(6) ≤ 55 de T. El caso de 512 requiere aún la cota de 135 por esta estrategia.

## Ejecutar

Se requiere Linux con Bash, GNU coreutils, cmp y diff, Python 3.10 o posterior y g++ con C++17 y soporte para UBSan. Los programas de U usan solo la biblioteca estándar de Python. Para el cálculo completo de U, desde el directorio extraído, ejecutar

    bash comprobar.sh

Las dos búsquedas de referencias pueden tomar varios minutos cada una. El programa usa una carpeta temporal, compara los archivos generados con los incluidos y se detiene si difieren. localU.py utiliza cuatro procesos para repartir trabajo. La prueba breve verifica las huellas SHA-256, las expansiones, los residuos, el grupo de trece contra once, la ausencia de sextetos libres en las listas guardadas y los dos recuentos finales. Omite la generación y los cálculos principales de las páginas 4 y 5.

    bash comprobar.sh --rapido

Para ejecutar solo el recuento de Python basta con python3 ciclo.py. Para generar otra copia del manuscrito con Typst 0.15.2 se puede utilizar typst compile Nota_U.typ copia.pdf. El paquete de T tiene sus propias instrucciones y usa Lean 4.19.0.

## Correspondencia entre texto y programas

- La página 2 emplea controles.py para los coeficientes de interpolación. El mismo programa comprueba los residuos de la página 6 y el caso de la progresión frente a once puntos de la página 7.
- La página 3 usa directo.cpp, formas.h y canon.h. Se compila con TARGET igual a 11 o 12. Los registros once.log y doce.log contienen las dimensiones y las llamadas del recorrido. En once.txt y doce.txt cada fila empieza con la dimensión. En dimensión dos se usa el código x + 65536 y con dígitos centrados.
- En la página 4, familias.py y pares.py recorren las rectas de coincidencia y los grafos de compatibilidad. El registro pares.txt incluye ejemplos de grupos. El script compara sus dos últimas líneas porque el orden de los ejemplos puede cambiar entre versiones de Python.
- En la página 5, local.py y localU.py evalúan uniones, intersecciones y coberturas sobre esas familias. La primera cifra entre corchetes en localU.txt es el máximo que se usa. La segunda cuenta el máximo bajo el filtro de cobertura por un solo valor en las filas donde falta s, como control adicional.
- Las páginas 6 a 9 describen las hipótesis del recuento. ciclo.py genera los repartos con primera clase máxima, incluyendo empates. contraste.cpp recorre todas las rotaciones y permite inicialmente todos los tamaños de las mitades. Los dos códigos comparten los lemas matemáticos. Los 937 629 y 16 295 340 repartos tienen solapamientos y no deben sumarse.

## Corrección y límites

Las notas L y M incluían una poda que saltaba ciertos sextetos con cuatro puntos de la referencia. Se podían retener filas que ya tenían seis libres. U elimina esa omisión y vuelve a generar los archivos. En once puntos se pasa de 1 389 filas a 1 300, en doce de 144 a 138. El filtrado directo de los archivos anteriores da exactamente las dos listas corregidas. Se mantienen los límites locales utilizados. Los registros antiguos siguen sin modificaciones.

La auditoría debe revisar especialmente la conservación de las especializaciones al cambiar de base, el paso al grafo de parejas en la página 4, las posibilidades de fallo de las representaciones en las páginas 6 y 7 y la correspondencia con las ocho rotaciones finales. Las pruebas de los programas no formalizan por sí solas esos argumentos. No se afirma haber resuelto el problema general ni haber demostrado la optimalidad de 65.

Antecedentes y código de L y M en la colección de notas A–N de la versión v0.3.0 del proyecto. U adapta su generador y los módulos de formas y parejas. El control local por máscaras y los dos recuentos de esta nota se prepararon para U.

https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0
