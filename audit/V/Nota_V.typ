#set document(title: "Nueve disociados entre 512 números reales",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA V
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.2pt,lang:"es",fill:ink)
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
#text(size:22pt,weight:"bold")[Nueve disociados entre 512 números reales]
#v(6pt)
#text(size:14pt,fill:accent)[La cota de 135 y el caso finito de Erdős 963]
== 1. Alcance de la propuesta
Un conjunto es _disociado_ si sus subconjuntos, incluido el vacío, tienen sumas distintas. Equivale a que ninguna relación no trivial con coeficientes en $\{-1,0,1\}$ se anule. Sean $F(k)$ y $G(k)$ los máximos tamaños de conjuntos sin $k+1$ disociados, entre impares positivos y entre enteros positivos, respectivamente.
#key[*Proposición V.* A partir de los lemas de S, T y U descritos en la página 2 y de los cálculos finitos adjuntos se propone $F(8)<=135$. Combinando con los resultados propuestos en T y U se obtiene $G(8)<=255$. Por tanto, entre 512 reales distintos habría nueve cuyas 512 sumas de subconjuntos son distintas.]

Para ver la conexión, se eliminan el cero y las repeticiones de valor absoluto. Quedan al menos 256 magnitudes. Cambiar signos preserva la disociación. Se pueden modelar las magnitudes por enteros positivos distintos conservando todas las relaciones ternarias. En efecto, en una base racional de su espacio generado, multiplicamos todas las coordenadas por un denominador común. Evaluamos ahora los vectores enteros en los valores de la base multiplicados por un mismo factor grande y redondeados. Las relaciones nulas persisten y las demás conservan su signo por finitud y error acotado.

Dividiendo por la potencia común de dos queda algún impar. Puede añadirse a toda selección disociada de pares. Se divide la parte par por dos y se repite. De ahí
$ G(8)<=F(8)+F(7)+G(6)<=135+65+55=255. $
Una familia sin nueve disociados tendría hasta $2 dot 255+1=511$ reales. Para $512<=n<=1023$ bastaría tomar 512 de ellos.
== Estado de la revisión
La propuesta requiere auditar las reducciones escritas y los programas de las cuatro notas. La coincidencia de dos recuentos verifica el cálculo con las reglas indicadas. La prueba de que esas reglas son necesarias se desarrolla en el texto. Quedan pendientes la revisión independiente y la formalización integral.

#text(size:10.5pt,fill:gray)[Proyecto NoelSilva · Borrador para revisión. El responsable dio instrucciones. La IA realizó el trabajo matemático, los programas y la redacción. No se afirma prioridad ni se resuelve la conjetura general.]
#pagebreak()
= 2. Premisas y método de cálculo
Escribimos $D_j(T)$ para los valores de las combinaciones ternarias de grado $j$, es decir, con suma de coeficientes $j$. Sea $S(T)$ el total de los elementos de $T$. Una selección es _libre_ cuando no hay relación no trivial de grado cero. Es suficiente comparar sumas de subconjuntos del mismo tamaño.

En la _división efectiva_ de un conjunto de enteros, $m$ es la mayor potencia de dos que divide todas las diferencias. Los lados no vacíos tienen residuos $beta,beta+m$ módulo $2m$. Se puede añadir un punto del otro lado a una selección libre, pues una relación de grado cero que lo usara daría $m$ módulo $2m$. Para representar un número en grado $j$ sobre esa selección ampliada, el residuo es $j beta$ si se omite el nuevo punto y $j beta+m$ si se usa.
== Qué resultados se toman de los anexos
+ S, pp. 2–5, y U, p. 4, dan cuatro, cinco, seis y siete libres a partir de 5, 8, 14 y 23 puntos, respectivamente. La división da ocho y nueve libres a partir de 45 y 89. Trece sin seis libres son una progresión. Usamos también los lemas de S de las pp. 2 y 5 sobre cuaternas libres y el hexágono.
+ Para un conjunto sin seis libres, $I_5$ denota la intersección de $D_3(Q)$ sobre sus quintetos libres. T, pp. 2–5, y U, p. 5, dan los límites $9,5,4,0,0,0$ en tamaños de 8 a 13. Desde nueve la intersección de $D_4(Q)$ es vacía por S.
+ De U se usan también las familias de once y doce, los controles de la página 5 y el argumento de grado cinco de su página 8. Para la consecuencia en reales se requieren las cotas completas de T y U.
== Interpolación
Si $P$ rectas de suma y $Q$ de diferencia cubren una rejilla no vacía, la suma de los tamaños es a lo sumo $P+Q+2$. Se reduce en uno si $(1+t)^P(1-t)^Q$ no tiene coeficientes nulos. En efecto, al multiplicar las ecuaciones se obtiene un polinomio nulo en la rejilla. Se anula cualquier coeficiente de grado máximo con exponentes menores que los tamaños de los ejes, por interpolación en cada variable. Dos coeficientes consecutivos no pueden anularse, por la identidad $(1-t^2)f'=(P-Q-(P+Q)t)f$. La misma interpolación vale en tres variables.
#pagebreak()
= 3. Intersecciones y fallos de representación
En $X$ sin siete libres escribimos $F,W$ para sus lados, con tamaños $f,w<=13$. Sea $Q$ un quinteto libre en $F$, $t in W$ y $T=Q union\{t\}$. Llamemos $A_Q=D_2(Q)$, $B_Q=D_4(Q)$ y $C_Q=D_3(Q)$, de tamaños máximos 30, 5 y 15. Al separar el coeficiente de $t$,
$ D_3(T)=C_Q union (t+A_Q) union (-t+B_Q), $
$ D_4(T)=B_Q union (t+C_Q) union \{S(Q)-t\}. $
En cada igualdad el primer grupo tiene residuo distinto de los otros dos.
== Control reforzado para once a trece
Consideremos puntos $p$ que para todo $T$ cumplen
$ -p in D_3(T) quad "o" quad p-H subset.eq D_4(T), quad |H|=h>=9. $
La primera opción es la directa. Para $f>=11$ se repiten los controles de U sobre sus listas corregidas. Dos filas son incompatibles si $|C_Q inter C_R|<7$. Cubrir filas con $k$ puntos significa que cada $B_Q$ contiene alguno de ellos.
+ En el residuo propio se requiere $-p in C_Q$. Para las filas de fallo, si una diferencia de $p-H$ está en el residuo fijo de $B_Q$, cubre todas esas filas. En otro caso, fijado $t$, los mismos nueve objetivos están en $C_Q$ salvo una pérdida por fila. Cualquier par comparte al menos siete. Ambas vías están excluidas por U, también para un residuo exterior sin ninguna directa.
+ En el otro residuo, fijemos $s=-p-t$ y $l=-p+t$. Para las filas con $s ∉ A_Q$, puede usarse $l in B_Q$. Si hay una diferencia fija, junto con $l$ basta para cubrir esas filas. Sin ella, $l$ pertenece a $B_Q union B_R$ en cada par incompatible. Se ensaya cada $s$ de la unión y un símbolo exterior, siempre rechazado este último.
#tab((25%,25%,25%,25%),[$f$],[11],[12],[13],[Máximo de $s$],[15],[11],[5],[Solo directas],[11],[7],[3])
La fila final exige que $l$ cubra todas las omisiones. El programa #raw("filtro.py") calcula ambas filas. Con $b>0$ puntos $p$ y $w$ valores de $t$ hay al menos $b+w-1$ valores de $s$ por la desigualdad elemental de sumas.
#pagebreak()
= 4. El reparto de diez y siete
Tomemos $f=10$, $w=7$. Para un conjunto de valores $n$ del segundo residuo exigimos $n in D_3(Q union\{u\})$ para todo $u in W$. Bastan los quintetos $Q=P union\{t\}$ siguientes. Dividimos $F$ en $R,J$ de tamaños $i>=j$, con $i<=7$. Sean $P$ cuatro libres de $R$ y $t in J$. Denotamos la separación de $X$ por $m$, la de $F$ por $k>=2m$ y el residuo de $R$ por $beta$ módulo $2k$.
#key[Probaremos que hay a lo sumo 16 valores $n$. Usamos $s=n-u$, $l=n+u$ y las listas $L(P)=D_2(P)$, $H(P)=D_3(P)$, $E(P)=D_1(P)$ de tamaños a lo sumo 10, 4 y 16.]

La directa requiere $s in D_2(Q)$ o $l in D_4(Q)$. Como $l-s=2u$ y $2(u-beta)$ no es divisible por $2k$, se tienen estas posibilidades por residuo de $s$.
#tab((24%,76%),[Residuo],[Alternativas para cada $P,t$],
[$2beta$],[$s in L(P)$ o $l-t in H(P)$],
[$2beta+k$],[$s-t in E(P)$, $s+t in H(P)$ o $l=S(P)$])
Un residuo exterior exigiría $l in D_4(Q)$ siempre. Al omitir $t$ se necesitan idénticos totales $S(P)$, imposibles por S. Al usarlo se necesitan $j$ ternas comunes. Desde seis en $R$ no hay ninguna y en cinco no bastan para $j=5$.
== Dos cálculos pequeños
En cinco sin cinco libres, $|inter.big_P L(P)|<=7$. En seis sin cinco libres, a lo sumo seis valores faltan en $L(P)$ únicamente para cuaternas de un mismo total, incluidos los valores comunes. Si el primer recuento supera cinco o el segundo supera tres, existe $P$ con $|E(P)|<=13$.

El programa #raw("chicos.py") comprueba estas dos cotas. Se toman cuatro libres como $0,a,b,c$. El quinto requiere una igualdad de parejas y tras permutar y trasladar es $a+b$. El sexto es una de las formas $x+y-z$ de la referencia. Se comparan los puntos, los totales de cuatro y los valores de $E$ y los de $L$, que incluyen las parejas. Cada igualdad nueva es un plano por el origen. Se comprueban el caso genérico, cada plano fuera de los demás y las rectas de intersección. Para evitar $N$ planos basta probar $2N+1$ vectores $(1,t,t^2)$ o su producto vectorial con la normal en un plano dado. Cada comparación restante excluye a lo sumo dos parámetros. Quedan 438 y 7 173 evaluaciones admisibles.
#pagebreak()
= 5. Cómo se obtiene el límite de 16
== Repartos de cinco y cinco o seis y cuatro
En el primer residuo de la página 4, cuando $j=5$ se obliga a $s in L(P)$ para todo $P$. Si $j=4$, fallar en $P$ exige $l-J=H(P)$. El total de $H(P)$ es $3S(P)$, de modo que todas las ausencias tienen el mismo total. De ahí las cotas 7 y 6.

Para el segundo residuo fijamos $P$ minimizando $|E(P)|$. Fuera de la recta $l=S(P)$, los valores de $s$ forman con $J$ una rejilla $(16,4)$ sin coeficientes nulos. Son a lo sumo $21-j$. Si $|E(P)|<=13$, la rejilla $(13,4)$ da $19-j$. Para $j=5$ resultan a lo sumo $max(5+16,7+14)=21$ valores entre ambos residuos. Para $j=4$ bastan $max(3+17,6+15)=21$.

Así bastan 21 rectas de $s$ y una de $l$. Si hubiera 17 valores $n$, la rejilla de 17 por 7 exigiría un coeficiente cero en el índice 6 de $(1+t)^21(1-t)$, que solo se anula en 11.
== Reparto de siete y tres
Por S, $R$ es, tras trasladar, $\{0,plus.minus a,plus.minus b,plus.minus(a+b)\}$ con $0<a<b$. En el primer residuo tomamos $P=\{-a-b,-b,-a,a\}$ y su reflejo. La intersección de sus $L$ mide a lo sumo tres por S. Fuera de ella, para una de esas cuaternas $l-J subset.eq H(P)$. Por cada una hay a lo sumo un $l$. Dos traslaciones darían tres parejas de la misma diferencia en cuatro libres. Esto exigiría una progresión de cuatro, que no es libre.

Para el segundo residuo se toma $P=\{-a-b,-b,0,b\}$. Es libre y $|E(P)|<=13$, al expandir los puntos y las formas $x+y-z$. La rejilla $(13,4)$ da hasta $19-3=16$ valores de $s$ salvo $l=S(P)$. En total bastan 19 rectas de $s$ y tres de $l$. Una rejilla de 17 por 7 es imposible porque el coeficiente de índice 6 de $(1+t)^19(1-t)^3$ tampoco se anula.

#key[En consecuencia, con directas en todo sexteto de prueba para $10+7$, el residuo propio del lado de diez admite a lo sumo cuatro valores por T, y el otro hasta 16. Si los puntos representados ocupan dos residuos y carecen de siete libres, cada lado mide hasta trece. En ese caso bastan $4+13=17$.]
El límite común para las directas sin restricciones adicionales será 20. Así se evita contar los pares excepcionales del argumento anterior de la nota N.
#pagebreak()
= 6. Tablas para seis y siete libres
Sea $K_j(n)$ una cota de la intersección de $D_j$ sobre los sextetos libres de $n$ puntos sin siete libres. Basta usar quintetos libres de un lado más un punto del otro para $n>=15$. Usamos los dos sentidos cuando ambos lados tienen al menos ocho.
#tab((19%,9%,9%,9%,9%,9%,9%,9%,9%,9%),[$n$],[14],[15],[16],[17],[18],[19],[20],[21],[22],
[$K_3$],[50],[39],[33],[20],[13],[9],[8],[2],[0],
[$K_4$],[21],[16],[12],[11],[5],[0],[0],[0],[0])
En 14 basta contar las expresiones. Sea ahora $f>=w$. Para $K_4$, el residuo propio de un lado de al menos ocho puntos aporta a lo sumo cinco valores y desde nueve ninguno. Si $w<=7$, el otro aporta hasta $18-w$ por la rejilla $(15,1)$ de la página 3. Cuando $f>=11$ no aporta nada, pues fijar $t$ exigiría pertenecer a $C_Q$ salvo un total, contra U, p. 5. Así se obtiene la segunda fila.

Para $K_3$ se suman los dos límites de $I_5$ si $w>=8$. Si $f>=11$ se impone además la última fila de la página 3, restando $w-1$ y truncando en cero. Para 17 solo falta $10+7$, ya tratado. En 15 y $f<=10$ basta sumar al límite de $I_5(F)$ el valor $37-w$ de la rejilla $(30,5)$ sobre $n-u,n+u$ de la página 4, usando ahora $n$ como valor representado.
== La fila de dieciséis
En $9+7$ y $10+6$ se repite la página 4 con $j>=2$ o $j>=3$, respectivamente. El residuo exterior está excluido por S. Para una sola cuaterna $P$, en el primero bastan diez valores de $s$ y $max(0,5-j)$ de $l$ por la inclusión $l-J subset.eq H(P)$. En el segundo bastan $21-j$ de $s$ y uno de $l$. Sumando el límite propio y aplicando la rejilla se obtiene, para $j<=5$,
$ |I_5(F)|+39-2j-w<=33. $
== Siete libres en un conjunto sin ocho libres
En tamaño $a>=27$, para cada división $u>=v$ con $u<=22$ se suman los límites $K_4$ de ambos lados y se maximiza para obtener $J(a)$. Si $v<14$ se usa $57-v$ por la rejilla $(50,6)$ al añadir un punto del lado corto. Para $a>=36$ definimos $I(a)$ análogamente con $K_3$. Cada suma vale porque el residuo propio obliga a omitir el punto añadido.
#pagebreak()
= 7. El comienzo del ciclo
Supongamos que hay 136 impares positivos distintos sin nueve disociados. Cambiamos signos para llevarlos a 1 módulo cuatro. Sean $A,B,C,D$ las clases $r,-3r,9r,5r$ módulo 16, con tamaños $a,b,c,d$. La rotación es arbitraria. Hasta nueve puntos de una clase solo admiten relaciones de grado cero.
#key[Cada clase mide hasta 88 por ausencia de nueve libres. Sus lados miden hasta 44. Si $A$ contiene ocho libres, un punto de $B,C,D$ exige, respectivamente, grado $-3,-7,5$ en ellos. Esto se sigue dividiendo los residuos por $r$ módulo 16. Así $c<=8$ si $a>=45$, y si $c>=9$ los lados de $A$ miden hasta 22.]
Dividamos $A$ en lados $U,V$ de tamaños $u>=v$. Para $a>=46$, con siete libres $T$ de $U$ y cada $y in V$, un punto $q in C$ exige que $-q$ sea $S(T)$ o una suma de seis puntos de $T$ más $y$. Así $c<=1+max(0,8-v)<=max(1,53-a)$. Para $a>=53$ hay $v>=9$ y $u>=27$. Dos totales distintos de siete libres en $U$ se obtienen variando el séptimo punto en su división, cuyos lados miden hasta 22. Luego $c=0$.
Para $a>=80$ ambos lados miden al menos 36. El grado $-3$ para $B$ y la separación por residuos dan $b<=I(u)+I(v)$, maximizando sobre las divisiones posibles.
== Grado cinco sobre siete libres
En un conjunto de $u>=27$ sin ocho libres, sean los tamaños internos $f>=w$ con $f<=22$. Se toman seis libres $E$ del lado mayor y un punto $t$ del menor. La contribución propia a la intersección de grado cinco es a lo sumo $B(f)$, donde $B(14)=6$ y $B(f)=max(0,19-f)$ para $f>=15$, por U, p. 8. La otra es a lo sumo $B(w)$ si $w>=14$ y $24-w$ en caso contrario por la rejilla $(21,1)$ sobre $z-t in D_4(E)$ o $z+t=S(E)$.
Con $f>=19$ el argumento de U, p. 8, limita el total a $max(0,18-w)$. Así siempre se tiene una cota $44-u$, pues si $f<=18$ cada lado con su aporte suma a lo sumo 20 o, para el corto, 24. La página siguiente precisa un ajuste y cómo se usa esta información.
#pagebreak()
= 8. La clase precedente cuando a ≥ 54
== Un ajuste al grado cinco de la página 7
Si $f>=17$ y $w>=13$, el segundo aporte es cero. En efecto, dividamos el lado de tamaño $f$ en $g>=j$ con $g<=13$, $j>=4$. Escribamos $E=Q union\{b\}$ con cinco libres del lado de $g$ y $b$ variable en el de $j$. Para $s=z-t$, $l=z+t$, se exige
$ s in B_Q, quad s-b in C_Q, quad s+b=S(Q) quad "o" quad l-b=S(Q). $
La primera opción, por su residuo y variando $b$, exigiría pertenencia a todos los $B_Q$, imposible desde nueve. Si $g>=11$, fijar $b,t$ exige $s-b in C_Q$ salvo dos totales, excluido por U. Si $g<=10$, tenemos $j>=7$. Fijando $Q$ se obtiene sobre $s,b$ una rejilla $(15,2)$ porque $l=2z-s$. Pero $w+j>=20$ supera 18.
== Cálculo del límite para d
Volvemos a $A=U union V$, $u>=v$, $u<=44$. Ahora $u>=27$. Cada punto $z in D$ debe tener grado cinco sobre siete libres $T$ de $U$ más un $y in V$. El primer aporte se acota como en la página 7 con el ajuste anterior. Para el segundo se exige $s=z-y in D_4(T)$ o $l=z+y in D_6(T)$. Hay hasta $86-v$ valores por la rejilla $(77,7)$.

Si $w>=7$, escribimos $T=E union\{t\}$ como antes. Sean $m$ la separación de $A$, $k>=2m$ la de $U$ y $beta$ el residuo del lado de $f$ módulo $2k$. Con $s equiv 4beta$ se fuerza $s in D_4(E)$ para todo $E$. En efecto, $l=S(E)$ es imposible porque $2(y-beta)$ no es divisible por $2k$, y $l-t in D_5(E)$ cubre solo seis $t$. En los demás casos fijamos $E$. Salvo $l=S(E)$, deben servir $s-t in D_3(E)$ o $s+t in D_5(E)$ para todo $t$, pues su residuo excluye $l-t in D_5(E)$ y esta última opción sola no basta. La rejilla $(50,6)$ da $57-w$ posibilidades. Sumadas a $K_4(f)$ y una recta de $l$, acotan el segundo aporte por $max(0,60+K_4(f)-w-v)$.

Desde $v=23$ se aplica también el límite de 28 expresiones de grado cinco sobre siete libres en $V$. Desde 27 sirve $44-v$. Para 26 bastan 22. Si hay seis libres en un lado de $V$, basta $6+24-q$ con $q$ el tamaño del otro, usando $B(26-q)$ en vez de seis si $q<8$. Si no, ambas progresiones de trece dan tipos $5+2$ y $2+5$ por U, p. 7. Cada residuo exige en uno de los tipos restar del total una pareja cruzada, con solo diez opciones. Se maximiza la suma de aportes sobre $u,v,f,w$.
#pagebreak()
= 9. Ocho residuos y una prueba local
Ordenamos los residuos módulo 32 por $(-3)^i alpha$, comenzando en cualquiera de los ocho. Sus tamaños son
$ x,y,z,t,v=a-x,e=b-y,h=c-z,d-t. $
Llamamos $X,Y,Z,V,H$ a los grupos de tamaños $x,y,z,v,h$. Aquí $V$ es la otra mitad de $A$ módulo 32. Si ambas mitades están ocupadas, esta es la división efectiva. Multiplicamos los residuos por el inverso de $alpha$ al comprobarlos.

En lo que sigue $c>=9$, $v>=7$ y $p in Y$. Para seis libres $T$ de $X$ y $u in V$, los siete de $E=T union \{u\}$ son libres. Al añadir $p$ y $q in C$, la relación obligada da por reducción módulo 16
$ -p in D_3(E), quad q=-S(E), quad p-q in D_4(E) quad "o" quad p+q in D_6(E). $
La directa, primera opción, exige $-p in D_3(T)$ por reducción módulo 32. Si falla, falla para todo $u$.
== Los h puntos fijos
Para $q in H$ el total negativo no cabe y la última opción solo cubre seis $u$. Por tanto $p-H subset.eq D_4(T)$. Cuando $h>=22$, necesariamente $y<=K_3(x)$ para $x>=14$.

Para $x>=18$ y $h>=9$, si un lado de $X$ mide al menos once, se aplica la página 3. Con $11+11$ se excluyen los dos residuos propios. Con los demás repartos el límite es $max(0,L_f+1-w)$ para $f>=11$, con $L_f=15,11,5$ respectivamente. Si los lados miden de ocho a diez y $h>=34-x$, cada quinteto libre $Q$ de uno tiene alguna directa al variar el punto del otro. En caso contrario, aparte de cinco diferencias fijas de $B_Q$, el resto usa una rejilla $(15,1)$ y $h+w<=23$, imposible pues $w>=x-10$. Se suman los límites propios $I_5$.
#tab((30%,14%,14%,14%,14%,14%),[$x$],[18],[19],[20],[21],[22],
[Mínimo de $h$],[16],[15],[14],[9],[9],
[Cota de $y$],[13],[10],[10],[6],[2])
== Los z puntos variables
Para $q in Z$ y $s=p-q-u$, $l=p-q+u$, un fallo exige para cada pareja
$ s in D_3(T), quad s=p+S(T), quad l in D_5(T) quad "o" quad p+q=S(T). $
Se trata de las alternativas de arriba al extraer $u$ y reducir módulo 32.
#pagebreak()
= 10. Rejillas en dos y tres variables
== Dos variables cuando x ≥ 15, v ≥ 8, z ≥ 14 y v + z ≥ 50
En la división de $X$ tomamos $T=Q union \{t\}$ con cinco libres del lado de residuo $beta$ y un punto del otro, de residuo $beta+k$ módulo $2k$, $k>=32$. Si falla la directa, quitamos de $Z$ a lo sumo un $q$ tal que $p+q=S(T)$. Sea $Z'$ el resto. Se exige $s equiv 3beta$ módulo $k$ en toda la rejilla $Z' times V$. En efecto, hay a lo sumo siete excepciones por fila y columna por $l in D_5(T)$ y $s=p+S(T)$. Dos puntos del eje corto comparten un vecino sin excepción, así que ese eje es constante módulo $k$. Cada punto del largo tiene un vecino válido.

Separamos ambos ejes módulo $2k$. Si $s equiv 3beta$, hay hasta 15 opciones de $C_Q$ y un total. No cabe $l=S(Q)$ porque $l-s=2u$ y $u-beta$ es 16 módulo 32. Quedan cinco diferencias. En el otro residuo se admiten hasta 35 opciones de $D_3(T)$ que usan $t$ y un total. Solo $l=S(Q)$ puede servir como diferencia. Las rejillas $(16,5)$ y $(36,1)$ dan límites 22 y 39.

Si ambos ejes se dividen, los dos bloques del primer tipo dan hasta 44 puntos en total. Si solo se divide $V$, el otro bloque añade hasta trece al límite de 22, pues $V$ carece de siete libres. Si solo se divide $Z'$, añade hasta 22 porque $C$ carece de ocho libres cuando $a>=9$. Si no hay división bastan 39. Incluso reponiendo el punto retirado no se llega a 50. Así $y<=K_3(x)$.
== Tres variables cuando ambos lados de X miden al menos ocho
Supongamos $z>=3$, $v+z>=33$ y que $v>=17$ o $Z$ carece de siete libres. Fijemos $Q$ y supongamos que falla la directa para todo $t$ del otro lado $W$. Cuando $s$ no es $3beta$ módulo $k$, salvo $l=S(Q)$ solo caben un $t$ del total negativo, cinco de $l-t in B_Q$ y uno de $p+q=S(Q)+t$. Como $|W|>=8$, esto impone $l=S(Q)$. Es una excepción por fila y columna. Por vecinos comunes hay alineación completa como antes.

Cuando $s equiv 3beta$ módulo $2k$, no cabe $l=S(Q)$ y las mismas siete excepciones obligan a $s in C_Q$. Cada bloque de ese tipo tiene suma de tamaños hasta 16. Dos bloques dan 32. Si solo $V$ se divide, bastan $16+13$. Si solo $Z$ se divide, o bien $v>=17$ ya lo impide, o bien se aplica $16+13$. Solo puede quedar el segundo tipo en toda la rejilla.
#pagebreak()
= 11. El polinomio y el caso de diecisiete
== Una contradicción en grado 38
En el segundo tipo las alternativas de la página 9 son
$ s-t in A_Q, quad s+t in B_Q, quad s=p+S(Q)+t, $
$ l=S(Q) quad "o" quad p+q=S(Q)+t. $
Multiplicamos las ecuaciones de los $30+5+1+1+1$ planos, completando con factores repetidos si hace falta. El producto se anula en $Z times V times W$. Su parte de grado máximo es, salvo signo,
$ (q+u+t)^31 (q+u-t)^5 (q-u)(q-t). $
Para $i=1,dots,32$ el coeficiente de $q^(i-1)u^(32-i)t^7$ es distinto de cero. El archivo #raw("algebra.py") lo verifica por multiplicación y por expansión binomial. Podemos elegir $i<=z$ con $33-i<=v$, en contradicción con la interpolación. Por tanto cada quinteto tiene alguna directa. Para cada $p$ el residuo determina en cuál de los lados se omite el sexto punto. Se suman las dos cotas de $I_5$. Cuando $x>=21$ ambos lados tienen al menos ocho puntos y se obtiene $y<=9$. Si $h>0$, $Z$ carece de siete libres porque $C$ no tiene ocho libres.
== La restricción adicional para x = 17
Mantenemos $c>=9,v>=7$. Suponemos $x=17$, $d>=9$, $e>0$ y una de las condiciones $h>=22$ o bien $h>=18$ con $z>0$. Como $d>=9$ y $e>0$, $Y$ carece de siete libres. Un lado de $X$ de once o más da hasta doce valores por la página 3. En $9+8$, incluso $h=17$ fuerza alguna directa en cada sentido por la rejilla de la página 9, dando hasta catorce.

En $10+7$ el aporte propio del lado de diez es hasta cuatro, pues $h+7>23$. Para el otro basta obtener directas en los sextetos de la página 4. Desde $h=22$ es inmediato. Si $h>=18$ y $z>0$, $H$ carece de siete libres. Un fallo implicaría $p-H subset.eq D_4(Q union\{u\})$. Las capacidades por residuo son 5 y 16. Si se usan ambos, cada lado mide hasta trece. Solo cabe $5+13$.

En los trece, el bloque variable está en $u+C_Q$ salvo un valor. Con $Q=P union\{t\}$, $C_Q$ se divide en hasta cuatro y once valores por presencia de $t$. Si los trece ocupan una sola clase en esta división, caben doce. Si se separan antes, un lado mide a lo sumo uno. Si se separan aquí, un lado mide a lo sumo cinco. Todo contradice el reparto $7+6$ de trece sin seis libres. La página 5 da entonces $y<=18$.
#pagebreak()
= 12. Una clase concentrada módulo 32
Supongamos $x=a$. Incluso con $c<=8$, si $a>=45$ hay ocho libres y todo $p in B$ tiene grado $-3$ sobre ellos, luego $e=0$. En lo restante suponemos $c>=9$.
== Las dos mitades de B
Si $a>=23$ y $e>0$, un $p$ de la otra mitad tiene residuo $13alpha$. Sobre siete libres $E$ de $A$ no tiene directa. Para $q in H$ solo caben $q=-S(E)$ o $p+q in D_6(E)$, así que $h<=8$. Para $q in Z$ solo cabe $p-q in D_4(E)$. Si $a>=27$ y $z>0$, la desigualdad de diferencias da $e+z<=J(a)+1$.

Si $a>=30$ la división efectiva de $A$ tiene lado mayor de al menos quince y menor de al menos ocho. Se varía el séptimo punto junto a seis libres $T$ del mayor. Las seis opciones variables y un total negativo no bastan para ocho puntos. Se requiere $p+q=S(T)$ para todo $q in H$, luego $h<=1$.

Para $p in Y$ y $a>=36$, los dos lados efectivos miden al menos catorce. Si la directa falla para seis libres $T$ de un lado más todo punto del otro, cada $q in Z$ exige $p+q=S(T)$ por la misma variación. Con $z>=2$ se obtiene $y<=I(a)$ por el residuo propio.
== Si a ≥ 41 y h ≥ 34, entonces y ≤ 18
Los lados efectivos miden entre 19 y 22. Tomemos uno de ellos $F$ de residuo $beta$ módulo $2m$, y el otro $W$. Para el residuo propio de $p$ o para uno exterior, un fallo en $T$ se mantiene al añadir cualquier $u in W$. Para $q in H$ solo sirven $p-q in D_4(T union\{u\})$ o $q=-S(T)-u$. Por tanto $H$ se reparte según $p-q$ sea $4beta$ o $4beta+m$. Fuera de ambos residuos no hay fallo posible. El reparto es fijo para $p$ del mismo residuo.

La primera parte $H_0$ exige $p-H_0 subset.eq D_4(T)$. Para la segunda $H_1$ valen las alternativas variables de la página 9 con $W$ en vez de $V$, sin $p+q=S(T)$. La congruencia necesaria en las páginas 10–11 sigue siendo válida. La separación interna de $F$ es al menos $2m$ y $u$ dista de $beta$ un múltiplo impar de $m$.
#pagebreak()
= 13. El cierre para 136 impares
== Fin de la prueba de la página 12
Si no hay fallo posible se aplican las directas. Si $H_0$ es vacío, la página 10 en dos variables da directas porque $|W|+h>=53$ y $H$ carece de ocho libres. Si hay fallo y $H_0$ es no vacío, mide hasta 21, así que $H_1$ tampoco es vacío. Ambas partes miden hasta 22, al formar la división efectiva de $H$. Luego $|H_0|>=12$.

Si un lado interno de $F$ mide al menos once, la página 3 limita a nueve o menos el aporte, pues $|F|>=19$. Si ambos miden hasta diez, tienen al menos nueve. Para $|H_0|>=15$ se fuerza alguna directa por quinteto como en la página 9. En otro caso $|H_1|>=20$ y se aplica la prueba de tres variables con $H_1,W$ como ejes. Ambos métodos dan a lo sumo $5+4=9$. También excluyen un residuo exterior, que nunca admite directa. Para un residuo propio, la partición es común a todos sus $p$ y hay solo dos residuos propios. Así $y<=18$.
== Los dos recuentos
#tab((32%,21%,27%,20%),[Programa],[Cuaternas],[Divisiones previas],[Restantes],
[#raw("ciclo.cpp")],[3 585],[43 940 617],[1],
[#raw("contraste.py")],[12 997],[161 085 423],[1])
Ambos ensayan las restricciones de las páginas 7–12 en todas las rotaciones. En C++ la primera clase es máxima y se identifica el intercambio de mitades. En Python se conservan todas las posiciones iniciales. Se agrupan los pares de mitades opuestas mediante máscaras. Los recuentos se superponen. El único resultado tiene ocho clases de 17.
== Por qué tampoco cabe el reparto uniforme
En cada $X$, un lado de once o más o el reparto $9+8$ daría $y<=14$ por la página 11, también con $h=17$. Así cada grupo se divide en $10+7$. Sea $k$ la potencia de la división de $X$. Para cinco libres del lado de diez más un punto del otro, un fallo exigiría repartir $p-H$ entre capacidades 5 y 16 módulo $2k$. Si ocupa ambos residuos, uno necesita al menos doce puntos, imposible por el reparto de $H$. Si ocupa uno, tampoco caben 17.

Así todo $p in Y$ tiene directa. El residuo propio del lado de diez admite hasta cuatro puntos. Como $Y$ también se divide en $10+7$, ocupa un único residuo módulo $2k$. La potencia de su división es estrictamente mayor que $k$. La desigualdad estricta no puede mantenerse al recorrer el ciclo completo. Esto concluye la propuesta. $square$
#pagebreak()
= 14. Cómo revisar la propuesta
== Una comprobación que cambia el resultado
Al reemplazar 20 por 22 en el límite de grado tres para 17 puntos, la partición $17+22$ de una clase de tamaño 39 permite subir el límite de esa clase. El programa #raw("tablas.py") comprueba que relajar solo ese límite a 22 admite la siguiente fila de tamaños módulo 32.
$ (20,39,22,16,22,0,0,17). $
Sus cuatro tamaños módulo 16 son $(42,39,22,33)$. La fila muestra la importancia de las páginas 4 y 5. Su admisión en la prueba relajada no implica la existencia de un conjunto de enteros que la realice.
== Archivos del paquete
#tab((35%,65%),[Programa],[Qué calcula],
[#raw("chicos.py")],[Casos de cinco y seis puntos para el reparto de diez y siete.],
[#raw("filtro.py")],[Control de dos valores y prueba directa sobre las familias de U.],
[#raw("algebra.py")],[Coeficientes de dos variables y las 32 comprobaciones de grado 38 por dos métodos.],
[#raw("tablas.py")],[Máximos de las páginas 6 y 9, trece formas de grado uno y la prueba de sensibilidad.],
[#raw("ciclo.cpp")],[Enumeración con máximo inicial y simetría.],
[#raw("contraste.py")],[Segundo recorrido por pares de posiciones opuestas.])
Desde la carpeta extraída se ejecuta #raw("bash comprobar.sh"). El anexo de U se conserva íntegro y contiene T y S con sus respectivos programas. Las pruebas de los anexos se ejecutan por separado. Los dos recorridos de V comparten las mismas reducciones matemáticas.

== Procedencia
El enunciado general está en #link("https://www.erdosproblems.com/963")[Erdős Problems, 963]. Esta nota desarrolla la tercera obligación del #link("https://github.com/sivouyair/erdos-963-dissociation/blob/v0.3.0/paper.md")[manuscrito O del proyecto]. Se retoman las rejillas de G, los argumentos para clases grandes de H y K–M, las pruebas locales de M y N y el cierre cíclico de O. El recorrido de C++ adapta el de N. Se usa la clasificación corregida de U y una cuenta conjunta de dos cantidades para cinco y seis puntos en el caso de 17. El antecedente del hexágono de siete puntos de Plasma AI figura en S.
#key[La prioridad de revisión está en la cobertura de las familias de T y U, el paso de las congruencias a los recuentos de V y las hipótesis de las rejillas. Ninguna ejecución acredita por sí sola el resultado para todos los conjuntos reales.]
