#set document(title: "Nueve elementos disociados entre 512 reales distintos",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) SÍNTESIS  /  AE
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR v0.5.0 PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:13pt,lang:"es",fill:ink)
#set par(leading:0.69em,justify:true,spacing:0.92em)
#show heading.where(level:1): set text(size:19pt,fill:ink)
#show heading.where(level:2): set text(size:13.4pt,fill:accent)
#show raw: set text(size:10.5pt)
#show link: set text(fill:accent)
#let key(body)=block(width:100%,stroke:(left:2pt+accent),fill:rgb("#ecf6f4"),inset:10pt,body)
#let tab(cols,..entries) = {
 set text(size:11.9pt)
 set par(justify:false,leading:0.45em)
 table(columns:cols,stroke:none,inset:4pt,fill:(_,j)=>if j==0 {rgb("#d4e9e7")} else if calc.odd(j){rgb("#f1f5f8")},..entries)
}
#text(size:23pt,weight:"bold")[Nueve elementos disociados \ entre 512 reales distintos]
#v(5pt)
#text(size:13.8pt,fill:accent)[Demostración propuesta del caso finito · Proyecto NoelSilva]
== 1. Resultado y alcance
Una selección es _disociada_ si todos sus subconjuntos, incluido el vacío, tienen sumas distintas. Equivale a excluir toda relación no trivial con coeficientes en $\{-1,0,1\}$. La cancelación de términos comunes permite pasar de una formulación a la otra.
#key[*Proposición en revisión.* Si se validan las reducciones y los cálculos de S, T, U y V en esta edición, todo conjunto de 512 reales distintos contiene nueve elementos cuyas 512 sumas de subconjuntos son diferentes.]

Escribimos $G(k)$ para el máximo tamaño de un conjunto de enteros positivos sin $k+1$ disociados. Para los impares positivos usamos $F(k)$. La tabla identifica los tres resultados que necesita la deducción final.
#tab((15%,53%,32%),[Parte],[Hipótesis de exclusión],[Cota propuesta],
[T],[Positivos sin siete disociados],[$G(6)<=55$],
[U],[Impares sin ocho disociados],[$F(7)<=65$],
[V],[Impares sin nueve disociados],[$F(8)<=135$])
El primer límite usa $G(5)<=24$ y $F(6)<=31$. La nota S formula la deducción de 31 bajo hipótesis locales que T estudia en sus páginas 2–5. Después se usan T y U en las restricciones de V. Cada bloque conserva su numeración interna. Los marcadores del PDF permiten saltar al bloque citado.

== Qué cambió en esta edición
La página 9 de U incorpora la corrección mínima de AC. La página 6 de V sustituye dos estimaciones de grado cuatro por las de AD. Se han adaptado también los programas que las usan. Las páginas 2 a 4 de esta síntesis explican el enlace final, justifican las cotas de reemplazo y precisan qué se comprobó.

#text(size:10.6pt,fill:gray)[Borrador público para revisión matemática externa. NoelSilva dio instrucciones. La IA de OpenAI realizó el análisis, los programas y la redacción. No se reivindica prioridad ni una solución para todo $n$. Versión de base · #link("https://github.com/sivouyair/erdos-963-dissociation/tree/v0.4.0")[v0.4.0].]
#pagebreak()
= 2. Por qué las tres cotas bastan
== De reales a positivos sin redondear
Supongamos que $A$ es un conjunto finito de reales sin nueve disociados. Retiramos el cero y elegimos un representante de cada magnitud. Llamemos $B$ al conjunto de esos representantes. La pérdida está controlada por $|A|<=2|B|+1$. El caso vacío es inmediato.

Tomemos una base racional del espacio generado por $B$ sobre $QQ$. Multiplicamos todas las coordenadas por un mismo denominador común para obtener vectores enteros. Sea $L$ la mayor suma de valores absolutos en una columna de la matriz que tiene un vector por fila. Evaluamos los vectores mediante el producto escalar con
$ (1,M,M^2,dots,M^(d-1)), quad M=L+1. $
Toda combinación ternaria de vectores tiene coordenadas de valor absoluto menor que $M$. Si su evaluación es cero, la reducción módulo $M$ anula la primera coordenada. Dividiendo por $M$ y repitiendo, se anulan todas. La recíproca es inmediata. Así se preservan exactamente las relaciones ternarias.

Los enteros obtenidos son no nulos y distintos en magnitud por las relaciones de uno y dos términos. Cambiar cada signo para hacerlos positivos solo cambia signos de coeficientes. Por tanto $|B|<=G(8)$.

== Dos divisiones por paridad
Para un conjunto no vacío de positivos sin $k+1$ disociados, dividimos por la mayor potencia de dos común. Queda algún impar. Hay hasta $F(k)$ impares. Si hubiera $k$ disociados entre los pares, añadir un impar daría $k+1$ disociados, pues una relación que lo usase sería impar. Dividir los pares por dos conserva la disociación. Así $G(k)<=G(k-1)+F(k)$.
#key[$ G(7)<=55+65=120, quad G(8)<=120+135=255. $
#align(center)[Por tanto $|A|<=2 dot 255+1=511$.]]
La conclusión se extiende a $512<=n<=1023$ eligiendo 512 puntos. En ese intervalo $floor(log_2 n)=9$. Para $n=1024$ se necesitarían diez elementos. El #link("https://www.erdosproblems.com/963")[problema 963 de Erdős] pregunta por la cota para todo $n$.
#pagebreak()
= 3. La corrección de grado cuatro en V
Para un conjunto entero, su separación es la mayor potencia de dos que divide todas las diferencias. Sus lados ocupan dos clases módulo el doble de esa potencia. En grado cuatro, $4(alpha+m) equiv 4alpha$ módulo $2m$. Un valor puede exigir usar el punto añadido en ambos sentidos. Esta es la razón de cambiar V, página 6. Llamamos libres a los puntos cuyas sumas de igual cardinal son distintas. $D_j$ designa valores ternarios de grado $j$, la suma de los coeficientes.

== El límite sobre sextetos
En $n>=15$ puntos sin siete libres, los lados miden $f>=w$, con $8<=f<=13$. Para cinco libres $Q$ del mayor y cualquier $t$ del menor, omitir $t$ da $D_4(Q)$, con intersección vacía desde $f=9$ por S. El otro residuo exige $r-t in D_3(Q)$ o $r+t=S(Q)$, donde $S$ es el total. La rejilla (15, 1) deja hasta $18-w$ valores. Desde $f=11$, fijar $r,t$ permitiría que $r-t$ faltase en $D_3(Q)$ para un solo total, contra U, página 5.

== El límite sobre septetos
En un conjunto sin ocho libres sean $U,W$ los lados, $22>=u>=v$ sus tamaños, $a=u+v>=27$ y $m$ la separación. Para seis libres $E$ de $U$ y $t in W$, omitir $t$ aporta hasta $K_4(u)$. Los demás valores $r in R$ exigen
$ r-t in D_3(E) quad "o" quad r+t in D_5(E). $
La rejilla (50, 6) da $|R|<=57-v$. Si $u>=15$, $v>=14$, basta probar $|R|+v<=44$ cuando $|R|>=7$. Sea $k$ la separación de $U$, de residuo $beta$ módulo $k$. Para cada $r$ fallan a lo sumo seis $t$ en la primera opción para $E$ fijo. Dos $r$ comparten un $t$ válido, luego son congruentes módulo $k$. Cada $t$ tiene un $r$ válido. Así $r-t equiv 3beta$ módulo $k$ en toda la rejilla, y $k$ divide la separación de $W$. Invertir los lados con un sexteto libre de $W$ da la divisibilidad inversa.

Tomemos $E=Q union\{s\}$ con cinco libres del lado interno mayor de $U$, de residuo $beta$ módulo $2k$, y $s$ del otro. Si $r-t equiv 3beta$ módulo $2k$, solo sirven $D_3(Q)$ o $s+D_4(Q)$, pues $r+t=S(Q)$ exigiría $2k$ divisor de $2(t-beta)$, imposible por $k>=2m$. Cada bloque así emparejado suma hasta 22 por la rejilla (15, 5). Si $R$ usa las dos clases se suman ambos bloques. Si usa una, $|R|<=21$ porque $W$ ocupa ambas. Esto prueba la cota.
#pagebreak()
= 4. Consecuencias y controles
== Qué tamaños quedarían cubiertos
Si $G(k)<=g$, entonces $2g+2$ reales distintos garantizan $k+1$ disociados por la página 2. Para iniciar la tabla, cualquier número positivo sirve por sí solo y dos positivos distintos son disociados. De cuatro positivos se toman los dos menores y uno de los restantes distinto de su suma. T, página 8, da $G(3)<=6$ y $F(4)<=7$, luego $G(4)<=13$.
#tab((25%,8%,8%,8%,8%,8%,8%,9%,9%,9%),[Disociados],[1],[2],[3],[4],[5],[6],[7],[8],[9],
[Reales suficientes],[2],[4],[8],[14],[28],[50],[112],[242],[512])
Estos umbrales son suficientes bajo las premisas de esta edición. No se afirma que sean mínimos. Por monotonía se obtendría $f(n)>=floor(log_2 n)$ para $1<=n<=1023$. El programa #raw("enlace.py") comprueba la aritmética de esta implicación.

== Controles numéricos de la edición AE
#tab((12%,88%),[Parte],[Comprobación],
[S],[Las 889 cuaternas con suma 32 dejan el reparto uniforme en cuatro clases.],
[T],[Se repitieron los dos órdenes de búsqueda. Otra implementación revisó 18 276 listas, 29 extensiones distintas a doce y una a trece. Se verificaron 404 sextetos con 64 sumas cada uno.],
[U],[Con la regla corregida, los 937 629 repartos de Python y los 16 295 340 de C++ dan cero supervivientes.],
[V],[Los dos recorridos completos cuentan 161 090 159 divisiones. Solo queda la uniforme. Su exclusión es un argumento escrito en V, página 13.])
#key[*Qué falta certificar.* La exhaustividad de las familias lineales, la necesidad de cada regla y las rejillas requieren revisión independiente. Los programas comparten hipótesis. Los resultados de Lean para S y T proceden de la versión anterior. No se recompilaron en esta sesión.]

Para auditar, empezar por T, páginas 3–5 y 9–11, U, páginas 3–5 y 9, y V, páginas 6 y 8–13. El suplemento reúne las fuentes, los datos, los resultados esperados y los comandos de reproducción.
