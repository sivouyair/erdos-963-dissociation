#set document(title: "Siete elementos disociados entre 56 positivos",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA T
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.6pt,lang:"es",fill:ink)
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
#text(size:22pt,weight:"bold")[Siete elementos disociados entre 56 positivos]
#v(5pt)
#text(size:13.5pt,fill:accent)[Demostración propuesta con cálculos finitos · Nota T]
== 1. La cota y su significado
Un conjunto es _disociado_ si todas las sumas de subconjuntos son distintas, incluida la suma vacía. Sea $G(k)$ el máximo tamaño de un conjunto de enteros positivos distintos sin $k+1$ disociados. Escribimos $F(k)$ para el máximo restringido a los impares positivos.
#key[*Proposición.* Se tienen $F(5)<=14$, $G(5)=24$ y $F(6)<=31$. Por tanto $G(6)<=55$. En particular, cualquier conjunto de 56 enteros positivos distintos contiene siete cuyas 128 sumas de subconjuntos son distintas.]
La última implicación se obtiene dividiendo los elementos por la mayor potencia común de dos. Queda al menos un impar. Si hubiera siete disociados entre los impares o seis entre los pares, en este último caso se añadiría un impar y en ambos casos se habría terminado. En efecto, ninguna relación con coeficientes en $\{-1,0,1\}$ puede usar un único impar. Al dividir los pares por dos deducimos
$ G(6) <= G(5)+F(6) <= 24+31 = 55. $
== Cómo se organiza la prueba
#tab((22%,28%,50%),[Páginas],[Paso],[Qué se comprueba],
[2–5],[Intersecciones],[Una búsqueda común trata ocho, nueve y diez puntos. Dos quintetos opuestos controlan los cubos.],
[6–7],[$F(6)$ y $F(5)$],[Se completan las premisas de S2 y se descartan quince impares. La nota S se incluye como anexo separado.],
[8–10],[$G(5)$],[Clasificación de la parte par, especializaciones y 404 testigos finales.],
[11],[Auditoría],[Alcance de Lean, fuentes y repetición de los cálculos.])
La propuesta combina argumentos escritos, cálculos exhaustivos sobre familias lineales y verificaciones parciales en Lean. Su validez depende de que las reducciones y los programas cubran todos los casos. Falta una revisión independiente. La afirmación para 512 números reales necesita otras dos reducciones. No se afirma que 55 sea óptimo.

#text(size:10.4pt,fill:gray)[Proyecto NoelSilva. El responsable dio instrucciones. La IA generó la investigación, los programas, las demostraciones formales y la exposición. No se reclama prioridad bibliográfica.]
#pagebreak()
= 2. Una intersección con un parámetro
Llamamos _libre_ a una selección sin relación ternaria no trivial de grado cero, donde el grado es la suma de los coeficientes. Equivale a exigir sumas distintas para subconjuntos distintos del mismo tamaño. En cuatro o cinco puntos se comparan las sumas de parejas de elementos diferentes. En seis se comparan las sumas de ternas, pues las colisiones más cortas se pueden completar por ambos lados.

Para un quinteto libre $T$, sean $S(T)$ su suma y $D(T)$ los valores ternarios de grado tres. O bien se usan tres signos positivos, o bien cuatro positivos y uno negativo. En consecuencia
$ D(T)=\{S(T)-x-y:x,y in T\}, $
donde $x=y$ está permitido. Sobre todos los quintetos libres de $X$ definimos
$ I(X)=inter.big_T D(T), quad J_v(X)=inter.big_T (D(T) union \{v-S(T)\}), quad M(X)=max_(v in RR) |J_v(X)|. $
El máximo existe cuando hay al menos un quinteto libre. Al pasar de $X$ a $p+h X$, con $h!=0$, los valores cambian por $z mapsto 3p+h z$ y el parámetro por $v mapsto 8p+h v$. Ambas cardinalidades son invariantes y solo pueden disminuir al añadir puntos cuando ya existe un quinteto libre.
== Cómo se calcula el máximo sin recorrer la recta
Si dos quintetos tienen sumas distintas, toda candidatura está en la unión de sus dos listas $D$. Las que pertenecen a todas las listas se conservan para todo $v$. Si $z$ falta en una o más listas, todas las omisiones deben tener el mismo total $s$ y entonces se requiere $v=z+s$. Se cuenta la mayor frecuencia de estos parámetros y se suma $|I|$.
== Seis puntos con todas las sumas de parejas distintas
Supongamos que los seis no son libres. Una relación equilibrada debe igualar dos ternas complementarias. Tras restar la media común y reordenar, escribimos
$ (a,b,-a-b,c,d,-c-d). $
#key[*Lema computacional.* En este caso $M<=2$.]
Todos los quintetos son libres y sus sumas son distintas. Para cada valor de las dos primeras listas basta considerar dos omisiones. Si faltara en dos listas, tendría que incorporarse en alguna para ser admisible, pues los totales son distintos. Se prueban los núcleos de esas igualdades por el procedimiento de la página 3. En dimensión mayor que uno se comprueba que a lo sumo dos valores tienen menos de dos omisiones. En dimensión uno se calcula $M$ exactamente.
#pagebreak()
= 3. Recorrido de las familias lineales
== El punto de partida
Consideremos ocho enteros distintos sin seis libres y con $M>=5$. Existen cinco libres por S, p. 2. Ningún sexteto tiene todas las sumas de parejas distintas por el lema anterior y la monotonía. Por ello cualquier punto adicional $w$ completa una igualdad de parejas con los cinco elegidos, es decir,
$ w=x+y-z quad (x,y,z " pertenecen al quinteto y son distintos entre sí"). $
Hay treinta formas, diez parejas por tres elecciones del punto que se resta. Las tres formas nuevas son distintas. Basta estudiar $binom(30,3)=4060$ ternas. Al permutar los cinco índices quedan 47 representantes. El programa registra las imágenes por las 120 permutaciones y comprueba la cobertura. Tras trasladar el quinto punto a cero quedan cuatro parámetros.
== Regla para recorrer un núcleo
Los puntos son columnas de una matriz cuyas $d$ filas $r_i$ corresponden a parámetros libres. Toda comparación es una ecuación lineal en ellos. Para una fila no nula $e$ y un índice $i$ con $e_i!=0$, las filas
$ e_i r_j-e_j r_i quad (j!=i) $
parametrizan exactamente su núcleo. Dividir cada fila por su contenido y cambiar su signo conserva el espacio real. Cada paso baja la dimensión. En una recta basta una evaluación no nula. No se impone un máximo a los enteros del problema.

Cuando se exige que un quinteto inicial sea libre, una colisión idéntica en él descarta la rama. Si hay seis puntos con sumas de parejas formalmente distintas, solo se continúa en las igualdades entre sumas de dos parejas disjuntas en esos seis. Si los ocho puntos forman ya un cubo como identidad lineal, toda especialización con puntos distintos sigue siendo un cubo. Para reconocerlo se ordenan los códigos, se resta el menor y se ensayan como generadores los dos menores positivos y el tercero o cuarto positivo. Solo la suma de los dos primeros podría adelantarse al tercero.
== Aritmética de las comparaciones
Con $L$ el máximo módulo de las coordenadas, se codifica un vector como un entero en base $128L+1$. Toda igualdad probada usa a lo sumo 60 términos con signo. Incluso en la página 7 cada punto nuevo usa a lo sumo cinco términos y una relación sobre seis emplea a lo sumo treinta. Los dígitos de las diferencias quedan por debajo de media base en valor absoluto. La reducción sucesiva módulo la base recupera cada coordenada. El orden de los códigos elige representantes. Una identidad de cubo detectada así vale coordenada por coordenada.
#pagebreak()
= 4. Qué especializaciones hay que comprobar
En una familia que ha superado las pruebas de la página 3 calculamos con las formas como vectores. Se llama genérica a la situación en que solo coinciden las formas idénticas. La función #raw("stats") elige dos quintetos libres con totales distintos. Su existencia se comprueba durante el recorrido. Consideramos los cortes siguientes.

+ Toda colisión entre sumas de parejas disjuntas de un quinteto libre. Un quinteto ya dependiente sigue siéndolo. También se incluye la igualdad de los dos totales elegidos.
+ Para cada candidato de la unión de las dos listas, si falta en una lista, guardamos todas las ecuaciones que lo harían aparecer en ella. Si falta en otra de distinto total, hacemos lo mismo con esa segunda lista y guardamos la igualdad de esos dos totales.
+ Entre los candidatos que faltan en un único total distinto, se comparan sus parámetros obligados $z+s$. Se incluye cada igualdad que aún no sea idéntica.

Fuera de estos núcleos, cada valor común persiste. Un candidato con dos omisiones de totales diferentes conserva esas dos restricciones incompatibles. Otro con un solo total omitido sigue requiriendo su parámetro. Dos parámetros formalmente diferentes no se juntan. Las coincidencias entre valores solo pueden disminuir la cuenta de valores distintos. En consecuencia ni $|I|$ ni $M$ pueden aumentar fuera de los cortes. Dentro de cada núcleo se vuelve a calcular todo.
== Tamaño del recorrido
#tab((38%,15%,16%,16%,15%),[Familias por dimensión],[4],[3],[2],[1],
[Seis con parejas distintas],[1],[170],[6 722],[1 190],
[Ocho, orden inicial],[47],[2 089],[48 466],[13 523],
[Ocho, orden inverso],[47],[2 206],[58 072],[13 792])
En el primer orden, fuera de los cubos, se conservan 80 familias de dimensión dos y 32 listas de dimensión uno con $M>=5$. Las de dimensión dos tienen genéricamente $M=5$ y $|I|<=4$. Sus especializaciones excepcionales están incluidas en las rectas estudiadas. Los recuentos son de representaciones visitadas y pueden contener descripciones equivalentes.

El segundo recorrido cambia el orden de los representantes, el sexteto usado para cortar y las listas de referencia. Se conservan 93 familias y 34 listas. Las conclusiones de la página 5 coinciden. Los recorridos comparten código y razonamiento.
#pagebreak()
= 5. Cotas para ocho, nueve y diez
== Cinco excepciones fuera de los cubos
Salvo traslación, escala y reflexión, estas son las únicas listas no cúbicas de ocho puntos sin seis libres que dan $|I|>=5$ o $M>=6$ en la búsqueda. Las listas y sus valores pueden verificarse directamente con las 56 selecciones de cinco.
#tab((43%,41%,8%,8%),[$X$],[$I(X)$],[$|I|$],[$M$],
[$0,1,2,3,4,5,6,8$],[$9,10,11,12,13,14,15$],[7],[8],
[$0,1,2,3,4,5,7,8$],[$6,9,10,11,12,13,14$],[7],[8],
[$0,1,2,3,4,6,7,8$],[$10,11,12,13,14$],[5],[6],
[$0,1,3,4,5,7,8,11$],[$12,15,16,19,20$],[5],[6],
[$0,2,3,4,5,7,8,10$],[$9,12,14,15,17$],[5],[6])
== Dos quintetos bastan en un cubo
Trasladamos el mínimo a cero y orientamos las aristas para escribir $X$ como las ocho sumas distintas de subconjuntos de $0<a<b<c$. Sea $s=a+b+c$. El quinteto $T=\{0,a,b,c,s\}$ y su reflejado $s-T$ son libres. Entre los cuatro primeros puntos la única posible colisión exigiría $c=a+b$. La suma de $s$ con cualquier otro supera todas las parejas de esos cuatro.

Por la fórmula de la página 2, $D(T)$ contiene $s+X$. El resto está entre $0$, $s-u$ y $2s-2u$ con $u in \{a,b,c\}$. La segunda lista se obtiene reflejando la primera por $z mapsto 3s-z$. Un valor común exterior a $s+X$ solo puede satisfacer $2s-2u=s+2w$. Si $u!=w$, el tercer generador sería la suma de los otros dos. Por tanto $u=w$ y el valor es $3s/2$. En particular $|I|<=9$ y $I subset.eq [s,2s]$. Al deshacer la traslación, el intervalo es $[2l+h,l+2h]$ para extremos $l,h$.
== Añadir un punto
Nueve puntos contienen ocho asimétricos. Omitir el segundo o el tercero conserva ambos extremos y cambia la suma, incompatible con la simetría en los dos casos. Esos ocho no son un cubo. Si $M>=5$, el punto nuevo es una de las treinta formas sobre un quinteto libre. Se extienden todas las familias retenidas, manteniendo el quinteto inicial y repitiendo los cortes. Solo queda $0,dots,8$, con $I=\{10,dots,14\}$ y $M=6$. Sus nueve extensiones por el primer quinteto libre, reducidas a seis por traslación y reflexión, tienen $M<5$ o incumplen la condición de parejas. Luego $|I|<=5$ en nueve y $|I|<=4$ en diez.
#pagebreak()
= 6. De las intersecciones a los impares
== El límite de 31
La página 5 da todas las premisas de la proposición S2 del anexo. En particular, para ocho con al menos ocho valores comunes se tiene el intervalo requerido. Resumimos la deducción para identificar dónde se usan estos cálculos.

Si 32 impares positivos carecieran de siete disociados, se cambiarían sus signos al residuo 1 módulo cuatro. La nota S, pp. 5–9, elimina las clases de tamaño superior a doce en el ciclo de residuos $r,-3r,9r,5r$ módulo dieciséis. Los filtros restantes obligan al reparto $8+8+8+8$. El control numérico recorre 889 repartos ordenados con suma 32 y máximo doce. Para clases consecutivas $A,B$ se tiene $-B subset.eq I(A)$, pues para $y in B$ y un quinteto libre $T$ de $A$, la alternativa $y-x in D_4(T)$ solo podría cubrir cinco de los ocho puntos $x$ de la clase opuesta a $A$.

Los diámetros no aumentan alrededor del ciclo por la inclusión en el intervalo. Son iguales y se alcanzan los extremos. La suma de extremos se multiplica por $-3$ en cada paso. Al completar la vuelta se multiplicaría por $81$, luego es cero, imposible porque sus dos sumandos son 1 módulo cuatro. Así se obtiene $F(6)<=31$.
== El límite de 14
Supongamos ahora que quince impares positivos carecen de seis disociados. Tras el mismo cambio de signos, llamemos $A,B$ a las clases módulo ocho de residuos $r,5r$ con $a=|A|>=8$ y $b=|B|$. Las magnitudes siguen siendo distintas. Dentro de $A$ toda relación en seis puntos es equilibrada. Por S1, $a<=13$, luego $b>=2$.

Para cada quinteto libre $T$ de $A$ y cada $y in B$, la dependencia debe usar $y$. Representar $y$ sobre $T$ requiere grado $-3$ o $5$. Así
$ -y in D(T) quad "o" quad y=S(T), quad "y por tanto" quad -B subset.eq J_0(A). $
Para $a=10$ se necesitaría $M>=5$, ya excluido. Con $a=9$ se requiere una progresión. Con $a=8$ se necesita un cubo o una de las primeras dos filas de la página 5.

#key[Quedan tres tamaños grandes, $11,12,13$, y tres tipos de familias pequeñas. Los primeros se descartan por residuos. En las familias pequeñas hay que conservar la posición del origen, porque una traslación puede alterar las dependencias ordinarias.]
#pagebreak()
= 7. Exclusión de quince impares
== El caso de once a trece
Separamos $A$ como en S, p. 5, con lados $R,W$ de tamaños $i>=j$, residuos $u,u+m$ módulo $2m$ y $m>=8$ potencia de dos. Tenemos $i<=7$ y $j>=4$. Para una cuaterna libre $P$ de $R$ y $t in W$, el quinteto $P union \{t\}$ es libre. Las alternativas para $n=-y$ son
$ n in H_P, quad n in t+L(P), quad n=S(P)-t, quad n=-S(P)-t. $
Aquí $H_P=S(P)-P$ y $L(P)$ es el grado dos sobre $P$. Los residuos son $3u,3u+m,3u+m,-5u-m$. El último nunca es el segundo, porque $2m$ no divide $8u$. Para $m=8$ coincide con el primero y para $m>8$ queda fuera de ambos. Variando $t$, la última igualdad solo puede ocurrir una vez para $P$ fijo. Así el primer residuo exige $n in H_0(R)$ y el segundo exige $n-W subset.eq K^*(R)$, como en S.

En $7+4,7+5,7+6$ el primer conjunto es vacío y el segundo exigiría cuatro o más elementos en un conjunto de tamaño máximo tres. En $6+5$ y $6+6$ se aplica $H_0$ en ambos sentidos y se obtienen a lo sumo tres o cero elementos, respectivamente, menos que $b$.
== Cálculo con el origen fijo
Para el cubo usamos cuatro parámetros, la traslación y tres generadores. Para cada una de las otras listas usamos traslación y escala. El programa #raw("quince.py") comienza con un quinteto libre y las dieciséis posibles expresiones para $-y$. Si una candidatura falta en otro quinteto, se exploran tanto la pérdida de libertad de ese quinteto como la incorporación de la candidatura. Se incluye también la pérdida del quinteto inicial. Si se encuentra un sexteto con parejas distintas se aplica primero la reducción de la página 2.

Para cada selección restante de $b$ candidatos sin magnitudes repetidas se encuentra un sexteto formalmente disociado. Toda especialización válida debe anular una relación en él. Se exploran todos sus núcleos con soporte cuatro o seis y suma ponderada de residuos cero módulo ocho. Dos términos exigirían magnitudes iguales y un número impar de términos es imposible. En una recta basta la lista primitiva. Si la evaluación es impar, su multiplicador entero es impar y preserva las proporciones de residuos.

La búsqueda del cubo procesó 1, 77, 1 912 y 7 342 familias en dimensiones 4 a 1. Las otras tres familias dieron 34 rectas tras el filtro de residuos. En las rectas se descartaron 65 080 y 30 selecciones respectivamente, contando repeticiones. Con ello queda $F(5)<=14$.
#pagebreak()
= 8. Reducción de 25 positivos
== Cotas pequeñas que usa la búsqueda
Se tiene $F(3)<=4$. Orientamos los impares a 1 módulo cuatro. En cinco puntos hay dos cuaternas libres con totales distintos por S, p. 2. Una dependencia en cualquiera de ellas requeriría grado $plus.minus 4$, es decir, total cero. Alguna es disociada.

Para $G(3)<=6$ seguimos el argumento de emparejamientos de A. Si siete positivos no contienen cuatro disociados, tras normalizar hay cuatro impares $a<b<c<d$ y tres pares. En efecto, de cuatro positivos se eligen tres disociados, tomando los dos menores y un tercero distinto de su suma. Los tres pares deben formar una terna aditiva por la posibilidad de añadir un impar.

Para cada par $e$ unimos dos impares si suman $e$ o distan $e$. Cada triple contiene una arista por paridad. No hay triángulo. Dos diferencias $e$ en tres puntos obligan a una progresión de paso $e$, cuyas sumas de dos superan $e$, y solo una pareja podría sumar $e$. Debe haber dos aristas disjuntas, pues en caso contrario todas pasarían por un punto y el triple restante no tendría ninguna. Los cuatro impares cumplen $d=a+b+c$ o $d=b+c-a$ por dependencia. Para los emparejamientos $a b | c d$, $a c | b d$, $a d | b c$, las etiquetas posibles son respectivamente $(a+b,a+c,b+c)$ en el primer caso y $(b-a,c-a,b+c)$ en el segundo. Ninguna terna es aditiva.

También $F(4)<=7$. De ocho impares orientados, ocho en la misma clase módulo ocho dan cinco libres y por tanto disociados. Con seis o siete en la mayor, cada punto restante exigiría una suma de tres común, con signo cambiado, sobre las cuaternas libres de la mayor. Es imposible por S, p. 5. En $4+4$, si un lado $P$ fuese libre, el otro sería $P-S(P)$. Invirtiendo los papeles resulta $P=P+2S(P)$, imposible pues $S(P)$ es 4 módulo ocho.

En $5+3$ y $4+4$ con ambos lados de cuatro dependientes usamos #raw("ocho.py") de A. Cada selección de cinco necesita una relación de cuatro términos de grado cero o de módulo cuatro. Se enumeran las compatibles con los residuos $1,5$ tras dividir por el residuo inicial módulo ocho. En $4+4$ se imponen las dos simetrías ordenadas. Se elimina una ecuación por vez, se comprueban los residuos de las ecuaciones primitivas y se rechazan igualdades forzadas dentro de una clase. Las 3 941 y 3 449 llamadas distintas terminan sin una familia admisible.
#pagebreak()
= 9. El conjunto de los pares
Supongamos que 25 positivos distintos sin seis disociados tienen máximo común divisor uno. Hay al menos un impar. Por la página 7 hay al menos once pares, que escribimos como $2g A$, con $A$ primitivo. No hay cinco disociados en $A$. Fijemos once puntos $X subset.eq A$. Para cada cuaterna disociada $T$ de $X$, sea $R(T)$ el conjunto de las diferencias positivas de sumas de subconjuntos. Escribamos
$ K=inter.big_T R(T), quad U=union.big_T R(T). $
Existe tal cuaterna por la página 8. Todo elemento de $A$ pertenece a $K$, pues de otro modo podría añadirse a una cuaterna disociada. Así el máximo común divisor de $X$ divide todo $A$ y es uno. Además cada elemento de $K$ fuera de $X$ se puede añadir individualmente sin crear cinco disociados.

== Generación en cuatro parámetros
El conjunto $X$ tiene cinco a siete impares. Sus pares divididos por dos no contienen cuatro disociados y aplicamos $G(3)<=6$ y $F(4)<=7$. Existen cuatro impares disociados por $F(3)<=4$. Los tomamos como coordenadas. Cada elemento restante es una forma ternaria en ellos. Salvo signo, para los impares adicionales hay 16 formas de soporte tres y para los pares 20 de soporte dos o cuatro. Se comienza con los impares. Permutar y cambiar signos en los cuatro ejes deja 12 representantes para las elecciones de una, dos o tres formas impares.

El programa #raw("once.cpp") de J extiende por formas pares. Para cada selección de cinco que no tiene una dependencia idéntica se recorren las posibles relaciones de soporte al menos tres. Solo se usan ecuaciones compatibles con los cuatro parámetros impares. Se restringe al núcleo y se reinicia la búsqueda desde los impares. Así es lícito reutilizar un subespacio ya procesado. Se descartan colisiones, ceros y dependencias de los cuatro ejes. Las restricciones primitivas y sus diferencias primitivas deben tener suma par. En una recta se ensayan todas las extensiones numéricas por los pares admisibles.

Para las comprobaciones formales se eliminan los pivotes con denominador común y se usa base $5L+1$ si $L$ acota las coordenadas proyectadas. Las igualdades de cinco términos se detectan por reducción sucesiva módulo la base. Se obtienen 2 521 listas directas y, tras cambios invertibles de base, 79 familias de dos parámetros y cuatro de tres. Para reducir duplicados se ordenan las columnas salvo signo. En dimensión dos se toman determinantes frente a dos columnas independientes. En dimensión tres se usan como filas los productos vectoriales de las parejas de una base. Son cambios invertibles y el divisor común se absorbe en la escala.
#pagebreak()
= 10. Parejas mixtas y cierre
Para impares $x>y$ una dependencia con $2g T$ utiliza a ambos por paridad. Por ello $p=(x-y)/(2g)$ o $q=(x+y)/(2g)$ está en $R(T)$ para cada $T$. Si $g>1$ todos los impares coinciden salvo signo módulo $2g$. El residuo orientado es coprimo con $2g$ por normalización. Las sumas orientadas son imposibles y las distancias divididas por $2g$ pertenecen a $K$.
== Las familias genéricas
#raw("familias.py") calcula $R(T)$ con vectores explícitos salvo signo. Se comprueba $K=X$ formalmente. Se cortan los ceros y coincidencias salvo signo de $U$. Fuera de ellos no cambian las cuaternas disociadas ni las pertenencias. Como $K=X$, no hay extensión a doce y se necesitarían catorce impares. Tampoco cabe $g>1$ por las trece distancias desde el mínimo.

Con $g=1$ cada $k in K$ explica a lo sumo un vecino del máximo impar $x$, de valor $|x-2k|$. Se requieren dos vecinos adicionales procedentes de parejas mixtas $p,q in U$ fuera de $K$ cuyas omisiones en las listas $R(T)$ sean disjuntas. Como se desconocen los signos, $p+q$ y $p-q$ dan, salvo signo, el máximo y el vecino en cualquier orden. Se cortan los ceros y coincidencias de los máximos posibles. Un máximo repetido igual a $2k$ es imposible por paridad.

No queda máximo formal repetido en dimensión tres. Sus cortes originan, junto con las anteriores, 139 familias de dos parámetros. Para los 70 máximos repetidos se reúnen los vecinos mixtos y $x plus.minus 2k$ salvo signo. Para cada pareja se prueban sus dos semisumas con signos y se añaden las rectas donde alguna pueda entrar en $U$ por especialización. Fuera de ellas ningún grafo de compatibilidad tiene trece vecinos mutuamente compatibles.
== Casos numéricos
La unión de las rectas y las listas directas reproduce las 18 276 listas de J. Se ensayan las extensiones por $K$ y se obtienen 29 listas de doce, una de trece y ninguna de catorce. El programa #raw("cierre.cpp") aplica la prueba de parejas a cada tamaño. La página siguiente detalla sus límites. Quedan 404 entradas tras probar los impares solos. Cada una tiene un sexteto con 64 sumas distintas, comprobado por máscaras. Se excluyen los 25. El conjunto $ \{1,dots,21,24,25,27\} $ tiene 24 puntos sin seis disociados, comprobado por recorrido exhaustivo. Así $G(5)=24$. $square$
#pagebreak()
= 11. Límites numéricos y auditoría
== Por qué basta una búsqueda finita
Sea $L$ la suma de los cuatro mayores elementos de la lista par normalizada $A$, de tamaño $n=11,12,13$. Para $g=1$ y máximo impar $x>=2L$, cada semisuma con él excede $L$. Así las $24-n$ semidiferencias distintas están en $K$. Si $|K|<24-n$ basta buscar $x<2L$. En otro caso basta $x<4L$ más la rama de traslaciones. En efecto, para $x>=4L$ todos los vecinos son al menos $x-2L$ y todas las semisumas exceden $L$.

En esa rama y en la de $g>1$, trasladamos al mínimo tras orientar y dividir por $2g$. Quedan conjuntos $Z$ con mínimo cero y distancias en $K$. Los impares originales escalados son $t+Z$ con denominador reducido de $t$ igual a $2g$. Para cada lista se obtienen seis formas en $A union (t+Z)$ cuyas sumas son formalmente distintas. Se codifica el coeficiente de $t$ en base mayor que seis veces el máximo de $A union Z$. Una dependencia exige una raíz de alguna de las diferencias, y se ensayan todas las de denominador par sin repetir magnitudes.
#tab((16%,20%,19%,21%,24%),[Pares],[Listas],[Grupos en intervalo],[Raíces admitidas],[Casos con testigo final],[11],[18 276],[13 450],[260],[51],[12],[29],[2 635],[16],[330],[13],[1],[38],[0],[23])
== Qué se puede comprobar
El paquete incluye la nota S completa y los programas usados. Desde la carpeta extraída se ejecuta #raw("bash comprobar.sh"). El archivo #raw("Cierre.lean") comprueba el argumento de los dos quintetos del cubo dadas las alternativas algebraicas, y el paso aritmético final. En S se comprueban en Lean las tablas y los filtros allí especificados. El análisis de los cortes, su traducción a programas y las deducciones para conjuntos arbitrarios siguen sujetos a revisión matemática.

#text(size:11pt)[*Procedencia.* Se retoman las notas A, J y Q y la reducción S2 de la #link("https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0")[versión pública v0.3.0]. De A procede el argumento de emparejamientos y el cálculo para ocho impares. De J proceden el recorrido de once y los cambios de base. De Q se reutilizan las extensiones y los testigos. La nota S recoge el antecedente del #link("https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen")[lema de siete de Plasma AI]. La presente nota agrupa las intersecciones ordinarias y ampliadas y vuelve a comprobar las especializaciones de J con vectores explícitos.]
