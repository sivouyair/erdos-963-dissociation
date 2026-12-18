# Solicitud de revisión matemática · Edición AE v0.5.0

Se solicita revisar una propuesta de demostración para el caso de 512 reales distintos del problema 963 de Erdős. El objetivo es encontrar una hipótesis ausente, una configuración no cubierta o una discrepancia verificable entre el argumento escrito y su implementación. El trabajo matemático y el código fueron producidos por IA bajo instrucciones de NoelSilva. Se agradecen observaciones parciales en español o inglés.

## Tres revisiones que pueden hacerse por separado

### 1. La cota de 55

Comprobar las reducciones de S y T. Para la búsqueda de ocho elementos en T, ¿se registra todo subespacio en el que podría aumentar la intersección? En la rama de once positivos sin cinco disociados, ¿puede perderse alguna solución al cambiar de base o identificar dos familias? Verificar por separado qué demuestra la lista de 404 testigos y qué se presupone de la búsqueda anterior.

### 2. La cota de 65

Leer U, pp. 6–9, con los resultados locales de sus pp. 2–5 como hipótesis explícitas. Comprobar la condición corregida a ≥ 19 junto con c ≥ 10. En particular, al invertir dos lados, el grado cuatro tiene el mismo residuo propio. El cálculo debe funcionar sin suponer que cada diferencia queda en un residuo propio en alguna orientación.

Una prueba de sensibilidad consiste en retirar solo la condición conjunta en U/contraste.cpp. Con los demás filtros intactos deberían quedar 16 divisiones antes de la exclusión adicional. Hacer este cambio en una copia separada para conservar las huellas de la entrega. Esas divisiones representan conteos de residuos, no ejemplos de enteros.

### 3. La cota de 135

Leer AE, p. 3, y V, pp. 6–13. Comprobar el argumento con los dos ejes de la rejilla, incluyendo el caso en que una de las clases de residuos está vacía. Verificar el paso de la nueva tabla a la cota de la clase precedente y al límite de J. El caso uniforme exige un argumento adicional tras la última enumeración. Verificarlo sin asumir que la supervivencia numérica implica la existencia de una configuración realizable.

## Respuesta que permitiría reproducir una objeción

Indicar la parte y página interna del PDF, el enunciado exacto cuestionado, las hipótesis que se usaron y, si se dispone de él, un ejemplo o una derivación alternativa. En observaciones de código, incluir el archivo, los datos de entrada y la salida obtenida. Señalar las partes que quedaron fuera del alcance de la revisión.
