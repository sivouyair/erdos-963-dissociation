# Erdős 963 · Nota J

El PDF propone G(5) = 24 y, bajo las cotas de las notas previas, nueve disociados desde 550 reales. Las páginas 6 a 8 tratan el divisor 2 en el supuesto fallo para 512. La demostración y los programas no han pasado por revisión independiente.

## Reproducir

En Linux se requieren Bash, GNU g++ con C++17, Python 3.10 o posterior, cmp, diff y mktemp. No se necesitan módulos externos de Python para la verificación. Ejecutar desde la carpeta extraída.

```sh
bash comprobar.sh
```

Los dos recorridos de clasificación pueden tardar varios minutos. El script usa una carpeta temporal y comprueba los resultados contra las salidas adjuntas. Para probar solamente la lista ya generada se puede ejecutar lo siguiente.

```sh
python3 verificar.py cierre listas.txt
g++ -std=c++17 -O3 -Wall -ftrapv control.cpp -o control
./control < listas.txt
python3 cotas.py
```

## Qué se prueba

- orbitas.py y once.cpp adaptan la clasificación de [H]. La búsqueda usa ecuaciones en cuatro parámetros, aritmética entera y el control de desbordamiento de GNU. En cada ejecución las listas directas van a la salida normal. Las ramas simbólicas completas y los recuentos van a la salida de diagnóstico. Las familias contienen primero las ecuaciones como filas de cuatro números y después las once formas de cuatro coordenadas.
- verificar.py restringe las familias a sus coordenadas libres. Los cambios de base de canon y canon3 son invertibles sobre los racionales. Se eliminan duplicados sin requerir que todas las familias equivalentes tengan la misma representación. La función form comprueba los casos genéricos y genera las ecuaciones excepcionales. El resultado unido a las listas directas es listas.txt, con once enteros por fila. Los dos órdenes de recorrido generan exactamente el mismo archivo. Los recuentos intermedios están en primero.txt y segundo.txt.
- La opción cierre de verificar.py calcula las parejas mixtas y prueba las familias de traslaciones. Las 260 opciones se cuentan con su familia de origen. En cierre.txt, los 8 847 máximos son candidatos con al menos trece vecinos, contados por lista. Un grupo de catorce es compatible cuando todas sus parejas pasan la prueba de las cuaternas. Se llama clique a un conjunto de vértices mutuamente adyacentes.
- control.cpp parte de listas.txt y vuelve a comprobar la parte numérica sin usar las parejas mixtas precalculadas. Para cada cuaterna mantiene los valores ternarios en un vector de bits. Usa un intervalo ampliado y registra también los totales con el mismo corte de Python. La comprobación de los seis puntos para las traslaciones usa sumas de subconjuntos por cardinalidad. El ejemplo de 24 se comprueba directamente.
- cotas.py comprueba las desigualdades auxiliares de las últimas dos páginas. Los lemas sobre congruencias, proyecciones e interpolación siguen siendo argumentos matemáticos. No hay una verificación formal integral.
- nota.py genera el PDF con ReportLab y las fuentes DejaVu de Linux. No participa en la prueba.

## Dependencias

El ZIP anterior se conserva completo. Extraer los ZIP contenidos en carpetas distintas. Cada nota mantiene sus propias instrucciones.

| Nota | Archivo | Uso |
|---|---|---|
| I | Erdos_963_modulo_24.pdf | Exclusión del divisor 6, caso 4, intersecciones y grado 5 |
| H | Erdos_963_nueve_552.pdf | Reparto de 25, clasificación anterior, F(7), F(8), máximo común divisor |
| G | Erdos_963_nueve_560.pdf | Intersecciones de grado −3 |
| F | Erdos_963_induccion_128.pdf | Modelo por enteros y cotas pequeñas |
| E | Erdos_963_256.pdf | F(5), F(6), tabla de grado −3 de la página 10 |

La nota H contiene la guía de los resultados previos A a E. Este paquete no vuelve a ejecutar las verificaciones de los ZIP anteriores.

[Enunciado del problema](https://erdosproblems.ai/problems/963) · [Extracción afín de seis puntos](https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen)
