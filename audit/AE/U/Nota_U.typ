#set document(title: "Ocho disociados entre 66 impares",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) EDICIÓN AE   /   U
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR v0.5.0  ·  AE   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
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
#text(size:23pt,weight:"bold")[Ocho disociados entre 66 impares]
#v(6pt)
#text(size:13.6pt,fill:accent)[Una reducción para la cota de 65 · Nota U]
== 1. Resultado propuesto
Un conjunto es _disociado_ cuando todas las sumas de sus subconjuntos, incluida la vacía, son distintas. Equivale a excluir las relaciones no triviales con coeficientes en $\{-1,0,1\}$. Sea $F(k)$ el máximo tamaño de un conjunto de impares positivos distintos sin $k+1$ disociados. Sea $G(k)$ el máximo para enteros positivos distintos.
#key[*Proposición U.* Bajo los lemas de S y T identificados en la página 2 y los cálculos finitos de esta nota, se tiene $F(7)<=65$. Es decir, 66 impares positivos distintos contienen ocho elementos con 256 sumas de subconjuntos diferentes.]
La estrategia consiste en suponer que hay 66 impares sin tales ocho, cambiar signos para situarlos en 1 módulo cuatro y dividirlos en cuatro clases módulo 16. Las posiciones relativas de sus ocho clases módulo 32 producen una contradicción.

#tab((20%,29%,51%),[Páginas],[Objeto],[Función en la prueba],
[2–4],[Lemas locales],[Clasificar las familias de once y doce y obtener siete puntos libres a partir de 23.],
[5–6],[Quintetos y sextetos],[Controlar las representaciones directas y los casos en que fallan.],
[7–8],[Residuos],[Acotar las clases grandes y las que se concentran en un solo residuo módulo 32.],
[9],[Recuento],[Comprobar la incompatibilidad numérica y delimitar las conclusiones.])

== Relación con el objetivo de 512
Al combinar U con $G(6)<=55$ de T se obtendría $G(7)<=120$. La cota $F(8)<=135$ se trata en V. Las pruebas de U y T requieren revisión independiente. Los nuevos cálculos de U se ejecutan en Python y C++ y se explican en estas páginas.

Para ver la primera implicación, se divide por la potencia común de dos hasta obtener un impar. Si hubiese siete disociados entre los pares, se les podría añadir ese impar. Al dividir los pares por dos se aplica T. Por tanto $G(7)<=G(6)+F(7)<=55+65=120$.

#text(size:10.5pt,fill:gray)[Proyecto NoelSilva. El responsable dio instrucciones. La IA realizó la investigación, la programación y la redacción. Borrador para revisión sin reclamación de prioridad.]
#pagebreak()
= 2. Herramientas e hipótesis de partida
El _grado_ es la suma de los coeficientes de una combinación ternaria. Denotamos por $D_j(T)$ sus valores de grado $j$ y por $S(T)$ el total de $T$. Decimos que $T$ es _libre_ si no existe relación ternaria no trivial de grado cero. Para probarlo basta comparar sumas de $floor(|T|/2)$ puntos. Toda colisión más corta se completa con los mismos elementos en ambos lados.

== División efectiva de un conjunto de enteros
Sea $m$ la mayor potencia de dos que divide todas las diferencias. Las clases $alpha,alpha+m$ módulo $2m$ son los dos lados no vacíos. Se puede añadir a una selección libre de un lado cualquier punto del otro sin perder libertad. En una relación de grado cero que lo usara quedaría $m$ módulo $2m$.

Usamos los siguientes resultados previos para enteros distintos.
+ Por S, pp. 2–5, ocho puntos dan cinco libres y catorce dan seis libres. Trece sin seis libres forman una progresión aritmética. Para nueve o más sin seis libres, ningún valor pertenece a $D_4(Q)$ para todo quinteto libre $Q$. Hay además dos quintetos libres de diferente total.
+ Por T, pp. 2–5, si $X$ carece de seis libres y mide $8,9,10$, respectivamente, la intersección $I(X)$ de los $D_3(Q)$ sobre sus quintetos libres tiene tamaño a lo sumo $9,5,4$. En la página 5 se justificará que está vacía para tamaños 11 a 13.

== Interpolación en una rejilla
Si $P$ rectas de suma y $Q$ de diferencia cubren $X times Y$, con ambos ejes no vacíos, consideremos el producto de las ecuaciones de esas rectas. En la parte de grado $N=P+Q$ debe anularse el coeficiente de $x^i y^(N-i)$ cuando $i<|X|$ y $N-i<|Y|$. En efecto, se restringen los ejes a $i+1$ y $N-i+1$ puntos y se interpola por separado. Las reducciones por polinomios mónicos de los ejes solo bajan el grado total.
#key[En $(P,Q)=(15,2),(16,1)$ no hay coeficientes nulos en $(1+t)^P (1-t)^Q$, por lo que $|X|+|Y|<=18$. Para $(21,1)$ solo se anula el índice 11. El límite es 24 y la igualdad obliga a $12+12$. El programa #raw("controles.py") comprueba las expansiones.]
#pagebreak()
= 3. Familias sin seis libres
== Por qué basta una búsqueda de cuatro parámetros
Para once o doce puntos sin seis libres trasladamos el mínimo a cero y denotamos el máximo por $L$. Por reflexión elegimos los dos primeros positivos $a,b$ con $a+b<L$. Si fallara, los dos interiores mayores sumarían más de $L$ y serviría la orientación reflejada. Así $0,a,b,L$ son libres. Para añadir un interior $c$ solo se prohíben $b-a,L-b,L-a,a+b,L+a-b$. Tomamos el menor permitido.

Añadir un punto a estos cinco crea una igualdad equilibrada que debe usarlo. Las posibilidades son $i+j-k$ con índices distintos o $S-2i-2j$ con $i!=j$, siendo $S$ el total de los cinco. Esto da 40 formas, sin acotar las magnitudes de partida.
== Cómo se cubren las especializaciones
Se empieza con cero y cuatro coordenadas. Se añaden formas distintas en orden fijo. Al considerar dos extras se prueba cada grupo de seis que los contiene junto con cuatro puntos anteriores. Una relación idéntica persiste siempre. Si no la hay, una realización válida debe anular alguna de las 45 diferencias de parejas disjuntas o de las diez diferencias de ternas complementarias. Se guarda cada núcleo y se reinicia allí la búsqueda. Esto cubre la primera exclusión de cualquier realización. En dimensión uno se ordena la referencia y se ensayan ambas orientaciones con las condiciones del primer párrafo.

Para un núcleo de ecuación $e$, se elimina una coordenada $i$ con $e_i!=0$, reemplazando las otras coordenadas de cada forma $v$ por $e_i v_j-e_j v_i$. Se identifican referencias por traslación, permutación y cambios invertibles de parámetros. En dimensión tres la única dependencia afín primitiva determina la referencia hasta esas operaciones. En dos se usan determinantes respecto de un triángulo de área máxima.

El programa #raw("directo.cpp") usa base 65 536 con dígitos centrados. En dimensión al menos dos se comprueba que las coordenadas de la referencia tienen magnitud a lo sumo 1 000. Una relación de seis extras usa hasta 30 términos originales, por debajo de media base en cada posición. Se ensaya el programa con control de desbordamiento.
#key[El recorrido de U vuelve a comprobar también los sextetos con cuatro puntos originales y dos extras posteriores al primero. En los archivos anteriores de L y M podían quedar candidatos adicionales porque se omitía esta prueba en ramas profundas.]
#pagebreak()
= 4. El paso de 23 a siete libres
Si 23 enteros no contienen siete libres, la división efectiva da $12+11$ o $13+10$. En el lado mayor de trece basta una progresión por S. Tras normalizar las diferencias a máximo común divisor uno y trasladar, escribimos el lado mayor como $2g A$, con $A$ primitivo y mínimo cero, y el otro como un conjunto $B$ de impares, posiblemente negativos.

Para $x<y$ en $B$ y cada quinteto libre $Q$ de $A$, una relación equilibrada usa ambos impares. Luego
$ p=(y-x)/(2g) in D_0(Q) quad "o" quad q=(x+y)/(2g) in D_2(Q). $
Sean $Delta$ las diferencias positivas comunes, $Sigma$ las sumas comunes y $M$ las parejas $(p,q)$ que satisfacen todas las disyunciones sin estar en ninguno de esos casos comunes. Para cada candidato $p$ basta intersectar los $D_2(Q)$ sobre las filas donde falta $p$ en $D_0(Q)$. Una mixta ha de tener $p$ en alguna fila, pues de otro modo $q$ sería común.

== Por qué se necesita una pareja mixta
Sin mixtas el máximo de $B$ admite a lo sumo $|Delta|+|Sigma|$ vecinos menores. El cálculo da menos de los requeridos salvo en dos listas de doce con $Delta=\{1,dots,8,10\}$ y $Sigma=\{s\}$ para $s=11$ o $13$. Para tener diez vecinos, el máximo $y$ necesitaría los vecinos $y-2g,y-20g$. Su diferencia normalizada es nueve. En ausencia de mixtas su suma obliga a $y=g(s+11)$, par.

Una mixta obliga a $g$ a dividir ambos extremos $g(q plus.minus p)$. La disyunción propaga la divisibilidad al resto, luego $g=1$. Se toman todos los extremos y los vecinos por diferencias y sumas comunes. Cada punto debe estar entre ellos por comparación con un extremo. Se enumeran grupos compatibles por parejas.

== Las familias de dos parámetros
En #raw("familias.py") se ensayan todas las rectas de coincidencias entre valores de las tablas, incluyendo cero frente al grado cero para detectar pérdidas de libertad. En #raw("pares.py") se añaden las coincidencias entre candidatos y sus vecinos. Fuera de ellas el grafo se calcula formalmente, con ambos signos para cada diferencia. Una arista común o mixta implica que la suma o diferencia es el doble de una forma entera, legitimando la prueba de paridad en los códigos. Todo grupo formal repite un punto de $2A$.
En las 318 listas numéricas de doce y en la progresión de trece, los 129 grupos compatibles dan siete libres por examen de ternas. Además, frente a la progresión de trece no caben once puntos bajo la sola prueba de parejas. Se usará este último control en la página 7.
#pagebreak()
= 5. Tres controles sobre quintetos
Sea $U$ un conjunto de 11, 12 o 13 enteros sin seis libres. Para cada quinteto libre $Q$ de $U$ escribimos
$ A_Q=D_2(Q), quad B_Q=D_4(Q), quad C_Q=D_3(Q). $
Son, respectivamente, las sumas de dos o $S(Q)-x-2y$ con $x!=y$, las cinco sumas de cuatro y los valores $S(Q)-x-y$ con repetición permitida en este último caso.

Una colección de filas se _cubre_ con $k$ valores si cada $B_Q$ contiene alguno de ellos. Un par de filas es incompatible si $|C_Q inter C_R|<7$. Los controles de #raw("localU.py") son los siguientes.

+ Para todo $n$ las filas con $n ∉ C_Q$ no se cubren con un valor y contienen un par incompatible. En particular $I(U)$ está vacío.
+ Esas filas tienen al menos tres totales distintos.
+ Para $s$ tomemos las filas con $s ∉ A_Q$. Se acepta $s$ si esas filas se cubren con tres valores o si existe un valor común a las uniones $B_Q union B_R$ de todos los pares incompatibles, en el sentido de que el mismo valor sirve para todos. Si no hay pares incompatibles, la segunda condición se satisface por vacuidad.

#tab((24%,23%,28%,25%),[Tamaño],[Familias],[Listas numéricas],[Cantidad máxima de valores $s$],
[11],[320],[1 590],[17],
[12],[41],[208],[13],
[13],[0],[1],[7])
== Completitud del cálculo local
En dimensión dos se incluyen los núcleos de todas las coincidencias entre formas de las tres columnas, los totales y los valores de grado cero, incluido cero. Toda pérdida de libertad de un quinteto está así incluida. Una recta se evalúa sobre un vector primitivo. En el caso genérico las operaciones de pertenencia e intersección son las de las formas distintas. La base usada es 65 536 y las coordenadas de cada punto se comprueban menores que un doceavo de la base. Toda comparación usa hasta diez sumandos con signo.

Se ensayan también valores ausentes de todas las filas. Para cubrirlas se elige un elemento de la primera fila pendiente y se retiran todas las que toca. Para la segunda alternativa se intersectan las uniones de los pares incompatibles. El orden de las filas solo afecta al tiempo de cálculo.
#pagebreak()
= 6. Las representaciones sobre seis puntos
Supongamos que 66 impares positivos no dan ocho disociados. Al cambiar sus signos a 1 módulo cuatro se conservan sus magnitudes distintas y sus dependencias. Sean $A,B,C,D$ las clases $r,-3r,9r,5r$ módulo 16 para un residuo $r equiv 1$ módulo cuatro, y $a,b,c,d$ sus tamaños. La regla se aplica en cualquier rotación.

Dentro de una clase, hasta ocho puntos, toda relación tiene grado cero. Si $c>=2$, $A$ no admite siete libres, pues cada punto opuesto tendría que ser el negativo del total de esos siete, por su residuo. Para seis libres $E$ de $A$, $p in B$ y $q in C$, las únicas posibilidades módulo 16 son
$ -p in D_3(E) quad "o" quad p-q in D_4(E) quad "o" quad p+q=S(E). $
La primera se llama directa. Para ver la lista se dividen los residuos por $r$. Sobre seis puntos los grados posibles para $p,q,p-q,p+q$ son, respectivamente, $-3$, ninguno, $4$ y $6$.

== La división efectiva de A cuando no hay siete libres
Sean $U,V$ sus lados de tamaños $u,v$, ambos de hasta trece sin seis libres. Para cinco libres $Q$ de $U$ y $t in V$, $E=Q union \{t\}$ es libre. Si $U$ tiene residuo $alpha$ módulo $2m$, la directa tiene dos tipos según el residuo de $-p$.
$ 3alpha: -p in C_Q, quad 3alpha+m: -p-t in A_Q " o " -p+t in B_Q. $
Cuando falla, las diferencias $p-q$ se reparten entre $B_Q$ en el residuo fijo $4alpha$ y $(t+C_Q) union \{S(Q)-t\}$ en el otro, salvo la posible excepción $p+q=S(Q)+t$.

Si falla para todo $t$ y $v>=2$, toda diferencia del residuo fijo está en $B_Q$, pues la excepción sirve una vez. Las restantes dan $q+t in p-C_Q$ o $q-t=plus.minus(p-S(Q))$. Si hay alguna, la rejilla $(15,2)$ acota su número por $18-v$. Por tanto $c+v>=24$ fuerza alguna directa para cada $Q$. Si $u,v>=8$ y $c+min(u,v)>=24$, ambos sentidos obligan a
$ b<= |I(U)|+|I(V)|. $
En efecto, el residuo propio de cada lado obliga a omitir el punto añadido. Fuera de ambos residuos no cabe una directa.
#pagebreak()
= 7. Dos límites para clases grandes
== El filtro de once puntos
Supongamos $u>=11$, $v>=2$ y $c>=12$. Si un $p$ nunca puede usar la directa del segundo tipo, consideremos las filas donde $-p ∉ C_Q$. Falla para todo $t$. Una diferencia fija cubriría todas esas filas por la página 6. Sin ella, al fijar $t$, los mismos $c$ objetivos $p-q-t$ están en cada $C_Q$ salvo dos pérdidas, así que cada par comparte al menos $c-4$ valores. Ambas alternativas contradicen el primer control de la página 5.

Para el segundo tipo fijamos $p,t$ y ponemos $s=-p-t$, $l=-p+t$. En las filas con $s ∉ A_Q$ puede servir $l in B_Q$. En las filas donde no sirve ninguna de las dos directas, si hay al menos dos diferencias del residuo fijo, una de las dos elegidas está en $B_Q$, pues solo se permite una excepción. Así, junto con $l$, bastan tres valores. Si hay a lo sumo una fija, quedan al menos $c-1$ objetivos y cada par de filas de fallo comparte al menos $c-5>=7$ valores. Todo par incompatible tiene entonces $l$ en su unión. El tercer control se aplica en ambos casos.

#key[Para $b>0$ hay al menos $b+v-1$ valores de $s$, recorriendo una fila y luego una columna en orden creciente de sumas. Así $b<=max(0,L_u+1-v)$ con $(L_11,L_12,L_13)=(17,13,7)$. El filtro vale para cualquiera de los lados que reúna las hipótesis.]

Si solo exigimos directas en todos los sextetos libres, no se necesita $C$. El tipo propio aporta cero para $u>=11$ y el otro se cubre con $l$ en las filas donde falta $s$. Se conserva el mismo límite. Para tamaños 18 a 22 sin siete libres, al maximizar sobre las divisiones, usando también la suma de los límites de $I$ si ambos lados miden al menos ocho, se obtiene
$ (K_18,K_19,K_20,K_21,K_22)=(13,9,8,5,4). $

== Qué ocurre al llegar a 26
Para $a>=26$ hay dos selecciones libres de siete de distinto total. Cada lado de $A$ mide hasta 22 por la página 4 y la ausencia de ocho libres. Si un lado admite seis libres se varía el séptimo en el otro. En caso contrario ambos miden trece y son progresiones. La última prueba de la página 4 da siete libres de tipos $5+2$ y $2+5$, con totales de distinto residuo módulo $2m$. Por tanto $c=0$.
#pagebreak()
= 8. Las últimas restricciones
== Si a es al menos 27 y d es positivo, a + d no supera 43
Dividamos $A$ en lados $U,V$ de tamaños $u>=v$, con $14<=u<=22$. En cada siete libre de $A$, un punto de $D$ exige grado cinco por su residuo. Al tomar seis libres $E$ de $U$ y $t in V$, el residuo propio de $U$ impone una suma de cinco de $E$. El otro exige $z-t in D_4(E)$ o $z+t=S(E)$ para $z in D$. Denotemos las contribuciones por $d_1,d_2$.

Para un lado de tamaño $j>=14$, su aporte propio es a lo sumo seis. Si $j>=15$, sus dos lados internos miden $f>=w$, con $8<=f<=13$. Tomando cinco libres $Q$ del mayor y variando el sexto punto $s$ del menor, la suma de cinco es $S(Q)$ o pertenece a $s+B_Q$, en residuos distintos. El primer caso da a lo sumo uno y desaparece si $f>=9$ por los dos totales. El segundo aporta hasta $max(0,6-w)$ por suma de conjuntos. Para $f=8$ se tiene $w>=7$. Por tanto el aporte es a lo sumo $max(0,19-j)$ para $j>=15$. En efecto, para $f>=9$ se tiene $w>=j-13$ y los $w$ puntos que se restan a cada valor propio deben dar resultados en una misma lista de cinco.

Si $u<=18$ y $v>=14$, ambas contribuciones más sus tamaños suman hasta 40. Si $v<=13$ y $d_2>0$, la rejilla $(21,1)$ da $v+d_2<=24$ porque $|D_4(E)|<=21$. Para superar 43 haría falta $u=14$ y $v=d_2=12$, contra $a>=27$. Con $d_2=0$ basta la primera cota.

Para $u>=19$, $d_1=0$, $f>=10$ y $w>=6$. En $E=Q union \{s\}$, si $z-t$ tuviera el residuo de $B_Q$, variar $s$ obligaría a $z-t in B_Q$ para todo $Q$, imposible por la página 2. Quedan las 16 diferencias de $s+C_Q$ y $S(Q)-s$ como máximo y una suma. Así $v+d<=18$ y $a+d<=40$.
== Si a es al menos 40
Ambos lados miden entre 18 y 22. Cada $p in B$ exige grado $-3$ sobre cada siete libre. Por su residuo, al añadir un punto del otro lado a seis libres del lado asignado, se debe omitir ese punto. Se obtiene $b<=max_(u+v=a)(K_u+K_v)$ para esas divisiones.
== Límites que usa el recuento
Cada clase mide a lo sumo 44 porque sus lados no tienen siete libres. Si $c>=2$, se tiene $a<=22$ y sus lados efectivos miden hasta 13. Para $a>=16$ el programa prueba todos los repartos no vacíos con ese límite, admitiendo cualquiera que satisfaga las páginas 6 y 7. Estos repartos internos se usan incluso si $A$ ocupa un único residuo módulo 32.
#pagebreak()
= 9. El ciclo módulo 32
Ordenamos los residuos como $(-3)^i alpha$ módulo 32. Sus tamaños son $x,y,z,t,a-x,b-y,c-z,d-t$. Aplicamos lo siguiente en las ocho posiciones, con $c>=2$. Escribimos $v=a-x$ y $h=c-z$.

== Cuando aparecen ambos residuos en A
Para $x>=8$ y $v>=2$ se aplica la página 7 si $x>=11$ y $c>=12$. Además, para un punto de la clase de tamaño $y$, el residuo propio exige omitir el sexto punto del lado de tamaño $v$. Si la directa falta en un quinteto, las $h$ diferencias fijas están en $B_Q$ y las $z$ restantes satisfacen la rejilla de la página 6. Por tanto $h>=6$ o $z+v>18$ obliga a $y<=|I(X)|$, donde $X$ es el lado de tamaño $x$.
== Cuando x coincide con a
Si $a>=18$ y $z>=2$, los $y$ puntos exigen directas en todo sexteto libre, pues la diferencia tiene residuo $-12alpha$ en vez de $4alpha$ y la suma solo sirve una vez. Así $y<=K_a$.

Si $a>=15$ y $b>y$, tomemos un punto $p$ del otro residuo $13alpha$. Carece de directa. Los $h$ puntos solo admitirían la suma, imposible por los distintos totales de sextetos libres al variar el sexto punto en la división efectiva. Así $h=0$. Los $z$ puntos solo admiten la diferencia, pues $13+9$ y 6 difieren módulo 32.

En la división efectiva $u>=v$, $a+c>=32$ implica $c+v>=19$. Si $u>=9$, la rejilla (15, 2) obliga a una diferencia fija, imposible por la intersección vacía de $B_Q$. Si $u=8$, se tiene $c+v>=24$ y ni cinco fijas bastan.

*Corrección AC.* También se descarta $a>=19$ cuando $c>=10$. Si $u<=10$, se tiene $u>=v>=9$ y $c+v>=19$, como antes. Si $u>=11$, tampoco hay diferencias fijas. Para una variable, fijar $t$ exigiría $p-q-t in C_Q$ salvo cuando $S(Q)=p-q+t$. Hay al menos tres totales de fallo por la página 5. No se usa que una diferencia sea fija al invertir los lados, pues el grado cuatro conserva el residuo propio.
#key[La cuenta de Python considera 56 cuaternas y descarta sus 937 629 divisiones. El contraste en C++ prueba 16 295 340 divisiones de 190 cuaternas ordenadas y tampoco deja ninguna. Con las premisas indicadas se concluye $F(7)<=65$.]

En #raw("ciclo.py") la primera clase es máxima, de tamaño entre 17 y 44, y se aplica cada regla en todas las rotaciones. Si una clase se reparte en dos residuos no vacíos módulo 32, esta es su división efectiva. El contraste #raw("contraste.cpp") admite cualquier clase inicial y recorre incluso las divisiones eliminadas de antemano por Python.

#text(size:10.6pt,fill:gray)[*Procedencia.* Se retoman las notas C, E, H y K–N del #link("https://github.com/sivouyair/erdos-963-dissociation/tree/v0.3.0")[proyecto público v0.3.0]. Se incluye en el paquete la versión de T con su anexo S. Para reproducir U se ejecuta #raw("bash comprobar.sh"). Ninguno de los dos recuentos finales certifica por sí solo el paso desde conjuntos arbitrarios a sus hipótesis.]
