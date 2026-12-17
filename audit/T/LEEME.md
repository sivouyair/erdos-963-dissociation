# Nota T · Siete elementos disociados entre 56 positivos

Borrador de investigación del 17 de diciembre de 2026, pendiente de revisión independiente. NoelSilva dio las instrucciones del proyecto. La IA realizó el trabajo matemático, la programación, las comprobaciones y la redacción.

## Lectura

Leer primero Erdos963_NotaT.pdf. Las páginas 2–5 tratan las intersecciones, las páginas 6–7 los impares y las páginas 8–11 la reducción de 25 enteros positivos. La nota S, incluida sin cambios en S/Erdos963_NotaS.pdf, contiene la reducción S2 utilizada en la página 6. La lista de premisas pendientes en el anexo refleja el estado de S cuando se redactó. T propone cubrirlas y justificar G(5) = 24.

La conclusión propuesta es G(6) ≤ 55. No prueba que el valor 55 sea óptimo. Tampoco establece el caso de 512 reales ni el problema general de Erdős. No se afirma novedad bibliográfica.

## Reproducción

En Linux, usar Bash, Python 3.10 o posterior con la biblioteca estándar, Lean 4.19.0 con Std, g++ con C++17 y soporte para -fsanitize=undefined y utilidades GNU habituales, incluidas sha256sum, mktemp, cmp y diff. No se requiere Mathlib. Con elan, lean-toolchain selecciona la versión de Lean. Ejecutar desde la carpeta extraída.

    bash comprobar.sh

La ejecución puede tardar varios minutos. El programa termina ante discrepancias. Para comprobar las huellas, los lemas de Cierre.lean, los controles directos, el contraste en Python de S y los 404 testigos guardados, se puede usar el modo breve.

    bash comprobar.sh --rapido

Este modo omite las búsquedas exhaustivas principales y la compilación de los cinco archivos Lean de S. Para repetir solo los controles elementales de T sin instalar Lean se puede ejecutar lo siguiente.

    python3 -E control.py

Para generar otra copia del PDF con Typst 0.15.2 sin cambiar la original se puede usar

    typst compile Nota_T.typ copia.pdf

## Qué se revisa

- control.py genera por coeficientes ternarios las listas de la página 5, prueba las extensiones del intervalo de nueve puntos, toma ejemplos de cubos y examina las 134 596 selecciones de seis del ejemplo de 24 puntos. Es una comprobación directa de ejemplos concretos.
- impares/clasificar.py recorre los núcleos de las familias de seis a diez, primero en el orden habitual y después con --inverso. Se comparan las salidas con salida.txt e inverso.txt y se exige que las dos ejecuciones reproduzcan casos.txt. Los recorridos comparten implementación.
- impares/quince.py utiliza la lista recién generada y recorre además los cubos con la posición del origen como parámetro. La salida esperada se encuentra en quince.txt.
- S/comprobar.sh compila la formalización parcial de S y ejecuta su contraste de Python. S/LEEME.md explica cada verificación.
- positivos/comprobar.sh ejecuta la reducción de ocho impares, genera las familias de once, comprueba las especializaciones con vectores explícitos y compara las 18 276 listas con listas.txt. Repite las extensiones, las pruebas de compatibilidad y la búsqueda de testigos. certificados.py verifica cada sexteto de testigos.txt calculando sus 64 sumas por máscaras.
- Cierre.lean demuestra la conclusión algebraica del lema del cubo bajo las hipótesis escritas y la suma de los límites 24 y 31. Cierre.txt registra los axiomas. SHA256SUMS sirve para detectar cambios en los archivos del paquete.

## Qué exige revisión matemática

Falta verificar independientemente la cobertura de las reducciones, en particular la regla de especializaciones de las páginas 3–4, el tratamiento de la traslación en la página 7 y la reducción a familias de once y a intervalos finitos de las páginas 9–11. La ejecución correcta de los programas por sí sola no demuestra esa cobertura. Ni el enunciado general de T ni la equivalencia de los programas con el argumento escrito están formalizados íntegramente en Lean.

Los antecedentes A, J, Q y S se identifican en la página 11 y en la versión pública anterior del proyecto.

https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0
