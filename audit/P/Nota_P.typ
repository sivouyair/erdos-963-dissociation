#set document(title: "El filtro de 17 en el problema 963 de Erdős",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA P
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.9pt,lang:"es",fill:ink)
#set par(leading:0.78em,justify:true,spacing:0.92em)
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
#text(size:23pt,weight:"bold")[El filtro de 17 en el problema 963 de Erdős]
#v(6pt)
#text(size:13pt,fill:accent)[Una cota local de 18 y un argumento de máximo para ocho clases]
#v(6pt)
#key[*Resultado propuesto.* En el recuento de 136 impares basta exigir $y<=18$ en el paso especial de $x=17$. Damos una justificación con cálculos finitos para ese paso y otra para descartar el reparto uniforme. La segunda admite lados de 12 o 13 puntos. La propuesta global para 512 reales sigue sujeta a las demás hipótesis de las notas anteriores.]
== 1. Qué cambia en la cuenta
Una selección es _disociada_ si todas sus sumas de subconjuntos son distintas. Estudiamos si 512 reales distintos siempre permiten seleccionar nueve disociados. Una etapa de la prueba propuesta supone que hay 136 impares positivos sin nueve disociados y estudia cuántos caen en cada residuo tras cambiar signos.

La nota O usa una criba numérica. Al retirar solo la regla especial de 17, el recorrido auxiliar encuentra 24 filas, una uniforme y 23 no uniformes. Para cada fila no uniforme tomamos el mayor $y$ entre las rotaciones que cumplen las demás premisas de esa regla.
#tab((43%,14%,14%,14%,15%),[*Máximo de $y$*],[*19*],[*20*],[*21*],[*22*],[Filas no uniformes],[2],[6],[14],[1])
Se pone primero un máximo de los cuatro grupos y se exige $2x<=a$. Los empates pueden repetir una órbita. Dos filas necesitan el umbral 19. La búsqueda en Lean, sin la última normalización, verifica por separado que con el umbral 19 solo sobrevive la uniforme. Este cálculo deja abierta la justificación de cada desigualdad aplicada a conjuntos de enteros.
== 2. Dos resultados locales
En las ocho clases de la página 2, consideradas en cualquier rotación, proponemos lo siguiente bajo los umbrales de libertad indicados allí.
+ *Filtro.* Si $x=17$, $c,d>=9$, $v>=7$, $e>0$ y se cumple $h>=22$ o bien $h>=18$ con $z>0$, entonces $y<=18$.
+ *Caso uniforme.* Si las ocho clases miden 17, al pasar a otra clase siempre se puede aumentar un entero asociado a la primera división binaria. Esto es imposible en una familia finita.
#v(3pt)
#text(size:10.3pt,fill:gray)[Proyecto NoelSilva. La persona responsable dio instrucciones. La IA elaboró los argumentos, el texto y las verificaciones. Borrador sin revisión independiente. Esta nota conserva el carácter condicional del resultado de la nota O.]
#pagebreak()
= 3. De los residuos a una disyunción
Llamamos _libre_ a una selección sin relación nula no trivial con coeficientes en $\{-1,0,1\}$ cuya suma sea cero. El grado es la suma de coeficientes, $D_j(T)$ el conjunto de valores de grado $j$, $S_j(T)$ las sumas de $j$ puntos distintos y $S(T)$ el total. Para cuatro o cinco puntos, libertad equivale a que las sumas de parejas distintas sean diferentes.

La _primera división_ de un conjunto de dos o más enteros distintos usa la mayor potencia de dos $m$ que divide sus diferencias. Los dos residuos ocupados módulo $2m$ difieren en $m$. Agregar un punto del otro lado a una selección libre conserva la libertad por reducción módulo $2m$. Usamos como premisas los umbrales de [G, p. 3] de ocho puntos para cinco libres y catorce para seis. Así, si faltan siete libres, cada lado mide a lo sumo 13 y carece de seis libres. Si faltan seis libres, cada lado mide a lo sumo siete y carece de cinco libres.

== El ciclo módulo 32
Cambiar signos preserva la disociación, pues equivale a cambiar signos de los coeficientes de las relaciones. Orientamos los impares a 1 módulo cuatro. Para un residuo inicial $alpha$ recorremos $(-3)^i alpha$ módulo 32 con $0<=i<8$.
#tab((24%,9%,9%,9%,9%,10%,10%,10%,10%),[Posición],[0],[1],[2],[3],[4],[5],[6],[7],[Clase],[$X$],[$Y$],[$Z$],[$T'$],[$V$],[$E'$],[$H$],[$U'$],[Tamaño],[$x$],[$y$],[$z$],[$t$],[$v$],[$e$],[$h$],[$d-t$])
Módulo 16 quedan $A,B,C,D$ de tamaños $a=x+v$, $b=y+e$, $c=z+h$ y $d$. Si $c>=9$, ocho libres de $A$ son imposibles. Son disociados por su residuo y cada punto de $C$ tendría que ser el negativo de una suma de siete de los ocho por reducción módulo 16. Por tanto $X$ carece de siete libres cuando $v>0$. Lo mismo vale para $Y$ si $d>=9$ y $e>0$, y para $H$ si $a>=9$ y $z>0$.
== La alternativa que se usa en ambas pruebas
Para seis libres $T subset.eq X$, $p in Y$ y $v>=7$, se cumple
$ -p in D_3(T) quad "o bien" quad p-H subset.eq D_4(T). $ <alt>
En efecto, añádase a $T$ un punto $r in V$ para formar siete libres $E$. Para $q in H$ la dependencia de $E,p,q$ exige por grado módulo 16 una de cuatro opciones. La directa $-p in D_3(E)$ omite $r$ módulo 32, igual que $p-q in D_4(E)$. La opción $q=-S(E)$ es imposible módulo 32. Por último $p+q in D_6(E)$ exige seis signos positivos e incluye $r$ por su residuo. Para $q$ fijo solo permite seis elecciones de $r$. Si falta la directa, variar $r$ prueba la inclusión para cada $q$.
#pagebreak()
= 4. Qué ocurre si falta la directa
Sea $x=17$. Divídanse $X$ en $F,W$ de residuos $beta,beta+m$ módulo $2m$, y $F$ en $R,J$ de residuos $gamma,gamma+k$ módulo $2k$, con $k>=2m$. Ordenamos los lados por tamaño decreciente en cada división. Escribimos
$ f=|F|, quad w=17-f, quad i=|R|, quad j=|J|=f-i. $
Por la página anterior $9<=f<=13$, $5<=i<=7$, $2<=j<=6$ y $j<=i$. Tomamos cuatro libres $P subset.eq R$, $t in J$, $u in W$. Siempre existen cuatro libres entre cinco puntos, pues, fijados los tres menores, a lo sumo un cuarto mayor da dos sumas de pareja iguales. Llamamos _estructurada_ a $Q=P union \{t\}$. Tanto $Q$ como $T=Q union \{u\}$ son libres.
== Dos grupos de expresiones
Escribamos $n=-p$. Si $n$ no está en $D_3(T)$, los $h$ puntos de $p-H$ han de caer en los dos grupos de $D_4(T)$.
#tab((30%,50%,20%),[Residuo módulo $2m$],[Expresiones],[Capacidad],[$4 beta$],[$S_4(Q)$],[5],[$4 beta+m$],[$(u+D_3(Q)) union \{S(Q)-u\}$],[16])
Para $h>=22$ es imposible. Para $17<=h<=21$ y $z>0$ ambos grupos se ocupan y dan la primera división de $p-H$. El segundo contiene entre 12 y 13 puntos. Demostraremos que no puede contener 13 si $Q$ es estructurada.

En efecto, esos 13 carecerían de seis libres y deberían dividirse en $7+6$. Definamos $H_P=S_3(P)$, $L_P=D_2(P)$ y $D_P=D_1(P)$. Entonces
$ D_3(Q)=H_P union (t+L_P) union \{S(P)-t\}. $
Hay dos residuos módulo $2k$ con un mismo residuo módulo $k$, de capacidades 4 y 11. A su traslación por $u$ se añade solo el punto $S(Q)-u$. Si cae fuera del residuo común módulo $k$ y se usa, la primera división aísla un punto. Si no, una división a nivel $k$ deja a lo sumo cinco de un lado. Dentro de un solo residuo módulo $2k$ caben a lo sumo 12. Ninguna opción da $7+6$.

#key[*Consecuencia.* En el filtro de la página 1 hay directa para toda $Q$ estructurada y todo $u$. En el caso uniforme, para cada $p$ puede fallar a lo sumo una $Q$ estructurada. En efecto, al fallar hay reparto $5+12$. El lado de cinco de $p-H$ es exactamente $S_4(Q)$, que determina $Q$ porque sus cinco elementos suman $4S(Q)$.]
#pagebreak()
= 5. El residuo que omite a $u$
Cuando hay directa para todas las selecciones estructuradas, los valores $n=-p$ solo pueden tener residuos $3 beta$ o $3 beta+m$ módulo $2m$. En el primero, llamado propio, el coeficiente de $u$ es cero. Acotaremos en cinco el número de valores propios.
== Datos finitos sobre las cuaternas
Para los cuatro libres $P$ de $R$, tomemos $H_0=inter.big_P H_P$. Denotemos por $K^*$ el conjunto de valores $s$ para los que todas las $P$ con $s in.not L_P$ tienen a lo sumo un total distinto. Hay dos totales distintos entre las $P$, así que $K^*$ queda dentro de la unión de los $L_P$. Sean $q$ el mínimo de $|L_P inter L_(P')|$ con $P!=P'$ y $d_0$ el mínimo de $|D_P|$. La página 7 explica las comprobaciones.
#tab((10%,16%,16%,15%,21%,22%),[$i$],[$|H_0|$],[$|K^*|$],[$q$],[$d_0$],[$q+d_0$],[5],[$<=3$],[$<=9$],[$<=7$],[$10 dots 16$],[$<=21$],[6],[0],[$<=6$],[$<=5$],[$10 dots 16$],[$<=19$],[7],[0],[$<=3$],[$<=3$],[$10 dots 13$],[$<=16$])
Para $n$ propio, la descomposición de $D_3(Q)$ de la página 3 exige por residuo módulo $2k$ que $n in H_0$ o bien $n-J subset.eq K^*$. En efecto, en el segundo caso, para cada $t$ y cada $P$ se exige $n-t in L_P$ o $n+t=S(P)$. Si un conjunto no vacío $N$ satisface $N-J subset.eq K^*$, entonces
$ |N| + j - 1 <= |N-J| <= |K^*|. $
La desigualdad de la izquierda se obtiene recorriendo una fila y luego una columna en orden creciente de las diferencias. Para $i>=6$ esto ya da la cota cinco, pues $j>=2$.
== Cuando $i=5$
Aquí $f<=10$ y $w>=7$. Para el filtro de 17, un valor propio debe pertenecer a $D_3(Q)$ incluso para cada cinco libre de $F$ que no sea estructurada. En efecto, una ausencia fuerza la segunda opción de la página 2 para todo $u$. Un mismo conjunto de al menos 13 puntos de $p-H$ en el segundo residuo tendría que caer en $u+D_3(Q)$ o en $S(Q)-u$ para cada $u$. Esto cubriría una cuadrícula de $13 times 5$ con 15 diferencias y una suma. La interpolación de la página 5 lo impide, pues $[T^4](1+T)^15(1-T)=910$.

Tomando cuatro elementos de $J$, el cálculo de la página 7 sobre $5+4$ deja a lo sumo cinco valores propios. Si también hay valores en el otro residuo, esta es la primera división de $-Y$ y su otro lado mide a lo sumo 13. Así $y<=18$. Solo queda tratar el caso en que todos pertenecen al otro residuo.
#pagebreak()
= 6. El residuo que utiliza a $u$
Supongamos $n equiv 3 beta+m$ módulo $2m$. Para cada $u in W$ escribamos $s=n-u$ y $l=n+u$. La directa exige $s in D_2(Q)$ o $l in S_4(Q)$ para todas las selecciones estructuradas.
== Separación de posibilidades
Al sacar $t$ de $Q$ y reducir módulo $2k$ obtenemos las siguientes restricciones.
#tab((34%,66%),[Residuo de $s$],[Opciones para cada $P,t$],[$2 gamma$],[$s in L_P$ o $l-t in H_P$],[$2 gamma+k$],[$s-t in D_P$, $s+t in H_P$ o $l=S(P)$])
En la primera fila se excluye $l=S(P)$ y en la segunda se excluye $l-t in H_P$, pues $l-s-2 gamma=2(u-gamma)$ es un múltiplo impar de $2m$, no divisible por $2k$. Fuera de ambas filas haría falta $l in S_4(Q)$ para todo $P,t$. Por residuo esto exige igualdad con todos los totales distintos o $l-J subset.eq H_0$. Es imposible, pues si $i=5$ se tiene $j>=4$ y en los demás casos $H_0$ es vacío.
== Primera fila
Elijamos dos cuaternas que realizan $q$. Salvo por esas $q$ diferencias, para alguna de ellas $l-J subset.eq H_P$. Por cuaterna hay a lo sumo $r_j$ sumas posibles, con
$ (r_2,r_3,r_4,r_5,r_6)=(2,1,1,0,0). $
En $H_P=S(P)-P$ una diferencia no nula tiene a lo sumo dos representaciones. Tres aristas de igual paso formarían cadenas con dos aristas disjuntas, contradiciendo la libertad por igualdad de sumas de parejas. Esto explica $r_2$. Para tres o cuatro puntos, dos traslaciones distintas producirían al menos tres pares de igual diferencia. Para más de cuatro no hay espacio.
== Segunda fila e interpolación
Fijemos $P$ que realiza $d_0$. Salvo la suma $l=S(P)$, los valores posibles de $s$ forman un conjunto $U$ con $U times J$ cubierto por $d_0$ diferencias y cuatro sumas. Entonces $|U|<=d_0+5-j$. Si hubiera $d_0+6-j$ valores, el coeficiente de $T^(j-1)$ en $(1+T)^(d_0)(1-T)^4$ sería cero. Lean comprueba que es distinto de cero para $10<=d_0<=16$ y $2<=j<=6$.

*Justificación.* Para cubrir $r times s'$ con $a$ diferencias y $b$ sumas, multiplique los factores $X-Y-c$ y $X+Y-c$ correspondientes. Si $a+b=r+s'-2$, el coeficiente de $X^(r-1) Y^(s'-1)$ debe anularse. En efecto, sumar las evaluaciones en la cuadrícula divididas por los productos de diferencias con las demás abscisas y ordenadas extrae ese coeficiente por interpolación de Lagrange. Todo otro monomio tiene grado insuficiente en alguna variable. Salvo signo, se obtiene $[T^(s'-1)](1+T)^a(1-T)^b$.
#pagebreak()
= 7. Cierre de los dos argumentos
== El filtro de 17
En la página anterior se obtuvieron, en total, a lo sumo $q+d_0+5-j$ diferencias y $b'=2r_j+1$ sumas para todos los pares $(n,u)$. La tabla de la página 4 permite completar con rectas adicionales hasta $a'=34-f-b'$ diferencias y $b'$ sumas. Si hubiera 19 valores, la cuadrícula de $19 times w$ tendría grado crítico $18+w-1=34-f$. La última columna es $[T^(w-1)](1+T)^(a')(1-T)^(b')$. Ninguna entrada se anula.
#tab((20%,12%,12%,12%,12%,32%),[Reparto],[ $f$ ],[$w$],[$a'$],[$b'$],[Coeficiente],
[$5+4$, $6+3$],[9],[8],[22],[3],[18 392],
[$5+5$],[10],[7],[23],[1],[67 298],
[$6+4$, $7+3$],[10],[7],[21],[3],[9 842],
[$6+5$],[11],[6],[22],[1],[19 019],
[$6+6$, $7+5$],[12],[5],[21],[1],[4 655],
[$7+2$],[9],[8],[20],[5],[$-4 180$],
[$7+4$],[11],[6],[20],[3],[4 199],
[$7+6$],[13],[4],[20],[1],[950])
== El caso uniforme y la excepción de una sola selección
Para cada bloque $X$ sea $ell(X)=log_2 m$. Si $f>=12$, entonces $i+j$ es $7+5$, $7+6$ o $6+6$. Por la página 3 para cada $p$ hay a lo sumo una $Q$ estructurada que falla. Quedan suficientes para imponer los dos residuos. Si $n$ es propio, la opción de $H_0$ sigue siendo imposible, pues para cada $P$ queda algún $t$. En la otra opción, $n-t in K^*$ para al menos $j-1$ valores de $t$. Si $i=7$ no caben cuatro. Si $i=6$, cada $n$ tiene al menos cinco representaciones como suma en $J+K^*$.

Completemos ambos conjuntos hasta seis y ordenémoslos. Las posiciones de cinco sumas iguales son crecientes en un índice y decrecientes en el otro. Con índices de 1 a 6, cada pareja de esas cinco tiene suma de índices entre 6 y 8. Solo hay $5+6+5=16$ casillas así. Cuatro valores propios requerirían 20. Por tanto hay a lo sumo tres y el otro residuo contiene al menos 14, lo que obliga a $ell(Y)>ell(X)$.

Si $f<=11$, un fallo para cualquier cinco libre $Q$ da en $H$ un reparto de lados de a lo sumo 5 y 16, luego $ell(H)=ell(X)$ y su lado mayor mide al menos 12. Sin fallo, la página 4 deja a lo sumo cinco propios. Por tanto $ell(Y)>ell(X)$ o $Y$ empata en nivel con lado mayor de al menos 12. En todo caso aumenta $2ell+bold(1)_(f>=12)$ hacia $Y$ o $H$. El bloque de máximo valor lo impide. $square$
#pagebreak()
= 8. Por qué bastan los cálculos finitos
== La tabla de la página 4
El programa #raw("pares.py") cubre todos los $R$ de cinco a siete puntos sin cinco libres. Se eligen cuatro libres. Cada punto adicional completa una igualdad de parejas, luego es de la forma $x+y-z$ en esa base. Al trasladar y reordenar, los primeros cinco son $0,a,b,c,a+b$ y los demás, formas de la misma clase sobre los primeros cuatro. Se usan letras locales para los parámetros.

Solo importan las igualdades de puntos, de sumas de parejas y de valores dentro de cada familia $D_P,L_P,H_P$ entre todas las cuaternas. Estas comparaciones preservan la libertad y las intersecciones. Los totales de dos cuaternas también se comparan sumando los dos pares restantes tras cancelar puntos comunes, o comparando dos puntos si solo difieren en uno.

Cada igualdad no idéntica define un plano por el origen en tres parámetros. Los coeficientes de sus normales primitivas tienen valor absoluto a lo sumo 8, comprobado al descodificar las formas en base 32. Fuera de los planos sirve $(1,9,81)$. Para un solo plano de normal $a'$ se toma el producto vectorial de $a'$ con $(1,129,129^2)$. Ningún otro plano lo contiene porque los menores de dos normales tienen valor absoluto a lo sumo 128. En ambos casos basta reducir por la base para excluir una igualdad accidental. Para dos planos diferentes basta el producto vectorial de las normales, pues la recta se determina salvo escala. El origen está descartado. Se eliminan repeticiones por traslación, reflexión y escala.
== Los nueve puntos de la página 4
Si hubiera seis valores propios con $i=5$, fijemos cuatro puntos de $J$. Por la suma de tamaños, $|H_0|+|K^*|>=9$. En igualdad, $K^*$ es progresión aritmética. En efecto, los dos conjuntos de la diferencia tienen al menos dos puntos y se alcanza el mínimo. Todo camino monótono por la matriz de sumas ordenada debe listar los mismos valores. Intercambiar dos pasos adyacentes muestra que los incrementos de ambos conjuntos coinciden.

#raw("propio.py") añade los planos de progresiones de tres términos en la unión de los $L_P$. Esto preserva las progresiones completas, pues basta una enumeración con cada término interior como media de sus vecinos. Solo quedan seis formas de $R$ salvo semejanza. Hay algún $n$ fuera de $H_0$, así que los cuatro puntos elegidos son $J_0+delta$ para una forma normalizada de cuatro elementos de $-K^*$.

Se prueban las candidaturas $H_0$ y $s+delta$ con $s-J_0 subset.eq K^*$. Las sumas de pares y las formas de grado tres en cada quinteto son afines en $delta$. Se añaden las raíces donde una igualdad de parejas inutiliza un quinteto o una candidatura descartada se vuelve válida. Fuera de ellas basta el descarte genérico hasta quedar cinco. En cada raíz se repite la prueba exacta. Las 303 formas de $J_0$ originan 236 pruebas de raíces contando repeticiones entre familias.
#pagebreak()
= 9. Qué queda por demostrar
#key[*Alcance.* El cálculo apoya dos pasos de la propuesta para 512 reales. La validez de los demás filtros sigue siendo una cuestión matemática independiente. La prueba del problema general 963 exigiría, además, tratar los demás tamaños.]
== El enlace con la nota O
Al quitar el cero e identificar opuestos se obtienen $M$ magnitudes con $n<=2M+1$. El argumento de modelado de [O, §5] conserva las relaciones ternarias al pasar a enteros. Dos separaciones sucesivas por paridad dan $M=o_8+o_7+r$. Por paridad se puede agregar un impar a una selección disociada de pares. Para un contraejemplo faltan nueve, ocho y siete disociados en los tres grupos, respectivamente.

#tab((15%,85%),[Paso],[Obligación pendiente o alcance del nuevo argumento],[P1],[Justificar $r<=55$ para los positivos sin siete disociados. Revisar J y sus antecedentes.],[P2],[Deducir de $o_7>=66$ todos los requisitos de #raw("Row true"). La enumeración excluye las filas que los satisfacen.],[P3],[Deducir de $o_8>=136$ los requisitos de #raw("Row false"). Esta nota trata el filtro especial de 17 y, una vez obtenida la uniformidad, la condición #raw("cycleP"). Quedan los demás filtros.])
Bajo estas premisas se obtiene $n<=2(135+65+55)+1=511$. El término #raw("conditionalP") de #raw("Maximo.lean") verifica la deducción. La existencia de las filas y la regla de transición entre bloques son hipótesis explícitas.
== Guía de verificación
+ #raw("Recuento.lean") usa #raw("native_decide") para los dos recorridos. La confianza se extiende al compilador de Lean. #raw("Control.lean") corrige el segundo ejemplo de sensibilidad de O con la rotación $(37,37,28,34,17,20,6)$.
+ #raw("Cuadriculas.lean") comprueba coeficientes y cupos. #raw("Maximo.lean") demuestra que la relación de la página 6 no puede cumplirse en los ocho bloques. Las pruebas de residuos, interpolación y clasificación en Python quedan fuera de la formalización.
+ #raw("sin17.cpp") y #raw("filas.py") documentan la sensibilidad de la criba. El recorrido enumera vectores de tamaños admisibles, sin presuponer que haya conjuntos que los realicen.
== Procedencia
#let base = "https://github.com/sivouyair/erdos-963-dissociation/tree/e94207e25d209d8ec7c8f25b68baa88bbc3938e9"
#link(base)[Proyecto erdos-963-dissociation, revisión e94207e]. Véanse las #link(base+"/notes")[notas A–N], en especial G, pp. 3–5, y N, pp. 6–9, y la #link(base+"/audit")[auditoría O], §§4–7. Esta versión de trabajo incluye las fuentes y las salidas esperadas en un paquete separado.
