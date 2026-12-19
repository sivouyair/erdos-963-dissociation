# AQ · Siete elementos libres entre 23 enteros

Suplemento público para revisión de la edición AE. Véase Erdos963_AQ.pdf para la definición y el argumento de cobertura. El cálculo da una prueba asistida por ordenador que requiere revisión externa. NoelSilva inició y dirigió el proyecto. ChatGPT y Codex de OpenAI generaron los argumentos, el código y el texto. NoelSilva no ha verificado personalmente los resultados. El manuscrito se ofrece bajo CC BY 4.0 y el código bajo MIT.

## Repetición

Desde AQ, en Linux con Bash, g++ compatible con C++20, Python 3.10 o posterior, diff y herramientas GNU. Las comprobaciones se hacen en un directorio temporal. No se necesitan paquetes externos de Python ni acceso a la red.

- bash reproducir.sh --rapido comprueba los ejemplos de los intervalos, los 129 testigos y la dependencia formal de todos los sextetos en los 16 modelos finales. Esta prueba no garantiza que la lista de modelos sea exhaustiva.
- bash reproducir.sh reproduce además la búsqueda simbólica de AQ y coteja su registro y sus 16 modelos con los entregados.
- bash reproducir.sh --ambos repite también la búsqueda con el orden invertido. Los registros intermedios difieren. Se exige el mismo archivo minimo.
- bash reproducir.sh --anterior vuelve a generar la clasificación de doce puntos de U con el programa de AE, ejecuta el cierre de U y reconstruye los 129 conjuntos. Puede tardar varios minutos.

Para componer el PDF por separado se usa Typst y Libertinus Serif. No se debe ejecutar Python con -O ni compilar con -DNDEBUG. La compilación de AQ activa el diagnóstico de desbordamiento de enteros con signo y detiene el cálculo si se activa.

## Lectura de los archivos

- casos_U.tsv contiene un conjunto de 23 enteros por línea. testigos.tsv comienza con el número de línea, desde uno, seguido por siete miembros de ese conjunto. testigos.py comprueba todas las cardinalidades y las pertenencias mediante enteros de precisión arbitraria.
- minimo tiene un modelo por línea. Los primeros números son el tamaño n y la dimensión d. Siguen n vectores consecutivos de d coordenadas. El modelo admite las evaluaciones por un parámetro racional por coordenada, traslación y escala, conservando n valores distintos.
- arbol.cpp forma las referencias de cuatro puntos libres y clasifica los conjuntos de seis a ocho sin cinco libres. Los vectores tienen cuatro coordenadas y se rellenan con ceros. values recorre todos los soportes y todos los subconjuntos de signos positivos. freeQ compara las sumas de la cardinalidad central.
- ampliar.cpp añade un ancla y una segunda clase de paridad. Proyecta los fallos en núcleos de dimensión menor y reinicia sobre la referencia. La rutina par usa las filas de sumas y diferencias. La llamada specialize(f.Q) trata expresamente la posibilidad de perder la libertad de la referencia usada para generar candidatos. Al extender la lista, usable comprueba los grupos que incorporan tanto al último punto admitido como al próximo candidato. Los demás ya pasaron su prueba. Para el lado de siete se sigue hasta los tamaños 12, 13 y 14.
- normal.cpp comprueba la dependencia formal de todos los sextetos de las listas resultantes y usa determinantes para normalizar. La comparación de modelos conserva todas las coordenadas. comparar.py reduce listas procedentes de AQ, cotejándolas con doce_U.txt de AE. La prueba de proyección exige igualdad de conjuntos, con cardinalidad 12.
- cierre.cpp usa el mismo motor de ampliación y prueba los repartos 12 + 11 y 13 + 10. La aritmética de la primera clasificación y la segunda es compartida. Los dos recorridos son controles de orden y no se presentan como verificaciones independientes de su código.
- Los ficheros .ref recogen los resultados previstos. En los registros de ampliación, las cuatro columnas tras perfiles corresponden a 12, 13, 14 y 23 elementos. Los completos pueden contener duplicados previos a la normalización.
- antecedente contiene el subconjunto de los programas de AE/U para repetir el antecedente. exportar.py es la rutina añadida para extraer los 129 casos.
