# Nota V · Nueve disociados entre 512 números reales

Borrador de investigación de NoelSilva, 17 de diciembre de 2026. La persona responsable dio instrucciones. La IA realizó los argumentos, la programación y la redacción. Se propone una demostración asistida por computadora para un caso finito de Erdős 963, pendiente de revisión independiente. No se afirma optimalidad, prioridad ni una solución para todo n.

## Leer la prueba

Erdos963_NotaV.pdf explica la deducción para 512 reales en la página 1. Las páginas 2 a 13 desarrollan la cota de 135 impares y la 14 da una prueba de sensibilidad y la procedencia. Las notas anteriores están dentro del ZIP Erdos963_NotaU.zip. Al extraerlo aparecen la nota U y el ZIP de T, que contiene también S. Se incluyen las versiones de los anexos preparadas para revisión pública.

## Reproducir V

En Linux con Bash, Python 3.10 o superior, g++ con C++17 y UBSan, GNU coreutils, cmp y diff, ejecutar desde la carpeta extraída

    bash comprobar.sh

El script verifica las huellas, compara con U las listas de once y doce y los dos módulos auxiliares, compila el recuento de C++ y repite los cinco programas de Python. Las salidas esperadas se incluyen en archivos TXT. El modo breve omite la repetición del filtro de familias y el segundo recuento.

    bash comprobar.sh --rapido

Para generar una copia del PDF se puede usar Typst 0.15.2 con la orden siguiente.

    typst compile Nota_V.typ copia.pdf

## Alcance de las pruebas

Los dos recorridos consideran las mismas restricciones de tamaños. El número de divisiones previas es la suma de los productos de las cantidades de opciones por clase. Se calcula antes de descartar mitades incompatibles. Los números de ambos programas se solapan. Un reparto admisible de tamaños no garantiza que existan puntos con esas propiedades. La exclusión del reparto de ocho veces 17 es el argumento matemático de la página 13.

Las premisas de U, T y S se comprueban por separado con los scripts de los anexos y revisión de los pasos escritos. Algunas partes de los anexos requieren Lean 4.19.0. El cálculo de V no requiere Lean. El nuevo argumento completo no está formalizado. Una auditoría debería intentar refutar los lemas de las páginas 4–5, 8 y 10–13 y revisar también las reducciones de T y U. Los antecedentes públicos están en https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0 .
