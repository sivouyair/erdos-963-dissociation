# Erdős 963 · Edición AE

Borrador público v0.5.0 del proyecto NoelSilva, 17 de diciembre de 2026. NoelSilva dio las instrucciones. La IA de OpenAI hizo la investigación, la programación y la redacción. La propuesta carece de revisión independiente. No se reivindica prioridad. La revisión independiente sigue abierta en [GitHub](https://github.com/sivouyair/erdos-963-dissociation/issues).

## Lectura

Erdos963_AE.pdf reúne la síntesis y cuatro partes con su paginación local. Los marcadores permiten ir a cada sección.

| Bloque | Páginas del PDF | Contenido |
| --- | --- | --- |
| AE | 1–4 | Deducción de 511, corrección en grado cuatro y alcance numérico |
| S | 5–14 | Trece puntos y reducción para 32 impares |
| T | 15–25 | Siete disociados entre 56 positivos |
| U | 26–34 | Ocho disociados entre 66 impares |
| V | 35–48 | Nueve disociados entre 136 impares y conclusión |

S2 depende de cotas locales de T, pp. 2–5, que usan a su vez los lemas anteriores de S. Leer S1 y S hasta la p. 5, luego T, pp. 2–5, y volver al final de S antes de continuar T. La parte U emplea las cotas locales anteriores, sin suponer el resultado de V. En V la estimación de J se justifica en AE, p. 3.

## Reproducir

Se necesita Linux con Bash, GNU coreutils, cmp, diff, Python 3.10 o posterior y g++ con C++17, UBSan y soporte de -ftrapv. Desde el directorio AE ejecutar una de las siguientes órdenes.

- `bash comprobar.sh --breve` verifica huellas, certificados de S y T, las dos enumeraciones finales de U, las tablas locales de V, la verificación adicional de las listas de T y el enlace final. Omite las regeneraciones largas y el ciclo completo de V.
- `bash comprobar.sh` repite los cálculos de Python y C++ de las cuatro partes. Puede tardar varios minutos. Los programas usan carpetas temporales. El recorrido de U compara las listas y los registros de ejecución y las dos líneas de resumen de pares.py.
- `bash comprobar.sh --lean` añade la compilación de las pruebas parciales de S y T, con Lean 4.19.0 ya instalado y disponible en PATH. El script de T ejecuta también las búsquedas completas. La ejecución de esta edición se hizo sin Lean. Los registros Lean.txt y Cierre.txt proceden de v0.4.0. Incluso si este modo pasa, los argumentos matemáticos no están formalizados en su totalidad.

Para reconstruir el PDF se necesitan los módulos Python typst 0.15.2 y PyMuPDF. Ejecutar `python3 compilar.py` en otra copia del paquete. Las huellas de la entrega corresponden al PDF incluido. La compilación puede variar los metadatos binarios.

## Procedencia y cambios

El punto de partida fue [v0.4.0](https://github.com/sivouyair/erdos-963-dissociation/tree/v0.4.0). Se verificaron los archivos de texto descargados con los manifiestos de la versión. Los archivos de procedencia corresponden a la versión anterior y sirven para cotejar la base histórica. Para verificar la edición presente usar SHA256SUMS. Las fuentes de S están en T/S. El software original se distribuye bajo [MIT](LICENSE) y el manuscrito y los textos originales bajo [CC BY 4.0](LICENSE-CC-BY-4.0.txt). Al reutilizar los textos, dar crédito a NoelSilva por la dirección, mantener la declaración del uso de IA, enlazar la fuente y la licencia e identificar los cambios.

- T y S conservan sus programas. verificar55.py trabaja por separado con desplazamientos de bits para las sumas y diferencias. Comprueba la falta de cinco disociados en las listas, cada extensión individual, los 404 testigos y el ejemplo de 24. Presupone la cobertura del catálogo. No certifica que los modelos genéricos y todos sus cortes representen cada conjunto posible.
- En U se modificaron ciclo.py y contraste.cpp según AC, p. 4. La alternativa a ≥ 19 requiere además c ≥ 10. Se conserva el límite de 43. La secuencia intermedia de ciclo.txt cambia. El resultado final sigue siendo cero.
- En V se actualizaron ciclo.cpp, contraste.py y tablas.py con la corrección de AD. La nueva fila de grado cuatro se usa en el cálculo de la clase precedente. Se actualizó J. limites.py calcula las tablas y crea insumos.txt para exhaustivo.cpp. Los dos recorridos completos comprenden las mismas divisiones, con y sin máscaras. No se pueden sumar sus totales.
- enlace.py comprueba consecuencias aritméticas de las cotas condicionales y ejemplos de regresión de la reducción a enteros. El argumento para conjuntos arbitrarios se encuentra en la página 2 de AE.

## Para la revisión externa

1. Comprobar que las especializaciones omitidas por las podas de T y U no descartan realizaciones válidas. Revisar en particular familias.py y once.cpp de T y las normalizaciones de U.
2. Comprobar la reducción de U, p. 9, para a de 19 y 20 cuando el lado mayor mide diez. El argumento de grado cuatro no puede invertir los residuos como en grado impar.
3. Revisar la alineación de AE, p. 3, en los extremos v = 14 y u = 15. Verificar también los filtros locales de V, pp. 8–13, y la exclusión final de ocho clases de 17.
4. Contrastar la cobertura de cada bucle con las desigualdades escritas. Una ejecución exitosa solo acredita las comprobaciones especificadas en el código.
