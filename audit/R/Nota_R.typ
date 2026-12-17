#set document(title: "Ocho puntos y cubos aditivos",author:"Borrador de investigación asistido por IA")
#let ink = rgb("#182f46")
#let accent = rgb("#006960")
#let gray = rgb("#496177")
#set page(paper:"a4",margin:(top:24mm,bottom:24mm,x:23mm),
 header:context [#set text(size:9pt,fill:accent,weight:"bold")
 PROBLEMA 963 DE ERDŐS #h(1fr) TEORÍA ADITIVA  /  NOTA R
 #v(-4pt)#line(length:100%,stroke:0.7pt+accent)],
 footer:context [#line(length:100%,stroke:0.45pt+gray)
 #set text(size:8.7pt,fill:gray)
 BORRADOR PARA REVISIÓN   ·   17 DIC 2026 #h(1fr) #counter(page).display()  /  #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.7pt,lang:"es",fill:ink)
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
#text(size:24pt,weight:"bold")[Ocho puntos y cubos aditivos]
#v(6pt)
#text(size:13.4pt,fill:accent)[Clasificación propuesta para una intersección de grado tres y aplicación a 32 impares]
#v(6pt)
== 1. Qué se clasifica
Una selección es _disociada_ si todas sus sumas de subconjuntos son distintas, incluso entre subconjuntos de tamaños distintos. Es _libre_ si ninguna combinación no trivial de sus puntos con coeficientes en $\{-1,0,1\}$ de suma cero da cero. A la suma de los coeficientes la llamamos _grado_. En cinco puntos, libertad equivale a que las diez sumas de dos puntos distintos sean diferentes. Para un quinteto $T$ de total $S(T)$, los valores de grado tres forman el conjunto
$ D_3(T) = \{S(T)-2x : x in T\} union \{S(T)-x-y : x,y in T, x!=y\}. $
Para ocho números reales distintos $X$, sea $I(X)$ la intersección de $D_3(T)$ sobre todos los quintetos libres de $X$. Hay al menos uno por la página 2.
#key[*Teorema propuesto con verificación finita.* Se cumple $|I(X)|>=8$ si y solo si $X$ es un cubo aditivo de ocho puntos. Esto significa que hay números reales $p,a,b,c$ tales que
$ X=p+\{0,a,b,c,a+b,a+c,b+c,a+b+c\}. $
Si $l=min X$ y $u=max X$, en ese caso $I(X)=X+(l+u)$, salvo cuando $X$ es una progresión de nueve términos sin el central. En la excepción se añade el punto $3(l+u)/2$ y se alcanzan nueve valores.]
== Dos ejemplos
#tab((43%,42%,15%),[*Conjunto $X$*],[*Intersección $I(X)$*],[*Tamaño*],
[$\{0,1,2,3,4,5,6,7\}$],[$\{7,8,dots,14\}$],[8],
[$\{0,1,2,3,5,6,7,8\}$],[$\{8,9,dots,16\}$],[9])
Los generadores son $1,2,4$ y $1,2,5$, respectivamente. Al trasladar todos los puntos en $p$, los valores de grado tres se trasladan en $3p$. La clasificación se conserva también al multiplicar por un número real no nulo.
== Alcance
El argumento sustituye la clasificación de ocho puntos usada en el último reparto de la nota Q y propone una caracterización más precisa que la simetría de E. La necesidad usa una búsqueda en Python. Lean verifica varios lemas y el cierre geométrico bajo hipótesis explícitas. La cota global de 55 y el caso de 512 reales siguen condicionados.

#text(size:10.3pt,fill:gray)[Proyecto NoelSilva. La persona responsable dio instrucciones. La IA realizó la investigación, el código, las comprobaciones y el texto. Borrador pendiente de revisión independiente.]
#pagebreak()
= 2. Dos reducciones antes del recuento
== Siempre hay cinco libres entre ocho
Para este lema basta trabajar con enteros. Escribimos los ocho números en una base racional de su espacio generado sobre $QQ$ y eliminamos denominadores comunes. Evaluar los vectores enteros en $1,M,M^2,dots$ con $M$ suficientemente grande preserva las igualdades y desigualdades entre puntos y entre sumas de parejas. En efecto, solo hay que evitar los ceros de una familia finita de polinomios no nulos.

Restamos un punto y dividimos por la mayor potencia de dos común a las diferencias. Los dos lados de paridad quedan ocupados. Si uno contiene cuatro libres, añadimos un punto del otro. Entre cinco siempre hay cuatro libres, pues fijados los tres menores, solo un cuarto mayor puede completar una igualdad de parejas. Queda el reparto $4+4$ con ambos lados simétricos, ya que la igualdad de parejas en cuatro puntos distintos iguala la suma de extremos con la de interiores.

Si los centros difieren, tomamos los extremos del lado de mayor diámetro y tres puntos del otro. En ese segundo lado hay que evitar parejas cuya suma o diferencia positiva coincida con la de los extremos elegidos. Solo su pareja exterior puede igualar la diferencia. A lo sumo una pareja iguala la suma, pues dos parejas de la misma suma fijarían el mismo centro. Esa pareja toca la exterior, ya que la interior suma el doble del otro centro. Retirando un punto se evitan ambas prohibiciones. La paridad excluye las demás igualdades.

Si los centros coinciden, trasladamos el centro a cero y escribimos las magnitudes como $0<a<b<c<d$. Sirven $-d,d,a,b,c$ salvo si $d=b+c-a$. En ese caso sirven $-d,d,-a,b,c$, como se comprueba comparando las parejas. Este argumento procede de la nota A y su anexo.
== Seis libres impiden un valor común
Sea $U$ un conjunto libre de seis puntos y supongamos que $n$ aparece en los seis quintetos. Sea $h=S(U)-n$. Al omitir $x$, la fórmula de la página 1 exige que $h$ sea suma de una terna que contiene $x$, o que $h=x+2y$ para $y in U$ distinto de $x$.

Como las ternas tienen sumas distintas, a lo sumo una terna tiene suma $h$. Sea $F$ el conjunto de puntos que no pertenecen a tal terna. Hay al menos tres. Para cada $x in F$ se cumple $h=x+2y$ con $y in F$. En efecto, si $h=y+u+v$ fuera esa terna, tendríamos $x+y=u+v$, imposible. El mapa $x mapsto (h-x)/2$ inyecta $F$ en sí mismo. Tendría que ser sobreyectivo, pero divide su diámetro por dos. Contradicción. $square$

#pagebreak()
= 3. Por qué los cubos alcanzan ocho
Escribamos $X$ como imagen inyectiva de los vértices de $\{0,1\}^3$ bajo la aplicación $v mapsto p+a v_1+b v_2+c v_3$. Los vértices opuestos tienen suma constante $l+u$. Toda igualdad de sumas de parejas de vértices se conserva al proyectar.
== Un quinteto libre dentro del cubo
Cinco vértices contienen una pareja opuesta y no pueden contener dos si sus imágenes son libres. Mediante reflexiones de las coordenadas situamos la pareja en $000$ y $111$. De las otras tres parejas se toma exactamente un vértice de cada una.

Estos tres vértices tienen que ser los tres de peso uno o los tres de peso dos. En efecto, dos de peso uno y uno de peso dos darían, salvo permutación, $100+010=000+110$. El caso inverso se deduce por reflexión total. Podemos por tanto escribir el quinteto, tras restar el vértice inicial, como
$ T=\{0,a,b,c,s\}, quad s=a+b+c. $
Aquí los generadores pueden llevar signo. El total es $2s$. El conjunto de grado tres contiene los siguientes ocho valores.
#tab((44%,56%),[*Valores*],[*Representación*],
[$s$],[$a+b+c$],
[$s+a,s+b,s+c$],[Sumar $0$, $s$ y un generador],
[$s+a+b,s+a+c,s+b+c$],[Sumar $s$ y dos generadores],
[$2s$],[$S(T)-2 dot 0$])
Al deshacer la traslación, estos valores son precisamente $X+(l+u)$. La comprobación vale para cada quinteto libre, incluso si una proyección especial hizo dependientes otros quintetos. Así se obtiene la suficiencia sin búsqueda sobre parámetros.
== Una consecuencia que simplifica el ciclo
La recíproca y el valor exacto de la intersección se justifican en las páginas 4 y 5. Para cerrar el ciclo de cuatro clases solo necesitaremos una consecuencia. Cuando hay al menos ocho valores comunes, todos se encuentran en el intervalo
$ 2l+u <= z <= l+2u. $
El valor adicional del caso de nueve es el punto medio de ese intervalo. Por tanto, la excepción se puede tratar con la misma desigualdad que los casos ordinarios.
#pagebreak()
= 4. Reducción de la necesidad a familias lineales
Supongamos $|I(X)|>=8$. Fijamos cinco libres $T$. Al añadir cualquier otro punto, el sexteto es dependiente por la página 2. Despejando ese punto en una relación equilibrada resulta una combinación de grado uno sobre $T$. Hay 45 formas de grado uno, cinco de ellas originales. Quedan 40 posibilidades simbólicas
$ x+y-z quad "o bien" quad S(T)-2x-2y, $
con puntos diferentes en cada expresión. El argumento permite que distintas formas den el mismo valor.

Trasladamos el quinto punto a cero. Quedan cuatro parámetros reales. Para cada candidato $e$ y cada quinteto $V$ obtenido al sustituir un miembro de $T$ por $e$, conservamos las siguientes comparaciones mediante ecuaciones lineales homogéneas.

+ Coincidencias entre las 45 formas de grado uno y entre las 15 de grado tres sobre $T$.
+ Igualdades entre sumas de parejas en $T$ y en cada $V$ que no sea idénticamente dependiente.
+ Coincidencias entre una forma de grado tres de $T$ y una de $V$ cuando $V$ puede ser libre.

Dividimos cada ecuación no trivial por el máximo común divisor y elegimos el signo de su primer término no nulo. Aparecen 545 hiperplanos. Para agruparlos por permutaciones se repone la quinta coordenada de la ecuación haciendo que la suma sea cero. Se ordenan los cinco coeficientes y se identifica cada fila con su negativa. Quedan 13 órbitas.

== Por qué bastan cuatro dimensiones
Para cualquier evaluación tomemos las ecuaciones que se anulan en ella. Su rango es a lo sumo tres, pues cuatro independientes obligarían a que todos los puntos de $T$ coincidieran. Si hay alguna ecuación, podemos permutar los puntos para que la primera sea representante de su órbita. Luego se recorren las restricciones independientes de las 545 ecuaciones hasta alcanzar la dimensión buscada. Dentro del espacio resultante, las igualdades relevantes son exactamente las idénticas, pues incluimos una base de todas las que se cumplían.

Para cada candidato se intersecta $D_3(T)$ con las listas de los reemplazos que siguen siendo libres. Si no alcanza ocho valores, el candidato queda excluido. Se conservan ternas de candidatos distintos cuyas tres listas tienen al menos ocho valores comunes. Toda solución se conserva en alguna familia. Los quintetos con dos o tres puntos nuevos se consideran en el refinamiento de la página 5.
#pagebreak()
= 5. Cómo se cubren las especializaciones
Cada familia consta de ocho formas en $d$ parámetros. Las tres formas nuevas provienen de la página 4. Permutar, trasladar, reflejar y cambiar de base preserva el problema. En una recta solo queda una escala no nula, por lo que basta una lista primitiva.

== Cuándo hay que volver a calcular
En cada familia se calculan los quintetos libres genéricos y la intersección de sus listas de grado tres, comparando las formas como vectores. Se comprueban la necesidad del cubo y la fórmula de la página 1 si quedan al menos ocho valores. Para reconocer un cubo en una lista numérica trasladada a mínimo cero, se toman los dos menores positivos y se ensaya como tercero el tercero o cuarto positivo. En efecto, con generadores positivos ordenados, solo la suma de los dos menores podría adelantarse al tercero.

En dimensión superior a uno, la prueba genérica debe cubrir también las especializaciones. Se exploran los siguientes núcleos propios.
+ Por cada quinteto libre, se incluyen todas las igualdades nuevas entre sumas de parejas que lo harían dependiente.
+ Se fija uno de los quintetos libres. Por cada valor suyo que falta en la intersección, se elige un quinteto en que falta. Se incluyen todas las igualdades que harían aparecer ese valor en este último.

Fuera de estos núcleos no puede incorporarse ningún valor nuevo. Las formas comunes persisten y sus coincidencias solo reducen la cuenta. Si genéricamente hay ocho, la identidad de cubo se conserva al evaluar, igual que la suma constante de los vértices opuestos. Para cualquier orden posterior esa suma es la suma del mínimo y el máximo. Ninguna familia genérica de dimensión superior a uno dio nueve valores. Se repite la prueba en cada núcleo, omitiendo las colisiones forzadas de puntos.
#tab((18%,22%,29%,31%),[*Dimensión*],[*Quintetos iniciales*],[*Familias después del primer filtro*],[*Familias tras añadir los cortes*],[4],[1],[0],[0],[3],[11],[1],[1],[2],[2 828],[395],[404],[1],[14 054],[921],[922])
De las 922 rectas examinadas, 399 tienen menos de ocho valores comunes, 522 dan un cubo con ocho y una da el cubo excepcional $\{0,1,2,3,5,6,7,8\}$. Las filas representan espacios de parámetros que puede repetir la enumeración. La cuenta de 522 no es un censo de todos los cubos. El recuento se reproduce en #raw("cubos.py").
#pagebreak()
= 6. El cierre por diámetro
Sean 32 impares positivos distintos sin siete disociados. Orientamos sus signos al residuo 1 módulo cuatro. Las magnitudes siguen siendo distintas y el cambio de signos preserva las relaciones ternarias. Agrupamos por los residuos $r,-3r,9r,5r$ módulo 16 en orden cíclico. El recuento de Q deja cuatro clases de ocho bajo sus filtros numéricos. Aquí solo estudiamos ese reparto.
== De dos clases consecutivas a un intervalo
Sean $X,Y$ dos clases consecutivas y $T$ un quinteto libre de $X$. Para $y in Y$, los seis puntos de $T union \{y\}$ pueden ser disociados. Por eso, para obtener $-y in D_3(T)$ se necesita un séptimo punto. Se toma cualquier $z$ de la clase opuesta a $X$, de residuo $9r$ si $X$ tiene residuo $r$.

Ninguna relación puede usar solo $T$, por el grado módulo 16 y la libertad. Usar solo $z$ además de $T$ exigiría grado congruente con $plus.minus 9$ módulo 16, fuera de $[-5,5]$. Si se usan $y,z$, la suma $y+z$ exigiría grado $plus.minus 6$ módulo 16, también imposible. Queda la diferencia $y-z$ de grado cuatro, o la representación directa de $-y$ de grado tres. En $T$ solo hay cinco expresiones de grado cuatro, de la forma $S(T)-x$. Para $y$ fijo cada una permite un solo $z$. Con seis opciones distintas de $z$ ya se fuerza la representación directa y disponemos de ocho. Como vale para cada $T$, tenemos $-Y subset.eq I(X)$.
== Una vuelta completa
Escribamos $l_X=min X$, $u_X=max X$. Por la clasificación propuesta, para todo $y in Y$ se tiene
$ 2l_X+u_X <= -y <= l_X+2u_X. $
Por tanto $u_Y-l_Y<=u_X-l_X$. Los cuatro diámetros no pueden disminuir estrictamente en ninguna transición porque se vuelve al principio. Con igualdad, ambos extremos del intervalo anterior se alcanzan. Si $s_X=l_X+u_X$, entonces
$ s_Y=-3s_X, quad s_X=(-3)^4 s_X=81s_X. $
Esto obliga a $s_X=0$, imposible porque sus dos sumandos son 1 módulo cuatro. El argumento admite el valor central excepcional sin distinguir cuál de los nueve puntos se omite. $square$
Escribimos $G(k)$ para el máximo número de enteros positivos distintos sin $k+1$ disociados, y $F(k)$ para el máximo restringido a impares. Tras retirar la potencia de dos común, un impar se puede añadir a toda selección disociada de pares. De ahí $G(6)<=G(5)+F(6)$.
#key[*Consecuencia condicional.* Si toda configuración de 32 impares sin siete disociados satisface las cotas anteriores a la uniformidad de Q, se obtiene $F(6)<=31$. Si además se valida $G(5)<=24$, resulta $G(6)<=55$ como en Q.]
#pagebreak()
= 7. Guía de auditoría
== Aritmética del programa
Se usan enteros de precisión arbitraria. Para restringir una base $v_j$ a una ecuación de coeficientes $e_j$ en coordenadas libres, se elige un índice $i$ con $e_i!=0$. Los vectores $e_i v_j-e_j v_i$ para $j!=i$ forman una base del núcleo. Se permite dividir cada vector por su contenido y cambiar su signo.

En el primer recorrido, los coeficientes de las 545 ecuaciones en cuatro variables tienen valor absoluto a lo sumo tres. La primera base restringida tiene coordenadas de magnitud a lo sumo tres y la segunda a lo sumo $2 dot 3 dot (4 dot 3 dot 3)=216$. En dimensión uno se trabaja directamente con enteros. En dimensiones superiores se codifican las coordenadas en base un millón. Tras trasladar y orientar los cinco puntos, cada coordenada tiene magnitud a lo sumo 432. Las formas nuevas llegan a 2 160. Una comparación de dos formas de grado tres emplea a lo sumo diez términos, por lo que cada dígito firmado queda muy por debajo de media base.

La ordenación de códigos solo elige representantes y no presupone el orden real de los puntos.

En el refinamiento se cambia a base $32 M+1$, donde $M$ es el mayor valor absoluto de las coordenadas actuales. Los coeficientes de las diferencias se acotan por $10M$. Reducir módulo la base desde la coordenada inferior impide que una desigualdad formal se confunda con una igualdad. Las identidades de cubo y simetría utilizan aún menos términos.
== Controles y límites
#tab((33%,67%),[*Archivo*],[*Qué comprueba*],
[#raw("Seis.lean")],[El lema de seis a partir de la alternativa para el punto omitido, la unicidad de parejas y ternas y la existencia de un punto exterior a cada terna.],
[#raw("Diametro.lean") y #raw("Interseccion.lean")],[La contradicción del ciclo con las inclusiones y la fórmula de la intersección como hipótesis. El paso desde los filtros numéricos usa #raw("TreintaDos.lean") de Q.],
[#raw("Puente.lean")],[Deduce la inclusión y cierra el ciclo a partir de las cuatro alternativas de residuos y las formas de grados tres y cuatro. La reducción a esas alternativas se justifica en la página 6.],
[#raw("contraste.cpp")],[Por separado, recorre los 346 104 conjuntos de ocho enteros con mínimo cero y máximo hasta 24. Obtiene 244 cubos y tres excepciones, a escalas 1, 2 y 3.])
La clasificación simbólica se apoya en el razonamiento escrito y en Python. El contraste acotado sirve para detectar errores. La exhaustividad de la búsqueda general merece revisión independiente.
#text(size:10.5pt,fill:gray)[Antecedentes del proyecto en #link("https://github.com/sivouyair/erdos-963-dissociation/tree/v0.2.0")[GitHub v0.2.0]. Véanse A y su anexo, E, pp. 4, 6 y 9, y Q, pp. 7–8. No se atribuye prioridad bibliográfica a la caracterización.]
