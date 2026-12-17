# Nota Q · Catorce impares y la cota de 55

Proyecto NoelSilva, 17 de diciembre de 2026. La IA realizó la investigación, el texto y los cálculos bajo instrucciones del responsable del proyecto. Borrador sin revisión externa.

El documento principal es Erdos963_NotaQ.pdf. Su resultado local sobre las extensiones del bloque B se puede comprobar sin las notas anteriores. El paso global a 55 depende de las hipótesis especificadas en la última página. Este paquete no acredita prioridad ni contiene una resolución general del problema 963.

## Repetir los cálculos

Extraer en una carpeta. Usar Linux, Bash, GNU g++ con C++17, Python 3.10 o posterior, Lean 4.19.0 y las herramientas usuales de GNU, incluidas sha256sum, mktemp, grep, diff y tee. No se necesita Mathlib. El archivo lean-toolchain es para instalaciones con elan.

Para verificar las huellas y ejecutar la nueva revisión, usar

    sha256sum -c SHA256SUMS
    bash comprobar.sh

Para incluir también la regeneración de las listas de J por sus dos órdenes, sus pruebas originales y el recorrido de E, usar en su lugar

    bash comprobar.sh --completo

La segunda modalidad tarda varios minutos y usa unzip. La compilación de los cálculos se hace en carpetas temporales. Para regenerar el PDF, Typst 0.15.2 admite la orden typst compile Nota_Q.typ Erdos963_NotaQ.pdf. Los metadatos del PDF pueden variar.

## Alcance de los archivos

- Saturacion.lean define las sumas de todos los subconjuntos, la condición Safe y las listas B y C. Los lemas upper y bound22 prueban las restricciones sobre listas arbitrarias de naturales positivos que contienen B. El teorema exactFamily demuestra la equivalencia. La inclusión inversa usa una búsqueda con native_decide. Se verifica de igual manera el ejemplo de 24 positivos. Lean.txt documenta los axiomas y el uso del compilador mediante Lean.ofReduceBool.
- cierre.cpp parte de original/J/listas.txt. Verifica las extensiones mediante intersecciones de diferencias, comprueba las parejas de impares por listas de ausencias y recorre los desplazamientos con formas lineales. Las cotas del arreglo interno se comprueban mediante aserciones. Se compara el resultado con cierre.txt, extensiones.txt y testigos.txt.
- Cada fila de testigos.txt tiene cuatro campos separados por una barra. El primero contiene la lista primitiva A. El segundo contiene el factor k aplicado a A y el numerador del desplazamiento, que se registra con cero en el recorrido del intervalo. El tercero contiene los impares positivos ya evaluados. El cuarto contiene seis valores de la unión de los impares y kA. certificados.py comprueba sus 64 sumas por máscaras binarias y contrasta las listas de doce con la nota H. Los 404 testigos corresponden a entradas de búsqueda y pueden repetirse. La diferencia de 14 entradas frente al intervalo ampliado de J se debe a que usamos como cota la suma de los cuatro mayores, aunque no sean disociados.
- pares.py y propio.py adaptan los fuentes de P. Se conservan en cinco puntos las comparaciones de parejas con repetición para reconocer progresiones. Se parametriza el límite en la prueba de desplazamientos. diez.py usa la forma normalizada progresiva para el reparto 5+5. Datos.txt conserva las salidas de estos tres programas y de certificados.py. La demostración de la cobertura de las ramas sigue siendo un argumento escrito.
- TreintaDos.lean contiene la criba de cuatro clases para 32 impares. uniform32 se obtiene a partir de desigualdades explícitas. capProof comprueba el paso de las cotas de las dos mitades a la desigualdad para clases de tamaño al menos 21. El teorema total55 es solo la suma de los dos límites suministrados.
- original contiene los fuentes y datos relevantes de J, la lista de H, el paquete de E con sus antecedentes y el PDF de P. El archivo histórico anidado en J que no utiliza su script se omitió. Las salidas de J y E se volvieron a generar por separado. El resultado de E coincide con su corrida.txt. Los dos órdenes originales de J coinciden con listas.txt. No se ha repetido cada programa de cada antecesor.

Punto de comparación del proyecto en GitHub

https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9
