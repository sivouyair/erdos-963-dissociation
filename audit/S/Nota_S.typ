#set document(title: "Trece puntos sin seis libres",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA S
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.3pt,lang:"es",fill:ink)
#set par(leading:0.72em,justify:true,spacing:0.92em)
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
#text(size:23pt,weight:"bold")[Trece puntos sin seis libres]
#v(5pt)
#text(size:13.5pt,fill:accent)[Un caso de igualdad y una reducción para 32 impares]
== 1. Resultado principal
Una selección es _libre_ o _disociada en sentido afín_ si dos subconjuntos distintos de igual tamaño tienen sumas distintas. Es _disociada_ si esto vale aun con tamaños diferentes. Se llama _grado_ de una combinación con coeficientes en ${-1,0,1}$ a la suma de sus coeficientes. La libertad excluye relaciones no triviales de grado cero.

#key[*Proposición S1.* Un conjunto de trece reales distintos carece de seis libres si y solo si es una progresión aritmética. En consecuencia, todo conjunto de catorce reales distintos contiene al menos dos sextetos libres.]

La clave de la prueba es el reparto $7+6$. Al dividir por paridad, el lado de siete debe ser un hexágono con centro. Las restricciones que imponen sus cuaternas al lado de seis obligan a que los trece puntos queden igualmente espaciados. Las páginas 2–4 dan la prueba con cálculos finitos en Lean y un control separado en Python.

== Aplicación a la cota de 55
Escribimos $F(k)$ para el máximo tamaño de un conjunto de impares positivos sin $k+1$ disociados y $G(k)$ para el máximo entre enteros positivos. Para un quinteto libre $T$ de suma $S(T)$, sea $D_j(T)$ el conjunto de valores de grado $j$. Ponemos
$ I(X)=inter.big_(T subset.eq X, |T|=5, T " libre") D_3(T). $
#key[*Proposición S2, condicional.* Para deducir $F(6)<=31$ basta validar las siguientes premisas para conjuntos de enteros sin seis libres.

+ $|I(X)|<=9,5,4$ para $|X|=8,9,10$, respectivamente.
+ Si $|X|=8$ y $|I(X)|>=8$, cada $z in I(X)$ satisface $2l+u<=z<=l+2u$, donde $l=min X$ y $u=max X$.]

Las premisas se estudian en Q y R. El resto de los filtros para los 32 impares se deduce aquí. La cota $G(6)<=55$ requiere además $G(5)<=24$. Esta nota no resuelve el problema general ni el caso de 512 reales.

#text(size:10.4pt,fill:gray)[Proyecto NoelSilva · La persona responsable dio instrucciones. La IA realizó el trabajo matemático, la programación, las comprobaciones y la redacción. Borrador pendiente de revisión independiente.]
#pagebreak()
= 2. El hexágono de siete puntos
== Modelo entero y separación por paridad
En un conjunto finito de reales podemos preservar todas las igualdades y desigualdades de sumas de hasta tres puntos por lado, con repeticiones. En una base racional del espacio que generan los puntos, eliminamos denominadores y evaluamos los vectores en $1,M,M^2,dots$. Basta evitar las raíces de un número finito de polinomios no nulos. Para sextetos basta comparar las 20 sumas de tres, pues una colisión más corta se completa con puntos comunes. Para quintetos y cuaternas basta comparar las sumas de dos. Una progresión del modelo vuelve a ser progresión por las igualdades de puntos medios.

En un conjunto de enteros con al menos dos elementos, sea $m$ la mayor potencia de dos que divide todas las diferencias. Hay dos lados no vacíos, de residuos $r$ y $r+m$ módulo $2m$. A una selección libre de un lado puede añadirse cualquier punto del otro. Una relación equilibrada que lo usara valdría $m$ módulo $2m$.
== Siete sin cinco libres
Usamos el lema de siete puntos de Plasma AI [1]. Damos los detalles para fijar las coordenadas. Entre cinco puntos hay por lo menos dos cuaternas libres. En orden creciente, omitir el primero o el segundo da al menos una, pues solo una omisión puede igualar la suma de extremos con la interior. Lo mismo vale al omitir el último o el penúltimo.

Si siete puntos carecen de cinco libres, la separación es $4+3$. El lado de cuatro no es libre, así que se escribe $U={0,p,q,p+q}$ con $0<p<q$ tras trasladar. Para cualquier pareja del otro lado, su diferencia positiva es $p$ o $q$, o su suma es $p+q$. En efecto, con cada terna de $U$ debe haber una igualdad de parejas de tipo $2+2$ por paridad. Si la diferencia evita $p,q$, elegimos la diagonal de longitud $q-p$ o $q+p$ que también evita. En las dos ternas que contienen esa diagonal, solo la suma $p+q$ es común.

Sin pareja centrada en $(p+q)/2$, las tres distancias obligan a $q=2p$ y a una progresión de paso $p$. Añadir los extremos de $U$ daría cinco libres. Con una pareja centrada, si las distancias del tercero a ella son distintas, valen $p,q$, lo que sitúa al tercero en $U$. Si son iguales, el tercero es el centro y el radio de la pareja es $p$ o $q$. Los tres radios positivos forman una terna aditiva. Así, salvo traslación, el conjunto es
$ H(a,b)={0, plus.minus a, plus.minus b, plus.minus (a+b)}, quad 0<a<b. $
Ocho puntos contienen cinco libres. En caso contrario, omitir por separado dos puntos interiores daría dos conjuntos simétricos con los mismos extremos y distinta suma.
#pagebreak()
= 3. Restricciones para una pareja
Supongamos que trece enteros no contienen seis libres. Cada lado de la separación carece de cinco libres, así que los tamaños son siete y seis. Trasladamos el lado de siete a $H=H(a,b)$ y escribimos $W$ para el otro. El centro pertenece a $H$, por lo que $a,b$ son múltiplos de $2m$ y cada punto de $W$ es $m$ módulo $2m$.

Para cada cuaterna libre $P$ de $H$, definimos $Delta(P)$ como los valores absolutos no nulos de grado cero y $L(P)=D_2(P)$. Son, respectivamente, las distancias y diferencias absolutas de dos pares disjuntos, y las sumas de dos puntos junto con los valores $S(P)-2x$ para $x in P$.

Dados $x<y$ en $W$, pongamos $d=y-x$ y $s=x+y$. Una relación equilibrada en $P union {x,y}$ debe usar ambos puntos por separación binaria y libertad. Según sus signos se tiene
$ d in Delta(P) quad "o" quad s in L(P). $
#key[*Tabla de compatibilidad.* La prueba de parejas admite $s=0$. Para $s!=0$ las siguientes condiciones son necesarias, una de las dos columnas de la derecha por fila.]
#tab((24%,36%,40%),[Caso],[Distancia permitida],[Alternativa adicional],
[$b=2a$],[$d in a{1,2,3,4,5}$],[$d in {6a,8a}, |s|=a$],
[$b=3a$],[$d in {a,b,a+b}$],[$d=5a, |s|=4a$],
[Los demás],[$d in {a,b,a+b}$],[Ninguna])
== Por qué bastan 22 evaluaciones
Cada elemento de $H$ es una forma en $a,b$ con coeficientes entre $-1$ y $1$. Antes de tomar valores absolutos incluimos ambos signos de las diferencias. Las formas de las dos listas tienen coeficientes de magnitud a lo sumo cuatro. Compararlas y probar la libertad exige ecuaciones con coeficientes de magnitud a lo sumo ocho. Para excluir las parejas que tocan $H$, la igualdad $s plus.minus d=2h$ con $h in H$ puede llegar a diez. Esta exclusión solo elimina posibilidades. En el caso genérico usamos una razón superior a diez para que todo descarte de este tipo sea una identidad.

Cada coincidencia no idéntica entre formas de las listas para $0<a<b$ tiene razón reducida con numerador y denominador a lo sumo ocho. Se comprueban las 21 parejas coprimas $1<=a<b<=8$ y el caso genérico $(1,11)$. Si $d$ no aparece en ninguna lista, se comprueba la intersección de todas las listas $L$. Para cualquier otra distancia se intersectan las listas $L$ de las cuaternas cuya lista $Delta$ la omite. El cálculo descarta los pares que tocarían $H$ y verifica la tabla.
#pagebreak()
= 4. La única posibilidad para trece
== El lado de siete es una progresión
Desde el mínimo de $W$ hay cinco distancias distintas. Fuera de $b=2a$ o $3a$ solo disponemos de tres más una posible pareja de suma cero. Para $b=3a$, al dividir por $a$, deben aparecer todas las distancias $1,3,4,5$ y además la pareja opuesta. La distancia cinco exige mínimo $-1/2$ o $-9/2$. En el primer caso la pareja opuesta ya da distancia uno. En el segundo, $-7/2$ y $9/2$ tendrían distancia ocho sin ser opuestos. Queda $b=2a$.

Dividimos ahora por $a$, de modo que $H={-3,dots,3}$. Ningún punto de $W$ es entero en esta escala por la separación módulo $2m$ en las coordenadas originales. Toda diferencia entre puntos no opuestos de $W$ es entera. Para los opuestos basta intercalar un tercer punto. Así todas las diferencias son enteras.
== Dónde caben los otros seis
Si el diámetro es mayor que cinco, hay una pareja de suma $0$ o $plus.minus 1$. Todas las coordenadas son entonces semienteras no enteras. Todo punto de valor absoluto mayor que $9/2$ solo podría distar más de cinco de su opuesto, pues las excepciones de distancia seis u ocho tienen extremos de magnitud a lo sumo $9/2$. Si un extremo excediera esa cota, los extremos serían opuestos y los cuatro puntos interiores tendrían que estar a distancia a lo sumo cinco de ambos. Esto es imposible porque los extremos distarían más de diez.

Si el diámetro es a lo sumo cinco, necesariamente $W=t+{0,dots,5}$. La cuaterna $P=t+{0,1,2,4}$ es libre y $6 in.not Delta(P)$. La pareja $-3,3$ de $H$ exige $0 in L(P)$ por el mismo argumento de paridad con los lados intercambiados. Así $-2t in L({0,1,2,4}) subset.eq [-1,7]$. El mínimo es al menos $-7/2$ y por reflexión el máximo es a lo sumo $7/2$. De nuevo las coordenadas son semienteras no enteras.

#key[Al duplicar la escala, elegimos seis de los diez impares de $-9$ a $9$. De las 210 elecciones, nueve sextetos testigo cubren 209. Solo queda ${-5,-3,-1,1,3,5}$. Junto con los siete pares se obtiene la progresión de $-6$ a $6$.]
Los nueve testigos se muestran con las coordenadas pares primero.
#tab((33%,34%,33%),[$(-6,-4,-2,2,-5,9)$],[$(-6,-2,4,6,-9,5)$],[$(-6,-4,-2,2,-3,9)$],
[$(-4,-2,0,-7,-1,7)$],[$(-2,2,4,6,-9,3)$],[$(-6,-4,-2,-5,1,7)$],
[$(-6,0,6,-7,-5,-3)$],[$(-6,0,6,3,5,7)$],[$(-4,4,6,-7,-1,5)$])
#raw("Trece.lean") comprueba la cobertura y que ninguno de los 1 716 sextetos de la progresión es libre. Entre catorce puntos, si hubiera un solo sexteto libre, quitar por separado dos puntos interiores suyos daría dos progresiones de trece con iguales extremos, imposible. Si no hubiera ninguno, bastarían dos omisiones interiores cualesquiera. Queda probada S1. $square$
#pagebreak()
= 5. Intersecciones de cuatro y cinco términos
Para un conjunto $R$ sin cinco libres y sus cuaternas libres $P$, sea $H_P=D_3(P)=S(P)-P$ y sea $H_0(R)$ su intersección. Si $|R|=5$, hay dos cuaternas libres de distinto total. Sus listas $H_P$ no coinciden porque la suma de cada lista es tres veces su total. Así $|H_0(R)|<=3$.

Si $|R|=6$, el reparto binario es $4+2$ o $3+3$. En $4+2$ los cuatro puntos son simétricos. Se toma una terna de ellos y un punto del lado de dos. Un valor común en el residuo de la terna exigiría que todas las ternas sumaran lo mismo. En el otro residuo tendría que ser el punto añadido más una suma de pareja presente en todas las ternas. Solo la suma de extremos está en todas, pues cualquier otra pareja es única. El punto añadido varía y la intersección queda vacía.

En $3+3$ llamemos a los lados $U,V$. En el residuo de $S(U)$ un valor común debe ser $S(U)$ por las cuaternas con tres de $U$. Por las cuaternas inversas $S(U)-U subset.eq S(V)-V$. Hay igualdad de conjuntos de tres, luego al sumar se obtiene $S(U)=S(V)$ y $U=V$, imposible. El otro residuo es análogo. Para siete basta tomar seis.
== El lado de siete
En $H(a,b)$ consideremos $P={-a-b,-b,-a,a}$ y $-P$. Son libres, sus listas de grado tres son disjuntas y $L(P) inter L(-P) subset.eq {0,plus.minus a}$. Además hay a lo sumo tres valores $v$ tales que las cuaternas libres $Q$ con $v in.not L(Q)$ tengan a lo sumo un total distinto. Llamamos $K^*$ a ese conjunto. Para acotarlo basta usar seis cuaternas candidatas por sus índices desde cero en el orden creciente de $H$.
$ 0124, quad 0125, quad 0456, quad 1456, quad 2346, quad 2456. $
Se conservan las libres. Hay al menos dos totales, de modo que basta probar la unión de las listas $L$. Se usan las mismas 22 razones de la página 3 y el archivo #raw("Siete.lean").
== Un lema para nueve o más puntos
Sea $X$ de al menos nueve puntos sin seis libres. Sus lados $R,J$ de tamaños $i>=j$ cumplen $5<=i<=7$ y $j>=2$. Los quintetos libres $P union {t}$ con $P$ libre de cuatro en $R$ y $t in J$ tienen al menos dos totales. Ningún valor pertenece a todas sus sumas de cuatro. En un residuo tendría que ser siempre $S(P)$, que varía. En el otro debería pertenecer a $t+H_0(R)$ para todo $t$. Esto es imposible, pues para $i>=6$ la intersección es vacía y para $i=5$ hay al menos cuatro valores de $t$.
#pagebreak()
= 6. Herramientas para el ciclo de impares
En la misma separación, el grado tres de $P union {t}$ da
$ H_P union (t+L(P)) union {S(P)-t}. $
El primer grupo tiene residuo diferente al de los otros dos. Si los dos lados miden al menos cinco se usa $H_0$ en ambos sentidos. En el reparto $6+5$ se obtienen a lo sumo tres valores y en $6+6$ ninguno. Cuando $i=7$ y $j>=4$, el primer grupo no aporta nada y un valor común $n$ del segundo residuo exigiría $n-J subset.eq K^*$, pues toda omisión de $n-t$ en $L(P)$ fuerza $S(P)=n+t$. Así $|I|=0$ en esos repartos. Con las tres cotas numéricas de S2 resulta la tabla siguiente.
#tab((28%,12%,12%,12%,12%,12%,12%),[Tamaño],[8],[9],[10],[11],[12],[13],[Cota $C_i$],[9],[5],[4],[3],[0],[0])
== Qué fuerza la dependencia de siete
Supongamos que hay 32 impares positivos sin siete disociados. Cambiamos signos para llevarlos a 1 módulo cuatro. Se conservan las dependencias y todas las magnitudes son distintas. Agrupamos por residuos $r,-3r,9r,5r$ módulo 16 en clases cíclicas $A,B,C,D$ de tamaños $a,b,c,d$. Todo argumento se aplica tras rotar.

Dentro de una clase, hasta siete puntos, la dependencia exige grado cero. Si $A$ contiene seis libres, entonces $c=0$ porque el residuo opuesto requeriría grado $plus.minus 7$ módulo 16 sobre seis puntos. Todo $z in D$ debe ser suma de cinco de esos seis por su residuo, luego $d<=6$. Si $a>=14$, S1 proporciona dos sextetos libres. Sus listas de seis sumas de cinco no pueden coincidir, pues la suma de la lista recupera cinco veces el total, y con él cada punto. Así $d<=5$.

Sea $T$ un quinteto libre de $A$, $y in B$, $x in C$ y $z in D$. Reduciendo una dependencia de siete módulo 16, con los dos puntos indicados en cada fila, resulta
#tab((24%,76%),[Puntos añadidos],[Alternativas],
[$y,x$],[$-y in D_3(T)$ o $y-x in D_4(T)$],
[$y,z$],[$-y in D_3(T)$ o $z=S(T)$ o $y+z in D_2(T)$])
En efecto, al dividir los residuos por $r$, los grados sobre $T$ están entre $-5$ y $5$. En la primera fila quedan $3,4$ y en la segunda $3,5,2$, orientando el signo. Si $c>=6$, las cinco sumas de cuatro no cubren todos los $x$, así que $-B subset.eq I(A)$.
#pagebreak()
= 7. Dos certificados sobre la progresión
Escribamos una clase de trece sin seis libres como $p+h A_0$, donde $A_0={0,dots,12}$ y $h>0$. Al normalizar, una expresión de grado $j$ pierde $j p$ y se divide por $h$. Usaremos dos listas de quintetos libres en $A_0$.
== Cuatro quintetos para una clase opuesta
#tab((50%,50%),[Primer par],[Segundo par],
[$(0,1,2,4,7)$],[$(5,8,10,11,12)$],
[$(2,6,8,9,10)$],[$(0,1,2,5,12)$])
Los conjuntos $D_3$ de cada par son disjuntos. Los cuatro conjuntos $D_4$ son disjuntos dos a dos. Por ello, si $c>0$, se tiene $b=0$. Para $y,x$ fijos, en cada par al menos un quinteto obligaría a $y-x$ a pertenecer a su lista de grado cuatro.
== Ocho quintetos para dos intersecciones
Sea $cal(T)$ la colección de los siguientes ocho quintetos.
#tab((50%,50%),[Primera mitad],[Segunda mitad],
[$(0,1,2,4,7)$],[$(0,1,3,6,12)$],
[$(5,8,10,11,12)$],[$(0,6,9,11,12)$],
[$(2,5,7,8,9)$],[$(0,1,2,4,12)$],
[$(3,4,5,7,10)$],[$(0,8,10,11,12)$])
Para todo real $v$ se verifican las dos cotas siguientes.
$ |inter.big_(T in cal(T), S(T)!=v) (D_3(T) union (v-D_2(T)))| <= 8, $
$ |inter.big_(T in cal(T)) (D_4(T) union (v-D_2(T)))| <= 5. $
Una coincidencia entre las dos partes solo aparece para $v$ suma de un valor fijo y uno de grado dos. Las partes fijas están entre $-12$ y $48$ y el grado dos entre $-12$ y $36$. Se prueban los enteros de $-24$ a $84$, incluidos los totales, y $85$ como representante sin coincidencias. En #raw("Enlaces.lean") el bit de índice $60+w$ representa el valor $w$. Se desplaza la máscara del grado dos negado en $v+24$ lugares desde el sesgo 36. Cada operación $m$ AND $(m-1)$ elimina un bit activo si existe. En Python se recalcula con conjuntos.

Para $z in D$ fijo, tomemos $v=(z-5p)/h$. La segunda fila de la página 6 sitúa $(-y-3p)/h$ en la primera intersección para todo $y in B$. Por tanto $d>0$ implica $b<=8$. La segunda intersección se usa en la página 8.
#pagebreak()
= 8. Por qué todas las clases miden a lo sumo doce
== Una clase de trece sin seis libres
Probaremos que $d<=10$. Para dos puntos de $D$, elijamos entre los traslados por $0,1,2$ de $(0,1,2,4,7)$ en $A_0$ uno cuyo total, al volver a la escala original, evite ambos puntos. La suma de los dos exigiría grado $plus.minus 6$ sobre cinco. Su diferencia debe estar representada en grado cero. Dividida por $h$, tiene magnitud entera de 1 a 10, pues $7+4-1-0=10$. Así cabrían a lo sumo once puntos.
#key[Para $d=11$, los puntos de $D$ forman una progresión de paso $h$. La distancia nueve se excluye con los quintetos $(0,1,5,8,11)$, $(0,3,6,10,11)$ y $(1,4,7,11,12)$. Son libres, sus totales son $25,30,35$ y ninguno representa nueve en grado cero. Dos de los once puntos distarían $9h$, y al menos uno de estos tres quintetos evitaría sus dos valores como totales tras volver a la escala original. Por tanto $d<=10$.]
Además $b<=13$ porque si $B$ tuviera seis libres su clase anterior mediría a lo sumo seis. Si $c=0$, llegar a 32 exige $d>0$ y $b>=9$, contra la página 7. Si $c>0$, entonces $b=0$ y $c>=9$. Como $C$ tiene opuesta de tamaño 13, carece de seis libres y $d<=C_c<=5$. Así el total no supera 31. Queda descartada en toda rotación una clase de trece sin seis libres.
== Una clase de al menos trece con seis libres
Se tiene $c=0$ y $b<=12$ por el caso anterior y la regla de los seis libres aplicada a $B$. Para $a=13$ o $14$ bastan $d<=6$ o $5$, respectivamente.

Si $a>=15$, separamos $A$ en lados $U,V$ de tamaños $u>=v$. Ambos miden a lo sumo trece porque seis libres en uno admitirían un séptimo del otro. Para cinco libres $T$ en $U$ y $t in V$, cada $z in D$ es $S(T)$ o pertenece a $t+D_4(T)$, en residuos distintos. Si $u>=9$, la página 5 elimina ambas opciones. Si $u=8$, se tiene $v>=7$, así que la segunda opción tampoco cabe y $d<=1$. Solo falta $a>=20$, con $d=0$.

Para $y in B$, el valor $n=-y$ tiene grado tres en $T union {t}$. Como el coeficiente de $t$ es $0$ o $plus.minus 1$, su inclusión cambia el residuo en media vuelta módulo $2m$. El residuo de $n$ decide si se omite $t$ o interviene siempre. Si $v>=8$ intercambiamos los lados y obtenemos $b<=C_u+C_v$. La tabla da $u+v+b<=30$. Si $v<8$, queda $13+7$. La omisión es imposible pues $I(U)$ es vacío. Luego $n-t in D_2(T)$ o $n+t in D_4(T)$. Con $U=p+h A_0$, los siete valores $(n+t-4p)/h$ estarían en la segunda intersección de la página 7 con parámetro $(2n-6p)/h$. Solo caben cinco.
#pagebreak()
= 9. El recuento final
Solo quedan clases de hasta doce puntos. Si $c>=6$, ya se tiene $b<=C_a$ para $a>=8$. Vamos a justificar las cuatro comparaciones adicionales de #raw("Criba.lean").
== Doce con opuesta no vacía
Los lados de $A$ tienen tamaños $7+5$ o $6+6$. Para cada cuaterna libre $P$ de un lado, variamos $t$ en el otro. Por la página 6, para $y in B$ se requiere $-y in D_3(P union {t})$ o $y-C subset.eq {S(P)} union (t+H_P)$.

Cuando $c>=2$ elegimos $x in C$ con $y-x!=S(P)$. Solo cuatro valores de $t$ pueden dar $y-x in t+H_P$. Así se fuerza el grado tres para algún $t$. Según el residuo de $-y$ módulo $2m$ se escoge como primer lado el que obliga a $-y in H_P$, usando la fórmula de la página 6. Un residuo ajeno a ambas listas es imposible. Esto vale para toda $P$ de ese lado. Por la página 5, $b<=3$. Para $c=1$ se admite además $y=x+S(P)$. Un residuo ajeno exigiría esta igualdad para cuaternas de distinto total. Fijando una cuaterna por lado hay a lo sumo cinco valores por lado, así que $b<=10$.
== Once con al menos tres en la opuesta
En $6+5$ se aplica el mismo argumento y $b<=3$. En $7+4$ fijamos $t$ del lado de cuatro. En el lado de siete tomamos las dos cuaternas reflejadas de la página 5. Las dos listas de grado tres de los quintetos resultantes comparten a lo sumo cinco valores. En un residuo no comparten ninguno y en el otro hay a lo sumo tres de la intersección de las listas $L$ trasladadas y dos excepciones.

Para cada cuaterna, si falla el grado tres, $y-C$ debe caber en un conjunto de cinco con reparto $1+4$ módulo $2m$. Si $C$ ocupa un solo residuo, hay a lo sumo $max(0,5-c)$ traslaciones porque $|Y-C|>=|Y|+c-1$ para $Y$ no vacío. Si ocupa varios, debe haber un punto solitario único que determine $y$, o no cabe. Así $b<=9$ cuando $c=3$ y $b<=7$ cuando $c>=4$.

#key[El cálculo con estas reglas deja solo $(8,8,8,8)$. La premisa de intervalo de S2 da $-B subset.eq [2l+u,l+2u]$ desde cada clase de extremos $l,u$. Los cuatro diámetros no aumentan al dar la vuelta, luego son iguales. Se alcanzan ambos extremos y la suma de extremos cambia por un factor $-3$. Cuatro pasos la multiplican por 81, así que es cero, imposible módulo cuatro. Esto prueba S2. $square$]
#pagebreak()
= 10. Alcance y reproducción
== Qué se ha verificado
#tab((31%,69%),[Archivo],[Contenido],
[#raw("Hexagono.lean")],[Verifica la tabla de compatibilidad en las 22 evaluaciones de la página 3.],
[#raw("Siete.lean")],[Comprueba las identidades de las dos cuaternas reflejadas y la cota sobre $K^*$ mediante seis cuaternas candidatas.],
[#raw("Trece.lean")],[Comprueba los nueve testigos, la cobertura de 209 casos y el caso de igualdad.],
[#raw("Enlaces.lean")],[Verifica los dos certificados de la página 7 con listas de enteros y máscaras de bits.],
[#raw("Criba.lean")],[Prueba la deducción de uniformidad con las reglas numéricas y descarta las divisiones grandes con ambos lados de al menos ocho.],
[#raw("contraste.py")],[Usa coeficientes ternarios para obtener las listas, examina todas las cuaternas del hexágono y busca sextetos directamente. Recorre los 889 repartos ordenados con máximo a lo sumo doce y suma 32.])
Los archivos Lean usan #raw("decide +kernel") en los cálculos finitos. Las reducciones matemáticas que los conectan con conjuntos arbitrarios están escritas en el texto. Se necesita revisión independiente de esas reducciones. La reproducción se ejecuta con #raw("bash comprobar.sh") en el paquete adjunto.
== Qué queda para 55
Para $G(6)$ dividimos por la mayor potencia de dos común. Un impar se puede agregar a cualquier selección disociada de pares. Por tanto $G(6)<=G(5)+F(6)$. Tras S2, para la vía propuesta quedan los resultados sobre ocho, nueve y diez de Q y R y la justificación de $G(5)<=24$. La prueba de S1 no usa ninguna de estas premisas.
== Antecedentes
#text(size:11.3pt)[
[1] Plasma AI, #link("https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen")[“Fourteen real points contain an affinely dissociated six-set”]. De aquí proceden el antecedente del umbral de catorce y el lema de los siete puntos. El caso de igualdad de trece se argumenta aquí sin atribución de prioridad.

[2] Proyecto NoelSilva, #link("https://github.com/sivouyair/erdos-963-dissociation/tree/v0.2.0")[notas A, C, E, P y Q, versión 0.2.0]. Se retoman la separación por residuos, las intersecciones y el recuento de clases. Véase Q, pp. 6–9.

[3] Proyecto NoelSilva, _Ocho puntos y cubos aditivos_, nota R, borrador de 17 de diciembre de 2026. La premisa de intervalo y el argumento del diámetro proceden de esa nota.]
