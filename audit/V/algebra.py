from math import comb
from itertools import product
from collections import defaultdict
if not __debug__: raise RuntimeError("Se necesitan aserciones")
for p,q in [(16,4),(50,6),(16,5),(19,3),(36,1),(15,2),(15,1),(16,1),(21,1),(30,5),(77,7),(13,4)]:
 zeros=[k for k in range(p+q+1) if not sum((-1)**j*comb(p,k-j)*comb(q,j) for j in range(min(k,q)+1))]
 print(p,q,'ceros',zeros)
 assert not any(b==a+1 for a,b in zip(zeros,zeros[1:]))
 if (p,q)in [(16,4),(50,6),(16,5),(15,2),(16,1)]: assert not zeros
 if (p,q)in [(21,1),(19,3)]:assert 6 not in zeros
# Producto homogéneo en q,u,t por convolución de monomios.
P={(0,0,0):1}
for v in [(1,1,1)]*31+[(1,1,-1)]*5+[(1,-1,0),(1,0,-1)]:
 Q=defaultdict(int)
 for e,c in P.items():
  for j,m in enumerate(v):
   if m:Q[tuple(x+int(i==j) for i,x in enumerate(e))]+=m*c
 P=Q
coeff=[P[i,31-i,7] for i in range(32)]
assert all(coeff)
print('Grado 38, t^7',coeff)
# En el producto de los primeros 36 factores, se seleccionan j copias de t.
def term(j,k):
 return sum((-1)**i*comb(5,i)*comb(31,j-i) for i in range(min(5,j)+1))* (comb(36-j,k) if k>=0 else 0)
for i in range(32):
 assert coeff[i]==term(7,i-2)-term(7,i-1)-term(6,i-1)+term(6,i)
for n in (5,6,7,8):
 print('Términos',n,[sum(sum(t)==j for t in product((-1,0,1),repeat=n))for j in range(1,n+1)])
# Reducciones para la clase de residuo normalizado 1.
def degrees(k,m,y):return [j for j in range(-k,k+1)if (j-y)%m==0]
assert [degrees(8,16,y)for y in (-3,9,5)]==[[-3],[-7],[5]]
assert [degrees(7,16,y)for y in (-3,9,-12,6)]==[[-3],[-7],[4],[6]]
assert [pow(-3,i,32)for i in range(9)]==[1,29,9,5,17,13,25,21,1]
print('Residuos verificados')
