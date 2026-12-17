#set document(title: "Una obstrucción cíclica para el problema 963 de Erdős",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA O
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.8pt,lang:"es",fill:ink)
#set par(leading:0.72em,justify:true,spacing:0.92em)
#show heading.where(level:1): set text(size:19pt,fill:ink)
#show heading.where(level:2): set text(size:13.4pt,fill:accent)
#show raw: set text(size:10.5pt)
#show link: set text(fill:accent)
#let key(body)=block(width:100%,stroke:(left:2pt+accent),fill:rgb("#ecf6f4"),inset:10pt,body)
#let tab(cols,..entries) = {
 set text(size:11.3pt)
 set par(justify:false,leading:0.45em)
 table(columns:cols,stroke:none,inset:6pt,fill:(_,j)=>if j==0 {rgb("#d4e9e7")} else if calc.odd(j){rgb("#f1f5f8")},..entries)
}
#block[#set par(justify:false)
#text(size:24pt,weight:"bold")[Una obstrucción cíclica para el problema 963 de Erdős]]
#v(5pt)
#text(size:13.2pt,fill:accent)[El caso de 512 números reales y el alcance de una verificación parcial en Lean 4]
#v(7pt)
#key[*Resumen.* Presentamos una segunda prueba de que la configuración uniforme de ocho clases de 17 es imposible bajo las hipótesis locales del borrador N. El argumento compara las potencias de dos que dividen las diferencias de cada clase. Verificamos en Lean el lema modular, dos búsquedas sobre tamaños y la implicación numérica final. La aplicación a conjuntos de reales sigue condicionada a las reducciones y tablas especificadas en las páginas 4 y 5.]
== 1. La pregunta y el resultado propuesto
Sea $d(A)$ el máximo número de elementos de un conjunto finito $A subset RR$ que se pueden elegir de modo que todas las sumas de sus subconjuntos sean distintas. Llamaremos _disociada_ a una selección con esa propiedad. El problema pregunta, en particular, si $d(A) >= floor(log_2 |A|)$ para todo $A$ no vacío [1].

*Proposición condicional.* Bajo las hipótesis de reducción de la sección 5, si $d(A) <= 8$, entonces $|A| <= 511$. De validarse las hipótesis, cualquier conjunto de 512 reales distintos contendría nueve elementos con las 512 sumas distintas, incluida la suma vacía. Por inclusión se obtendría la desigualdad pedida en el intervalo de 512 a 1023.

La aportación específica de esta nota es reemplazar el límite de dieciséis representaciones del argumento uniforme de [N] por un crecimiento estricto de niveles entre clases consecutivas. La regla numérica para tamaños no uniformes aún necesita dicho límite.

== 2. Antecedentes
La reducción a magnitudes positivas, el paso a enteros, la separación por potencias de dos y la interpolación tienen antecedentes [2–4]. La recurrencia que figura en [2] da como cotas superiores en positivos 104, 312 y 728 para dimensiones 6, 7 y 8. Es una referencia de comparación. No se afirma que sean las mejores cotas disponibles.

Los resultados asintóticos de Ozols [5] permiten alcanzar el objetivo para tamaños suficientemente grandes. El umbral explícito de su declaración general supera 512. La cuestión aquí es obtener una implicación concreta en un tamaño pequeño. Este texto no establece prioridad.

#pagebreak()
= 3. Un lema cíclico independiente
Para una lista $B$ de 17 enteros distintos, sea $ell(B)$ el mayor entero $j>=0$ tal que todos los puntos son congruentes módulo $2^j$. La primera división efectiva se produce al pasar a $2^(j+1)$. Denotemos por $c_B(k,r)$ la cantidad de puntos congruentes a $r$ módulo $2^k$.

*Lema 1.* Si ambas partes de la primera división de $B$ miden a lo sumo once, entonces
$ c_B(k,r) >= 12 quad ==> quad k <= ell(B) " y " c_B(k,r) = 17. $
*Demostración.* Para $k>ell(B)$, cada clase módulo $2^k$ está contenida en una de las dos partes, pues el módulo de la primera división divide a $2^k$. Para $k <= ell(B)$ todos los puntos son congruentes. Una clase no vacía debe contener los 17. $square$

*Lema 2.* Sean $B_0, dots, B_7$ ocho listas como en el lema 1. Para cada $i$ tomemos $X=B_i$, $Y=B_(i+1)$, $H=B_(i+6)$, con índices módulo ocho, y $k=ell(X)+1$. Es imposible que en cada posición se cumpla al menos una de estas alternativas módulo $2^k$.

+ Dos clases de residuos cubren $Y$ y la primera contiene a lo sumo cinco de sus puntos.
+ Dos clases de residuos cubren $H$. La primera contiene a lo sumo cinco de sus puntos y la segunda a lo sumo dieciséis.

*Demostración.* En cualquiera de las dos alternativas, la segunda clase debe contener al menos $17-5=12$ puntos. Por el lema 1 contiene 17. Esto descarta la segunda alternativa y en la primera obliga a $ell(Y)>=k$. En consecuencia,
$ ell(B_0)<ell(B_1)<dots<ell(B_7)<ell(B_0), $
una contradicción. $square$

#key[*Qué se verificó.* En #raw("Ciclo.lean"), las declaraciones #raw("refinement"), #raw("crowded"), #raw("noFailure"), #raw("increase") y #raw("noCycle") prueban esta cadena para listas de enteros. El programa solo pide un nivel común con la cota once en el siguiente. Esas dos condiciones bastan para identificar la primera división. El lema no depende de la búsqueda de tamaños.]
== Por qué se eligió once
El umbral se obtiene directamente de $17-5=12$. Así se admiten también las particiones $11+6$ y $9+8$. Para este argumento particular basta excluir $12+5$ y $13+4$, además de las particiones con una parte aún mayor.

#pagebreak()
= 4. Aplicación al reparto uniforme
Una selección es _afínmente disociada_ o _libre_ si no tiene relación ternaria nula no trivial de grado cero. El grado es la suma de los coeficientes, que pertenecen a $\{-1,0,1\}$. Escribimos $D_j(T)$ para los valores de grado $j$ y $S(T)$ para el total de $T$.

Orientamos por signos los impares a $1$ módulo cuatro. Fijado un residuo $alpha$ de ellos, las ocho posiciones siguen los residuos $(-3)^i alpha$ módulo 32. Supongamos que ninguna selección de nueve es disociada y cada posición contiene 17 puntos.

== 4.1. Hipótesis locales importadas
En cada rotación usamos $X,Y,H$ como en el lema 2. Por [G, pp. 4–5] y [L], $X$ carece de siete libres, su primer lado mayor $F$ mide a lo sumo trece y, para seis libres $T$ de $X$ y $p in Y$, se cumple
$ -p in D_3(T) quad "o bien" quad p-H subset.eq D_4(T). $
La segunda opción exige representar todas las diferencias. Si $|F|$ es 12 o 13, la tabla de [M, pp. 3–4] aplicada con $|H|=17$ da $|Y|<=11-5+1=7$ o $|Y|<=5-4+1=2$, respectivamente. Se excluyen así ambos tamaños. Este paso depende de aquella tabla. Por rotación, el lema 1 se aplica a las ocho posiciones.

== 4.2. De las representaciones a dos residuos
Escribamos $m=2^ell(X)$. Sean $beta$ y $beta+m$ los residuos de $F$ y del otro lado $W$ módulo $2m$. Hay al menos nueve puntos en $F$. Para cada cinco libre $Q$ en $F$ y $u in W$, el conjunto $T=Q union \{u\}$ es libre por reducción módulo $2m$.

Si falla la primera opción para algún $p,Q,u$, en $D_4(T)$ hay cinco expresiones que omiten $u$. Las otras usan $+u$ o $-u$, con 15 y una expresiones respectivamente. Sus residuos son $4 beta$ y $4 beta+m$ según omitan o usen $u$. Restar de $p$ da la segunda alternativa del lema 2.

Si nunca falla, $-p$ cae en $3 beta$ o $3 beta+m$. En el primer residuo se omite $u$, luego $-p$ pertenece a todos los $D_3(Q)$. Por [E, p. 6] hay a lo sumo cinco valores, tomando nueve puntos de $F$ sin seis libres. Si tuvieran seis, añadir un punto de $W$ daría siete libres. Resulta la primera alternativa del lema 2. Esto concluye la reducción escrita del caso uniforme.

#tab((26%,24%,50%),[*Coeficiente de $u$*],[*Grado en $Q$*],[*Expresiones de grado 4*],[$0$],[$4$],[5 sumas de cuatro],[$+1$],[$3$],[10 ternas y 5 totales menos el doble de un punto],[$-1$],[$5$],[1 total])

#pagebreak()
= 5. Qué exige el resultado para 512
Al retirar el cero e identificar signos, un conjunto de $n$ reales deja $P$ magnitudes positivas distintas, con $n<=2P+1$. Dos opuestos o el cero no pueden integrar una selección disociada. Cambiar signos conserva la ausencia de relaciones ternarias no triviales.

El grupo aditivo generado por las magnitudes es abeliano libre de rango finito. Sobre una base entera, multiplicamos sus valores reales por un mismo factor y redondeamos a enteros. Extendemos por linealidad. Cada combinación ternaria tiene error de redondeo acotado independientemente del factor. Como hay un número finito de ellas, un factor suficientemente grande conserva los signos de las no nulas y las nulas siguen siendo cero. Se mantienen positividad y distinción.

== 5.1. Dos separaciones por paridad
Dividimos por la máxima potencia común de dos antes de cada separación. En una familia no vacía queda un impar. Se puede añadir a cualquier selección disociada de sus pares porque una relación que lo usara sería impar. Tras dos pasos quedan grupos de tamaños $o_8,o_7,r$, donde los dos primeros son de impares en sus escalas y el tercero de positivos. Si la familia se agota, las cantidades restantes son cero.

#tab((18%,82%),[*Premisa*],[*Obligación que debe justificarse fuera del cálculo Lean*],
[P1],[Los positivos con dimensión a lo sumo seis tienen tamaño $r<=55$. Se usa [J], que depende de [H] y de las reducciones anteriores.],
[P2],[Si $o_7>=66$, extraer 66 puntos y aplicar los filtros da una fila admisible de #raw("Row true"). Se usan [C, E, H, M, N].],
[P3],[Si $o_8>=136$, extraer 136 puntos da una fila de #raw("Row false"). Si es uniforme, la sección 4 produce los datos del lema 2. Se usan [G, K, L, M, N].])
== 5.2. Consecuencia formal de las premisas
Las búsquedas de la sección 6 excluyen la fila de P2 y obligan a uniformidad en P3. El lema 2 descarta esta última posibilidad. En consecuencia,
$ P=o_8+o_7+r <= 135+65+55 = 255, quad n<=2 dot 255+1=511. $
El teorema #raw("conditional") de #raw("Enlace.lean") prueba esta implicación entre datos numéricos y modulares. No contiene una definición de la función extremal sobre los reales.

#key[Se puede probar el lema 2 sin conocer los resultados de [A–N]. En cambio, la sección 4 usa las tablas de esos borradores para pasar de una familia concreta de enteros a las hipótesis del lema. Esta distinción determina el alcance del resultado.]

#pagebreak()
= 6. Pruebas de resistencia
== 6.1. Recuento con menos restricciones
Las clases módulo 16 tienen tamaños $a,b,c,d$ con $a$ máximo. Sus primeras mitades módulo 32 miden $x,y,z,t$ y las siguientes $a-x,b-y,c-z,d-t$. En Lean, #raw("g7") y #raw("g8") se aplican en cuatro rotaciones. Las funciones #raw("f7") y #raw("f8") actúan en ocho. No se identifica una fila con su rotación por cuatro lugares.

#tab((20%,33%,47%),[*Impares*],[*Resultado en Lean*],[*Interpretación*],
[66],[#raw("exclude66")],[No existe fila admisible.],
[136],[#raw("force136")],[Solo pueden ocurrir cuatro grupos de 34 con mitades de 17.],
[136],[#raw("uniformAdmitted")],[La fila uniforme pasa las reglas numéricas. El lema 2 es necesario para este cierre.])
En el recuento de 136 omitimos tres restricciones de N. Son las de $x=21$ con $h>=13$, la de $x=a>=36$ con $h>=46$ y la de $x>=15$, $v>=17$, $z>=9$, $v+z>=46$, donde $v=a-x$ y $h=c-z$. En 66 se eliminaron varios filtros históricos que se enumeran en el archivo de reproducción.

== 6.2. Un filtro que sí cambia el resultado
Escribimos $h=c-z$ y $v=a-x$. La regla de [N, p. 9] exige $y<=17$ cuando $c,d>=9$, $v>=7$, $x=17$, $b>y$ y además $h>=22$ o bien $h>=18$ con $z>0$. Al suprimirla vuelven a admitirse, entre otros, estos dos vectores de tamaños.
#tab((34%,31%,35%),[*Clases módulo 16*],[*Primeras mitades*],[*Rotación que falla*],
[$36,35,31,34$],[$17,18,14,17$],[$x=17, y=19, h=18$],
[$37,28,34,37$],[$17,22,17,17$],[$x=17, y=20, h=22$])
#raw("sensitive") comprueba las dos admisiones modificadas y las dos infracciones originales. Los vectores no constituyen ejemplos de conjuntos de enteros.

#key[*Punto prioritario de revisión.* El lema 2 reemplaza las cotas finas de [N, pp. 6–7] en la configuración uniforme. Para descartar otras configuraciones se sigue usando la regla anterior y su demostración. Hay que comprobar la cobertura por rectas y el tratamiento de las excepciones en esa regla.]

#pagebreak()
= 7. Control de los cálculos locales
El programa #raw("Local.py") genera los coeficientes ternarios por producto cartesiano. No importa las funciones ni las tablas de N. Para cinco a siete puntos sin cinco libres se fija una cuaterna libre y un quinto punto, que necesariamente participa en una igualdad de sumas de dos. Tras trasladar, escalar y reordenar, la referencia es $0,1,b,c,1+b$. Cada punto adicional está entre los valores de grado uno de la cuaterna inicial.

Las coincidencias de formas del mismo grado, de puntos, de totales y de sumas de parejas determinan rectas en el plano de parámetros. Se evalúan un punto genérico, uno en cada recta y todos los cruces. Los coeficientes de las rectas tienen módulo a lo sumo ocho. El par $(100,10000)$ evita las rectas y fijar una coordenada libre en 1000 evita todo cruce, pues los determinantes de orden dos tienen módulo a lo sumo 128. Normalizar por traslación, escala y reflexión elimina repeticiones.

#tab((16%,22%,62%),[*Tamaño*],[*Listas*],[*Control de [N, p. 3]*],
[5],[79],[Hasta tres ternas comunes. Si hay tres se obtiene una progresión.],
[6],[317],[Hasta seis valores de $K^*$ y cota combinada 20.],
[7],[9],[Hasta tres valores de $K^*$ y cota combinada 12. Además se buscan cinco cuaternas por enumeración directa.])

Para diez puntos solo se comprueba la rama de [N, p. 4] que contiene una progresión de cinco como lado. Tras normalizarla a $0,dots,4$, el otro lado contiene un parámetro de denominador par. Los cuatro puntos restantes son de la forma $plus.minus b+j$, con $|j|<=7$. Una igualdad pertinente usa como máximo diez términos. Se ensayan todas las fracciones reducidas de denominador par hasta diez y numerador de módulo hasta 70, además de un representante genérico.

El control hizo 938 886 pruebas con puntos distintos, admitiendo repeticiones. Tras excluir seis libres y normalizar, quedaron 2 718 listas. En todas ellas la intersección de los valores de grado tres sobre los cinco libres es vacía. Las cifras de listas difieren de N por la parametrización y por el momento en que se eliminan las repeticiones.

Como control adicional, el coeficiente de $t^6$ en $(1+t)^21 (1-t)$ es $binom(21,6)-binom(21,5)=33 915$. Se comprueba la expansión en Lean. Es el coeficiente que se usa en la rejilla de $17 times 7$ de [N, p. 7].

#key[Los controles comparten la reducción matemática a familias de formas. La coincidencia de las salidas respalda los cálculos. Sigue pendiente la justificación integral de P1, P2 y P3.]

#pagebreak()
= 8. Reproducción y referencias
== Alcance exacto de la certificación
El paquete incluye las fuentes de Lean 4.19.0, el control en Python y las notas A–N en archivos anidados. Un sistema con Lean 4.19.0 y Python 3.10 o posterior puede ejecutar #raw("bash comprobar.sh") desde la carpeta extraída. La verificación de O no necesita Mathlib ni conexión a Internet una vez instalado Lean.

#tab((30%,70%),[*Archivo*],[*Alcance*],
[#raw("Ciclo.lean")],[Refinamiento de residuos, recuento en listas y contradicción modular.],
[#raw("Recuento.lean")],[Enumeraciones de 66 y 136 con #raw("native_decide"). Se confía en el compilador nativo de Lean para esos dos cálculos.],
[#raw("Enlace.lean")],[Paso de una fila a una búsqueda y conclusión condicional con las hipótesis explícitas.],
[#raw("Control.lean")],[Conteos ternarios, admisión de la fila uniforme y prueba de sensibilidad con #raw("decide +kernel").],
[#raw("Coeficientes.lean")],[Cálculos de coeficientes de [N] y suma de las dos cotas por residuo bajo sus hipótesis.],
[#raw("Local.py")],[Segundo cálculo local mediante formas afines y coeficientes ternarios.])
La salida #raw("Lean.txt") muestra las dependencias de cada teorema. Ninguno usa #raw("sorryAx"). Las búsquedas dependen de #raw("Lean.ofReduceBool"). Para convertir este trabajo en una prueba formal del enunciado real habría que construir los datos de P1–P3 a partir de la hipótesis $d(A)<=8$ y formalizar el paso a enteros.

== Fuentes públicas y material de apoyo
#set text(size:11.4pt)
#set par(justify:false,leading:0.52em,spacing:0.8em)
[1] P. Erdős. _Extremal problems in number theory._ Proc. Sympos. Pure Math. VIII (1965), 181–189, p. 188. #link("https://www.erdosproblems.com/963")[Ficha de T. F. Bloom, problema 963].

[2] #link("https://erdosproblems.ai/wiki/research/erdos_963/proof_sketch")[Erdős Problems. Dissociated subsets, current argument]. En particular, fórmulas (C) y (D) y la tabla de cotas recursivas.

[3] #link("https://erdosproblems.ai/wiki/research/erdos_963/affine_fourteen")[Erdős Problems. Extracción de seis elementos afínmente disociados entre catorce].

[4] A. Ferudun. #link("https://eulersolve.org/papers/ep-963/")[Every Seven Positive Reals Contain a Dissociated Four-Element Subset]. Prepublicación, 15 de octubre de 2026.

[5] C. Ozols. #link("https://github.com/cozuya/erdos-963-dissociated")[Dissociated subsets of arbitrary real sets]. Fuentes y enunciados en Lean 4, diciembre de 2026.

[A–N] Notas de trabajo no arbitradas, incluidas en el paquete. Investigación y código elaborados con asistencia de IA. Este manuscrito es un borrador para revisión independiente.
