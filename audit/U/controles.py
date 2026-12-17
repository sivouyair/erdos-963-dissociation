"""Controles adicionales que no necesitan la generación de referencias."""
from pares import grupos
from familias import co, libre
from itertools import product
from math import comb
if not __debug__:raise RuntimeError('Activar aserciones')
for p,q in [(15,2),(16,1),(21,1)]:
 c=[sum((-1)**j*comb(q,j)*comb(p,k-j) for j in range(min(k,q)+1))for k in range(p+q+1)]
 holes=[i for i,x in enumerate(c)if x==0]
 assert holes==([11]if p==21 else [])
 print("Rejilla",p,q,"ceros",holes)
# Los grados corresponden a representar p, q, p-q, p+q sobre el conjunto base.
for n,r,expected in [(6,-3,[-3]),(6,9,[]),(6,-12,[4]),(6,6,[6]),(7,9,[-7]),(7,5,[5]),(7,-3,[-3])]:
 assert [i for i in range(-n,n+1) if (i-r)%16==0]==expected
assert [pow(-3,i,32)for i in range(8)]==[1,29,9,5,17,13,25,21]
print('Grados y residuos comprobados')
assert not grupos(tuple(range(13)),11)
print('Progresión de trece frente a once, sin grupos')
for path in ['once.txt','doce.txt']:
 n=0
 for line in open(path):
  dim,*X=map(int,line.split())
  assert len(X)==len(set(X)) and dim in (1,2)
  assert not any(libre(q)for q in co(X,6))
  n+=1
 print('Listas sin seis libres',path,n)
