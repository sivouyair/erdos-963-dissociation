#set document(title: "Catorce impares y la cota de 55",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA Q
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.6pt,lang:"es",fill:ink)
#set par(leading:0.70em,justify:true,spacing:0.92em)
#show heading.where(level:1): set text(size:19pt,fill:ink)
#show heading.where(level:2): set text(size:13.4pt,fill:accent)
#show raw: set text(size:10.5pt)
#show link: set text(fill:accent)
#let key(body)=block(width:100%,stroke:(left:2pt+accent),fill:rgb("#ecf6f4"),inset:10pt,body)
#let tab(cols,..entries) = {
 set text(size:11.3pt)
 set par(justify:false,leading:0.45em)
 table(columns:cols,stroke:none,inset:4pt,fill:(_,j)=>if j==0 {rgb("#d4e9e7")} else if calc.odd(j){rgb("#f1f5f8")},..entries)
}
#text(size:23pt,weight:"bold")[Catorce impares y la cota de 55]
#v(6pt)
#text(size:13.3pt,fill:accent)[Una familia con máximo exacto y dos revisiones del caso de 512 reales]
#v(6pt)
Una selección es _disociada_ si las sumas de sus subconjuntos son todas distintas, incluida la suma vacía. Equivalentemente, ninguna combinación no trivial con coeficientes $-1,0,1$ da cero. Sea $d(S)$ el mayor tamaño de una selección disociada en $S$.
== 1. Un resultado local exacto
Consideremos los conjuntos de enteros positivos
$ B=\{1,3,5,7,9,11,13,15,17,19,21,23,27,29\}, $
$ C=B union \{2,4,6,8,10,12,14,16\}. $
#key[*Teorema.* Para todo conjunto finito $S$ de enteros positivos que contiene a $B$,
$ d(S)<=5 quad <==> quad S subset.eq C. $
En particular, $C$ es el único conjunto máximo por inclusión en esta familia, tiene 22 elementos y satisface $d(C)=5$. El enunciado ha sido verificado en Lean 4 con listas de naturales. La página 2 precisa el alcance de esa verificación.]

El interés de $B$ proviene de la búsqueda de un conjunto de 25 positivos sin seis disociados. En el reparto de 11 pares y 14 impares, las 51 entradas que pasan las comprobaciones previas tienen precisamente esos impares. El teorema permite descartarlas en bloque. Esta conclusión sobre las 51 entradas depende de la búsqueda. El teorema local se demuestra por separado.

== 2. Dónde interviene el 55
Escribimos $G(k)$ para el máximo número de enteros positivos distintos con $d<=k$ y $F(k)$ para el máximo restringido a los impares positivos. Tras dividir por la mayor potencia de dos común hay un impar, que se puede agregar a cualquier selección disociada de pares. Por tanto $G(6)<=G(5)+F(6)$.
#tab((22%,27%,51%),[*Propuesta*],[*Procedencia*],[*Qué se revisó*],[$G(5)=24$],[Notas A, E, H, J],[Clasificación de once y extensiones a doce y trece. Ejemplo inferior en Lean.],[$F(6)<=31$],[Notas A, C, E, N, P],[Recuento de 32 impares con una sola distribución pendiente de la geometría.],[$G(6)<=55$],[$24+31$],[Conclusión condicionada a las premisas restantes.])
#text(size:10.4pt,fill:gray)[Proyecto NoelSilva. La persona responsable dio instrucciones. La IA realizó la investigación, las comprobaciones y la redacción. Borrador pendiente de revisión independiente.]
#pagebreak()
= 3. Certificado para los catorce impares
Si $T$ consta de cinco elementos disociados, sea $Sigma(T)$ su conjunto de 32 sumas. Para añadir $x>0$ basta que $Sigma(T)$ y $x+Sigma(T)$ sean disjuntos, pues cada conjunto conserva sus 32 valores. La tabla proporciona un $T subset.eq B$ para cada entero positivo $x in.not C$.
#tab((38%,62%),[*Valor que se añade*],[*Cinco puntos que se eligen en $B$*],
[$18,31,34,41$],[$3,13,17,23,29$],
[$25,28,40$],[$3,15,21,27,29$],
[$20,36,39$],[$5,11,19,27,29$],
[$30,35$],[$3,5,13,23,29$],
[$32$],[$1,7,15,27,29$],
[$33$],[$1,17,19,21,27$],
[$26$],[$5,9,13,23,29$],
[$24$],[$7,15,19,23,29$],
[$22$],[$9,11,15,21,29$],
[$37,38$ y todo $x>=42$],[$1,5,7,9,19$])
En la última fila el total es 41, así que para $x>=42$ la segunda lista empieza después de que termina la primera. En los demás casos la comprobación es finita. Esto prueba la implicación hacia la derecha. Para la recíproca se recorren las $binom(22,6)=74 613$ selecciones de seis en $C$. Todas tienen alguna suma repetida. Finalmente $1,2,4,8,16$ son disociados en $C$. $square$
== Qué comprueba Lean
En #raw("Saturacion.lean"), #raw("sums") conserva las repeticiones. #raw("Safe") cuantifica sobre todas las listas de seis elementos distintos tomados del conjunto. Los lemas #raw("ordered"), #raw("permSums") y #raw("picked") justifican que basta enumerar las selecciones en el orden de la lista. Los teoremas #raw("upper") y #raw("bound22") no requieren el compilador nativo para validar los cálculos. Para #raw("safeC") y, por tanto, para la equivalencia #raw("exactFamily"), se usa #raw("native_decide").
== Consecuencia para números reales
El mismo resultado vale para positivos reales que contienen $lambda B$ con $lambda>0$, cambiando $C$ por $lambda C$. Tras dividir por $lambda$, cualquier real no entero se puede añadir al quinteto de la última fila porque una diferencia de sumas enteras es entera. En los reales con signos, con magnitudes que contienen $lambda B$, el máximo bajo $d<=5$ es 45, alcanzado por $\{0\} union lambda C union (-lambda C)$. Cambiar signos conserva la disociación y nunca se pueden elegir los dos opuestos ni el cero. Esta extensión se justifica aquí por escrito.
#pagebreak()
= 4. Una sola lista de partida para tres repartos
Si hubiera 25 positivos sin seis disociados, normalizamos su máximo común divisor a uno. Admitimos $F(5)<=14$ de E. Tiene que haber al menos once pares. Escribámoslos $2g A$ con $A$ primitivo. Por paridad $d(A)<=4$. Usamos la clasificación de J para once puntos y explicamos por qué sirve también si hay más de once pares.

Para cualquier subconjunto $D$ de once puntos de $A$, hay cuatro disociados por $G(3)<=6$ de A. Para los cuatro disociados $T subset.eq D$, definamos
$ R(T)=\{|s-s'|: s,s' in Sigma(T), s!=s'\}, quad K(D)=inter.big_T R(T). $
Todo $x in A$ pertenece a $K(D)$. Si no está en $T$, agregarlo a $T$ tiene que producir una dependencia. Si está en $T$, ya figura como diferencia. Así el máximo común divisor de $D$ divide a todo $A$, luego vale uno.

*Equivalencia de extensión.* Si $d(D)=4$ y $x>0$ está fuera de $D$, entonces $d(D union \{x\})=4$ si y solo si $x in K(D)$. En efecto, una selección nueva de cinco disociados exigiría a $x$ y una cuaterna disociada de $D$ a la que se pueda agregar $x$.
== Qué se importa de J
El recorrido en cuatro parámetros de J, pp. 3–4, produce listas aisladas y familias. En las familias, fuera de los subespacios excepcionales, J comprueba $K(D)=D$. Esto basta para impedir cualquier extensión. En los subespacios excepcionales se sigue reduciendo la dimensión. Para once pares y catorce impares J emplea además el examen de parejas mixtas. La unión final de 18 276 listas primitivas cubre los casos que se deben probar, suponiendo exhaustiva esa clasificación. No se afirma que enumere todos los conjuntos de once con $d=4$.
#tab((18%,19%,38%,25%),[*Tamaño*],[*Listas*],[*Frecuencia según $|K|$*],[*Extensiones distintas*],[11],[18 276],[11 → 18 042 · 12 → 132 #linebreak() 13 → 90 · 14 → 12],[29],[12],[29],[12 → 16 · 13 → 13],[1],[13],[1],[13 → 1],[0])
Las 348 adiciones posibles desde once dan exactamente las 29 listas de H, comprobadas una por una. Desde doce hay 13 adiciones que producen el mismo conjunto $\{1,dots,10,12,13,15\}$. No admite una decimocuarta magnitud. Así se recupera esta parte de H desde J, sin una segunda clasificación de doce puntos.
#pagebreak()
= 5. Cómo se comprobaron las parejas
Fijemos una lista $A$ con $n$ elementos y $d(A)=4$. Para dos impares $x>y$ y cada cuaterna disociada $T$ de $A$ se exige
$ (x-y)/(2g) in R(T) quad "o bien" quad (x+y)/(2g) in R(T). $
Una relación entre $2g T$ y los dos impares debe usarlos a ambos por paridad. La nueva implementación forma $R(T)$ por diferencias entre sumas y registra qué cuaternas omiten cada valor. Para $g=1$ las dos listas de omisiones de una pareja deben ser disjuntas.
== Dos recorridos finitos
*Intervalo.* Sea $L$ la suma de los cuatro mayores elementos de $A$. Con $g=1$ y máximo impar $x>=4L$, las semisumas con $x$ superan $L$, de modo que los demás impares son al menos $x-2L$. Así todas las semisumas superan $L$ y bastan diferencias. Para $x>=2L$ los vecinos de $x$ ya requieren semidiferencias en $K(A)$, por lo que si $|K(A)|<24-n$ basta el intervalo $x<2L$. En los demás casos se recorre $x<4L$.

*Traslaciones.* Si $g>1$, los impares coinciden salvo signo módulo $2g$. Tras orientarlos, su residuo común es coprimo con $2g$ por normalización. Las sumas son entonces imposibles. En este caso y en el anterior de solo diferencias, al restar el mínimo y dividir por $2g$ se obtiene un conjunto $Z$ con mínimo cero y distancias positivas en $K(A)$.

En la escala dividida por $2g$, los puntos son $A$ y $r+Z$, con denominador reducido de $r$ igual a $2g$. Para cada $Z$, el programa encuentra seis formas cuyas 64 sumas son distintas como pares de coeficiente y constante. Si esos seis son dependientes al evaluar, alguna de las diferencias de sumas se anula. Se prueban las raíces racionales de denominador par, quitando las repeticiones de magnitudes.
#tab((14%,21%,19%,22%,24%),[*Pares*],[*Grupos en intervalo*],[*Formas de $Z$*],[*Raíces admitidas*],[*Sin seis entre impares*],[11],[13 450],[20],[260],[51],[12],[2 635],[1],[16],[330],[13],[38],[0],[0],[23])
La última columna suma entradas de ambas rutas, que pueden solaparse. Las 404 tienen testigos de seis disociados al incluir pares, comprobados de nuevo por máscaras. En 403 basta un par. El programa usa un intervalo más amplio que J, de ahí el cambio de 13 436 a 13 450. El ejemplo $\{1,dots,21,24,25,27\}$ de H sí tiene $d=5$, también verificado en Lean.
#pagebreak()
= 6. Una prueba más corta para diez puntos
Una selección es _libre_ si ninguna relación ternaria no trivial de suma de coeficientes cero se anula. Sea $D_j(T)$ el conjunto de combinaciones ternarias de grado $j$, es decir, de suma de coeficientes $j$. Para $X$ sin seis libres, llamamos $I(X)$ a la intersección de $D_3(T)$ sobre los cinco libres de $X$.
#tab((27%,12%,12%,12%,12%,12%,13%),[$|X|$],[8],[9],[10],[11],[12],[13],[Cota de $|I(X)|$],[9],[5],[4],[3],[2],[0])
La primera cota viene de E, p. 6. Para las demás retomamos el cálculo de P. Dividimos $X$ en $R,J$ de tamaños $i>=j$ según los dos residuos módulo $2m$, donde $m$ es la mayor potencia de dos común a sus diferencias. Un punto del otro lado se añade a una selección libre por reducción módulo $2m$. Por ello ambos lados carecen de cinco libres y tienen a lo sumo siete puntos por el umbral de ocho de A. Para $|X|>=9$ se tiene $i>=5$.

Para cada cuaterna libre $P$ de $R$ escribimos $S(P)$ para su total y ponemos $H_P=D_3(P)$, $L_P=D_2(P)$. Sea $H_0=inter.big_P H_P$. Un valor $s$ pertenece a $K^*$ si las $P$ con $s in.not L_P$ tienen a lo sumo un total distinto. Siempre hay dos totales y por tanto $K^* subset.eq union.big_P L_P$. El cálculo de la página 6 da
#tab((30%,18%,18%,34%),[$i$],[$|H_0|$],[$|K^*|$],[Observación],[5],[$<=3$],[$<=9$],[Tres en $H_0$ exige progresión],[6],[0],[$<=6$],[],[7],[0],[$<=3$],[])
Para $t in J$, el quinteto $P union \{t\}$ es libre. Sus valores de grado tres son los de $H_P$, los de $t+L_P$ y $S(P)-t$. El primer grupo y los otros tienen residuos distintos módulo $2m$. Un valor común $n$ cae en $H_0$ o satisface $n-J subset.eq K^*$. Esta última condición resulta de que $n-t in.not L_P$ obliga a $n+t=S(P)$. Por $|N-J|>=|N|+j-1$, en el segundo residuo caben a lo sumo $max(0,|K^*|-j+1)$ valores. Con $i>=6$ se obtienen las cotas de la tabla.

Quedan $5+4$ y $5+5$. En $5+5$ se aplica la cota de $H_0$ a ambos lados, cada uno en un residuo diferente. Si hubiera cinco valores comunes, un lado sería progresión. Lo normalizamos a $R=\{0,1,2,3,4\}$. Entonces $H_0=\{5,6,7\}$ y $K^*=\{-1,1,2,3,4,5,6,7,9\}$. Algún $n$ satisface $n-J subset.eq K^*$, lo que reduce el segundo lado a 96 formas salvo traslación.
#pagebreak()
= 7. Comprobación de las formas y traslaciones
== Comparaciones en tres parámetros
#raw("pares.py") usa cuatro libres de $R$. Existen entre cinco puntos porque, fijados los tres menores, a lo sumo un cuarto mayor puede igualar dos sumas de parejas. Cada punto adicional forma una igualdad de parejas con la base. Tras reordenar y trasladar se comienza con $0,a,b,c,a+b$. Los otros puntos se eligen entre $x+y-z$ con tres elementos distintos de los cuatro primeros.

Se preservan igualdades entre puntos, sumas de parejas y expresiones de cada grado sobre cuaternas. Comparar totales de dos cuaternas en a lo sumo siete puntos solo requiere comparar, tras cancelar, hasta tres términos por lado. Las ternas están incluidas porque se calculan los valores de grado tres de todas las cuaternas, aun las dependientes. Esto precisa la explicación de P. En cinco puntos se añaden las sumas con repetición para reconocer las progresiones. Cada comparación no idéntica da un plano por el origen. Se comprueban un representante exterior, uno por plano fuera de los demás y todos los cruces de dos planos independientes. Los detalles de las cotas para estos representantes están en P, p. 7.

== Cuatro o cinco puntos del segundo lado
Con $5+4$, seis valores comunes exigirían $|H_0|+|K^*|>=9$. En igualdad, $K^*$ es progresión por el caso de igualdad en $|N-J|>=|N|+j-1$, con al menos dos puntos de cada lado. En efecto, todo camino monótono en la tabla ordenada de sumas debe recorrer todos los valores. Intercambiar dos pasos consecutivos fuerza la igualdad de los respectivos incrementos. Añadiendo las comparaciones de progresiones de tres términos en $K^*$ quedan seis formas de $R$ por comprobar, como en P.

En ambos repartos escribimos $J=J_0+delta$, donde $J_0$ consiste en $j$ puntos de $-K^*$ trasladados a mínimo cero. Las candidaturas iniciales son $H_0$ y los $s+delta$ con $s-J_0 subset.eq K^*$. En cada quinteto, las sumas de parejas y las expresiones de grado tres son afines en $delta$. Una candidatura eliminada por un quinteto genéricamente libre solo puede reaparecer si se igualan dos sumas de parejas o si coincide con alguna expresión de grado tres de ese quinteto. Se guardan las raíces de esas ecuaciones. Se detiene el descarte genérico al alcanzar el límite indicado y se reevalúa cada raíz por aritmética racional.
#tab((23%,23%,26%,28%),[*Reparto*],[*Formas de $J_0$*],[*Raíces por familias*],[*Cota verificada*],[$5+4$],[303],[236],[$|I|<=5$],[$5+5$ con progresión],[96],[378],[$|I|<=4$])
Las raíces se cuentan por familia. Las pruebas se ejecutan en #raw("propio.py") y #raw("diez.py"). La segunda evita enumerar las 938 886 listas ensayadas en el control de O. Las unidades de recuento difieren.
#pagebreak()
= 8. De 32 impares a cuatro grupos iguales
Supongamos que no se pueden elegir siete disociados. Orientamos los impares a 1 módulo cuatro y agrupamos por los residuos $r,-3r,9r,5r$ módulo 16. Sean $a,b,c,d$ los cuatro tamaños. Se rota para comenzar por un máximo. Una clase no contiene siete libres por su residuo. La cota $a<=26$ se deduce del umbral de catorce para seis libres por división binaria.
== Dos reglas que usan la página 5
Si $c>=6$ y $8<=a<=13$, la primera clase $A$ carece de seis libres, pues un punto opuesto podría agregarse a ellos por reducción módulo 16. Para cinco libres $T$ de $A$ y $p$ de la segunda clase, la dependencia con un punto $q$ de la tercera exige $-p in D_3(T)$ o $p-q$ suma de cuatro elementos de $T$. En efecto, por grado módulo 16 ni $q$ solo ni $p+q$ se pueden representar sobre $T$. Como solo hay cinco sumas de cuatro, debe darse la directa. Así $b<=|I(A)|$.

Si $a>=21$, la primera división de $A$ tiene tamaños $u,v<=13$ con $u,v>=8$. Para cada cinco libre de un lado agregamos un punto del otro. La dependencia de esos seis con $p$ exige grado tres para $-p$. El residuo de $-p$ determina en cuál de los dos lados el punto agregado queda omitido. Por tanto $b<=|I(U)|+|I(V)|$. La tabla de la página 5 da $a+b<32$ en todos los repartos. No se requiere una regla especial para $a=20$.

== Las demás condiciones de la criba
En cada rotación se mantienen las siguientes restricciones de A, C y E como premisas.
#tab((54%,46%),[*Hipótesis*],[*Consecuencia*],
[$a>=14$],[$c=0$ y $d<=6$],
[$a=15$],[$d<=4$],
[$a>=16$ y $d>0$],[$a+d<=19$],
[$a>=12$ y $c>=2$],[$b<=3$],
[$a>=12$ y $c>0$],[$b<=10$],
[$a>=13$ o $a=12$],[$b<=11$ o $b<=12$, respectivamente],
[$a=11$ y $c>=5$],[$b<=8$],
[$a=11$ y $2<=c<=4$],[$b+c<=13$],
[$a=10$ y $3<=c<=5$],[$b+c<=14$])
#raw("uniform32") de #raw("TreintaDos.lean") verifica que solo queda $(8,8,8,8)$. En particular $(10,5,8,9)$ y $(12,3,8,9)$ contradicen ahora $b<=4$ y $b<=2$ respectivamente.
#pagebreak()
= 9. El último reparto y el alcance de la revisión
== La parte geométrica de la nota E
Para el reparto uniforme, cada clase de ocho carece de seis libres y los negativos de los ocho puntos siguientes están en $I$. Usamos la clasificación de ocho puntos de [E, p. 6]. Cuando $|I|>=8$, la clase es simétrica en torno a su centro $lambda$. Si $|I|=8$, se tiene $I=A+2lambda$. Si $|I|=9$, la clase es, salvo semejanza, una progresión de nueve puntos sin el centro e $I$ es una progresión de nueve centrada en $3lambda$.

En este último caso solo se puede retirar el centro o un extremo para que los ocho puntos siguientes sigan siendo simétricos. Si se retira un extremo, la clase siguiente es una progresión de ocho y la fórmula para $|I|=8$ propaga esa forma por todo el ciclo. No se podría volver a la clase de nueve sin el centro. Por tanto el centro siguiente siempre es $-3lambda$. Tras cuatro pasos, $lambda=81lambda$, de donde $lambda=0$. Una clase de ocho simétrica alrededor de cero contendría opuestos, imposible para magnitudes originalmente distintas. Bajo esas premisas queda $F(6)<=31$.
== Qué falta para aceptar la cota de 55
#key[El teorema de la página 1 es local e independiente de los recuentos de E y J. La conclusión $G(6)<=55$ sigue condicionada. La reproducción de resultados computacionales comprueba la ejecución y permite revisar el argumento que conecta las búsquedas con conjuntos arbitrarios.]
+ *Para 24.* Se usan las cotas pequeñas de A, $F(5)<=14$ de E y la exhaustividad de las ramas y especializaciones de J. En particular, hay que verificar que ningún caso válido se pierde al normalizar los parámetros o descartar familias genéricas.
+ *Para 31.* Quedan por revisar las premisas de la página 7, el umbral afín de catorce y la clasificación de ocho puntos de E. Lean verifica la deducción numérica de la uniformidad bajo las hipótesis indicadas.
+ *Para 512.* El 55 solo cubre la premisa P1 de la propuesta condicional de O y P. Siguen pendientes las reducciones P2 y P3 fuera de los pasos ya revisados.
== Fuentes y reproducción
#let base = "https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9"
#link(base)[Proyecto erdos-963-dissociation, revisión e94207e]. Véanse #link(base+"/notes")[A, C, E, H, J y N], #link(base+"/audit")[la auditoría O] y el borrador P de 17 de diciembre de 2026. El paquete adjunto contiene las fuentes, las salidas, los testigos y la guía de reproducción.
