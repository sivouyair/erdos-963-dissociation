#set document(title:"Erdős 963 · Siete libres entre veintitrés enteros",author:"NoelSilva · Dirección del proyecto")
#let navy=rgb("#172e45")
#let teal=rgb("#00665d")
#let muted=rgb("#486176")
#set page(paper:"a4",margin:(top:24mm,bottom:23mm,x:23mm),header: [
#set text(size:9pt,weight:"bold",fill:teal)
ERDŐS 963 #h(1fr) NOTA AQ   /   LIBERTAD AFÍN
#v(-5pt)#line(length:100%,stroke:0.7pt+teal)],footer:context [
#line(length:100%,stroke:0.5pt+muted)
#set text(size:9pt,fill:muted)
VERSIÓN PARA REVISIÓN   ·   18 DIC 2026 #h(1fr) #counter(page).display()   /   #counter(page).final().first()])
#set text(font:"Libertinus Serif",size:12.6pt,lang:"es",fill:navy)
#set par(leading:0.68em,spacing:0.81em,justify:true)
#show heading.where(level:1): set text(size:19pt,fill:navy)
#show heading.where(level:2): set text(size:14pt,fill:teal)
#show raw: set text(size:10pt)
#show link: set text(fill:teal)
#let key(body)=block(width:100%,fill:rgb("#e8f4f1"),stroke:(left:2.2pt+teal),inset:10pt,body)
#let tab(cols,..entries) = {
 set text(size:11.9pt)
 set par(justify:false,leading:0.44em)
 table(columns:cols,stroke:none,inset:4.5pt,fill:(_,j)=>if j==0 {rgb("#d4e9e7")} else if calc.odd(j){rgb("#f1f5f8")},..entries)
}
#text(size:23pt,weight:"bold")[Siete libres entre veintitrés enteros]
#v(3pt)
#text(size:14pt,fill:teal)[Auditoría de AE, secciones S y U · Prueba asistida por ordenador]
== 1. Qué se obtuvo
#key[*Proposición en revisión.* Todo conjunto de 23 enteros distintos contiene siete elementos cuyas 35 sumas de tres elementos son distintas. El umbral es exacto. El conjunto $\{0,1,…,21\}$ no contiene tal selección.]

En una selección de $k$ puntos, llamamos *libertad afín* a la ausencia de dos subconjuntos distintos de igual cardinalidad y de igual suma. Basta probar los subconjuntos de tamaño $floor(k/2)$. Una colisión de mayor tamaño se reduce tomando complementos. Si el tamaño es menor, cancelamos lo común y completamos ambos lados con los mismos puntos hasta alcanzar el tamaño requerido.

Esta condición es más débil que la disociación. Por ejemplo, al contener cero, el primer septeto de abajo tiene la misma suma en el subconjunto vacío y en el formado solo por cero. Esas dos cardinalidades son diferentes.

== El caso extremo se puede comprobar directamente
#tab((29%,25%,24%,22%),[Conjunto],[Tamaño buscado],[Selecciones],[Libres],
[$\{0,…,6\}$],[5],[21],[0],
[$\{0,…,12\}$],[6],[1 716],[0],
[$\{0,…,21\}$],[7],[170 544],[0],
[$\{0,…,22\}$],[7],[245 157],[2])
En la última fila, las dos únicas selecciones son
$ \{0,1,2,10,16,19,22\}, quad \{0,3,6,12,20,21,22\}. $
La reflexión $x mapsto 22-x$ intercambia ambas. Para probar el resultado en cualquier conjunto, las páginas siguientes clasifican los posibles contraejemplos sin imponer un diámetro máximo.

#text(size:10.8pt,fill:muted)[NoelSilva inició y dirigió el proyecto mediante instrucciones. ChatGPT y Codex de OpenAI generaron los argumentos, el código y la redacción. NoelSilva no ha verificado personalmente la prueba. Se solicita revisión independiente. Texto bajo CC BY 4.0 y código bajo MIT.]
#pagebreak()
= 2. División y reducción a dos repartos
Una relación equilibrada tiene coeficientes en $\{-1,0,1\}$ cuya suma es cero. Es exactamente lo que resulta al cancelar los términos comunes de dos sumas con igual cardinalidad. Denotemos por $D_j(Q)$ el conjunto de combinaciones ternarias sobre $Q$ cuyos coeficientes suman $j$, sin exigir que el valor de la combinación sea cero.

== Dividir por paridad sin perder información
Trasladamos un elemento a cero y dividimos por el máximo común divisor de las diferencias. Esto preserva las relaciones equilibradas. Quedan pares e impares. Podemos elegir el lado mayor $A$ como el par trasladando de nuevo, y llamamos $B$ al impar.

Si faltan $K$ libres en la unión, cada lado carece de $K-1$ libres. En efecto, añadir a una selección libre un solo punto del otro lado conserva la libertad. Para comprobarlo, se traslada primero al lado elegido de manera que sus elementos sean pares. Una relación que usase el punto añadido tendría suma impar.

#tab((17%,24%,26%,33%),[Tamaño],[$K$ excluido],[Máximo por lado],[Repartos a probar],
[12],[6],[7],[$6+6$, $7+5$],
[13],[6],[7],[$7+6$],
[14],[6],[7],[$7+7$],
[23],[7],[13],[$12+11$, $13+10$])
Los máximos de la tabla se prueban en secuencia. El primer control excluye ocho sin cinco libres. El segundo excluye catorce sin seis. El último necesita solo los lados mayores de tamaños 12 y 13.

== La condición de pareja
Fijemos $K-2$ puntos libres $Q$ de $A$ y dos puntos diferentes $x,y$ de $B$. Bajo la hipótesis de exclusión debe haber una relación equilibrada en los $K$ puntos. No puede usar solo uno de los impares por paridad, y omitir ambos contradice la libertad de $Q$. Según los signos de los dos impares se obtiene
#key[$ x-y in D_0(Q) quad "o" quad x+y in D_2(Q). $]
Si fijamos $y$ como primer impar, esta disyunción produce una lista finita de candidatos a $x$. Para $K=7$ el conjunto $Q$ tiene cinco elementos y basta probar a lo sumo $51+30$ formas por ancla, antes de descartar repeticiones.
#pagebreak()
= 3. Cómo cubrir enteros de tamaño arbitrario
Representamos un punto por un vector entero $v$ que significa $v dot t$ para parámetros racionales desconocidos $t$. Las operaciones de traslación y escala permiten recuperar coordenadas enteras. La libertad formal se comprueba comparando vectores de sumas. Una igualdad de vectores persiste al evaluar los parámetros. Una desigualdad puede convertirse en igualdad y ese es el riesgo que se debe controlar.

== Qué sucede si una selección deja de ser libre
Cuando una selección formalmente libre tendría que ser dependiente para que existiera el contraejemplo, se ramifica sobre todas sus diferencias equilibradas no nulas $r$. En la rama $r dot t=0$ se elige $i$ con $r_i≠0$ y se reemplaza cada vector $v$ por las coordenadas
$ (r_i v_j-r_j v_i)_(j≠i). $
La fórmula resulta de despejar $t_i$ y multiplicar por $r_i$. Abarca todo el núcleo salvo una escala común irrelevante. Se reinicia la búsqueda con la referencia proyectada. La dimensión baja en uno y una referencia con dos puntos idénticos se descarta. En una dimensión una ecuación no nula solo deja la realización colapsada.

== Primer control, de cinco a ocho puntos
Entre cinco puntos hay cuatro libres. En orden creciente, omitir el primero o el segundo da al menos una cuaterna libre, pues en las dos opciones no puede coincidir a la vez la suma de extremos con la de interiores.

Partimos de cuatro libres $P$, representados por cero y tres vectores coordenados. Si se excluyen cinco libres, cada extra $x$ debe pertenecer a $D_1(P)$, pues una relación en los cinco ha de usarlo. Al añadir un extra se prueban todas las cuaternas anteriores con él. Si algún quinteto es formalmente libre, se generan las ramas anteriores sobre la referencia original. Al proyectar se conserva la exigencia de libertad de $P$.

#tab((25%,18%,19%,19%,19%),[Dimensión],[Bases],[Seis],[Siete],[Ocho],
[3],[1],[2],[0],[0],
[2],[7],[44],[1],[0],
[1],[52],[514],[10],[0])
Se cuentan listas formales tras normalizar dentro de cada dimensión. Pueden solaparse bajo especialización. Ninguna alcanzó ocho. Las listas de seis y siete alimentan el paso siguiente.
#pagebreak()
= 4. Cómo añadir el segundo lado
Elegimos un modelo del lado mayor $A$, trasladamos un miembro al origen y añadimos un parámetro libre para un punto $y$ del otro lado. La referencia es ahora $(A,y)$. Para $K=6$ se utilizan los modelos de seis y siete de la página 3. Para $K=7$ se usan los modelos de la página siguiente.

== Por qué basta una lista finita de candidatos
Se toma una selección formalmente libre $Q_0$ de $K-2$ puntos del lado mayor. La hay por los umbrales ya demostrados. Antes de usarla se generan todas las ramas donde $Q_0$ pierde su libertad. En las demás realizaciones cualquier otro punto impar está en
$ (y+D_0(Q_0)) union (D_2(Q_0)-y). $
Se retiran las coincidencias formales con puntos de la referencia. Para cada candidato se prueba la condición de pareja con $y$ frente a todas las selecciones $Q$ formalmente libres del tamaño requerido.

Si falla para una de ellas, toda realización válida debe hacer que $Q$ deje de ser libre o que se cumpla una de las dos igualdades de pareja. Se proyecta en cada uno de esos núcleos y se vuelve a empezar. No hace falta imponer todas las condiciones al mismo tiempo. Una sola condición fallida da una lista exhaustiva de ramas necesarias.

== Cómo se comprueban los grupos
Se recorren en orden fijo los subconjuntos de candidatos. Cada pareja nueva pasa la misma prueba. Se comprueban también los grupos de $K$ con al menos tres puntos del segundo lado. Si se reúnen $K-1$ puntos de ese lado, se exige directamente su dependencia. Las pruebas que solo involucran puntos anteriores ya se hicieron al añadirlos. Cuando una selección prohibida resulta formalmente libre, se proyectan todas sus relaciones equilibradas posibles.

Una rama termina si aun tomando todos los candidatos restantes no se alcanzaría el tamaño pedido. Las formas distintas que se igualan al evaluar solo reducen el número de puntos disponibles. En una dimensión se divide por el máximo común divisor y se exige $A$ par e $y$ impar. Es una condición necesaria porque el origen está en $A$ y el divisor de la referencia realizada es impar. En dimensiones superiores se omite este filtro.

#key[*Cobertura.* Un contraejemplo concreto sigue una rama de dimensión menor en el primer fallo formal que requiere una igualdad adicional, o llega a una lista completa. La inducción en la dimensión y el recorrido exhaustivo dentro de cada dimensión cubren ambas posibilidades.]
#pagebreak()
= 5. Dos familias y trece listas de doce
La búsqueda no encontró catorce puntos sin seis libres. Para trece, solo quedó la progresión aritmética. Para doce, al eliminar solapamientos, se obtuvieron dos familias de dos parámetros y trece listas numéricas. Cada una de estas descripciones se entiende salvo traslación y escala no nula.

== Dos familias completas
Una fila $(a,b)$ del modelo significa el punto $a u+b v$. Los vectores se dan aquí por niveles de $b$. Solo cuentan las evaluaciones con doce puntos distintos.
#tab((17%,38%,45%),[$b$],[$a$ en la familia I],[$a$ en la familia II],
[0],[$0,2$],[$-4,-3,-2,-1,0,1$],
[1],[$-4,-2,0,2$],[$-5,-4,-3,-2,-1,0$],
[2],[$-6,-4,-2,0$],[—],
[3],[$-6,-4$],[—])
La segunda familia consiste en dos progresiones de seis con el mismo paso. Las representaciones del archivo #raw("minimo") se comprueban directamente comparando sumas de tres vectores en cada sexteto. Se hace lo mismo con las trece listas y la progresión de trece.

== Qué pasa con los distintos recuentos
#tab((34%,22%,22%,22%),[Método],[Numéricas],[Planos sin repetir],[Fuera de ambos],
[AE, sección U],[97],[2],[13],
[AQ, directo],[88],[2],[13],
[AQ, inverso],[90],[2],[13])
Para comparar dos modelos planos se toman todas las ternas ordenadas no colineales como sistemas de coordenadas afines y se normalizan las coordenadas baricéntricas por determinantes. Para una lista numérica, basta fijar un triángulo del modelo y ensayar las imágenes ordenadas de sus tres vértices. Esas imágenes determinan una función afín.

El control exige *igualdad de los dos conjuntos completos*. La mera inclusión podría aceptar una proyección que colapsa puntos. Tras este control coinciden exactamente las trece excepciones numéricas de los tres recorridos. El archivo de U actúa como contraste. Las listas que se envían al último cálculo proceden de AQ.
#pagebreak()
= 6. Resultado del último recorrido
En $12+11$ se examinan las dos familias y las trece listas numéricas. En $13+10$ se usa la progresión de trece. Se aplica de nuevo la página 4, ahora con $K=7$. La tabla cuenta referencias tras proyectar y normalizar. La columna de candidatos cuenta cuántas conservan suficientes puntos al comparar cada candidato solo con el ancla.
#tab((22%,18%,20%,23%,17%),[Orden],[Dimensión],[Referencias],[Candidatos],[Completas],
[Directo],[3],[2],[1],[0],
[Directo],[2],[366],[184],[0],
[Directo],[1],[2 298],[1 433],[0],
[Inverso],[3],[2],[1],[0],
[Inverso],[2],[360],[184],[0],
[Inverso],[1],[2 299],[1 443],[0])
Los recorridos invierten el orden de los extras iniciales, las selecciones centrales del filtro de parejas y los candidatos. Comparten código y reglas. La coincidencia es un control de sensibilidad al orden. La búsqueda de AE emplea otra clasificación, que también se volvió a ejecutar para doce puntos.

== Control directo sobre los 129 casos de U
En la ruta anterior sobrevivían a la prueba de parejas 118 conjuntos para $12+11$ y 11 para $13+10$. Se reconstruyeron los 129 y se buscó en cada uno un septeto comprobando las sumas de cada cardinalidad con enteros de precisión arbitraria. Se guardó un testigo para cada conjunto. La línea uno, por ejemplo, admite $\{-7,-5,-3,0,1,7,22\}$.

== Consecuencia y alcance
Las dos divisiones posibles se agotan sin contraejemplo. La página 1 aporta los ejemplos que muestran la optimalidad de los tres umbrales. El resultado se extiende a reales distintos. Se escriben sus coordenadas en una base racional finita, se eliminan denominadores comunes y se evalúa cada vector en potencias sucesivas de un entero. Basta evitar las raíces de los finitos polinomios no nulos de diferencias de sumas. Así se preservan todas las igualdades pertinentes.

#key[AQ revisa los umbrales locales de AE, S y U. La prueba propuesta para 512 reales requiere además otros argumentos. No hay formalización integral de AQ en Lean. El problema general queda fuera de esta nota.]
