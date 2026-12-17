"""Enumeración de L y L* para cinco y seis puntos sin cinco libres."""
from itertools import combinations as pairs
from math import gcd
def add(u,v):return tuple(a+b for a,b in zip(u,v))
def sub(u,v):return tuple(a-b for a,b in zip(u,v))
def dot(u,v):return sum(a*b for a,b in zip(u,v))
def det(u,v):return tuple(u[i-2]*v[i-1]-v[i-2]*u[i-1] for i in range(3))
def primitive(x):
 d=gcd(*x)
 if next((a for a in x if a),0)<0:d=-d
 return tuple(i//d for i in x) if d else x
def sample(points):
 A={add(x,y) for x,y in pairs(points,2)}
 B=set()
 L=A.copy()
 for P in pairs(points,4):
  s=tuple(map(sum,zip(*P)))
  B.add(s)
  for x in P:L.add(sub(s,add(x,x)))
 normals={primitive(sub(u,v))for G in (points,B,L,set(points)|{sub(add(x,y),z)for x,y in pairs(points,2)for z in points if z not in (x,y)})for u,v in pairs(G,2)}-{(0,0,0)}
 for h in [None]+sorted(normals):
  for i in range(1,2*len(normals)+2):
   v=(1,i,i*i)
   if h is not None:v=det(h,v)
   if all(dot(k,v) for k in normals if k!=h):
    yield v
    break
  else:raise ArithmeticError()
 yield from {primitive(det(h,k))for h,k in pairs(normals,2)}
def free(P):return len({x+y for x,y in pairs(P,2)})==len(P)*(len(P)-1)//2
def case(X):
 if len(set(X))<len(X) or not free(X[:4]) or any(map(free,pairs(X,5))):return None
 F=[(sum(P),{x+y for x,y in pairs(P,2)}|{sum(P)-2*x for x in P}) for P in pairs(X,4) if free(P)]
 assert len({s for s,l in F})>=2
 k=sum(len({s for s,l in F if t not in l})<=len(X)-5 for t in set.union(*(L for s,L in F)))
 e=min(len(set(Q)|{x+y-z for x,y in pairs(Q,2) for z in Q if z not in (x,y)})for Q in pairs(X,4)if free(Q))
 return k,e
if not __debug__:raise RuntimeError('Ejecutar sin -O')
Q=((0,0,0),(1,0,0),(0,1,0),(0,0,1))
F=Q+(add(Q[1],Q[2]),)
options={sub(add(x,y),z)for x,y in pairs(Q,2)for z in Q if z not in (x,y)}-set(F)
for n in (5,6):
 results=[]
 for extra in pairs(sorted(options),n-5):
  P=F+extra
  for v in sample(P):
   val=case(tuple(dot(v,x)for x in P))
   if val is not None:results.append(val)
 print(n,len(results),sorted(set(results)))
 assert all(k<=(12-n) and (k<=(5 if n==5 else 3) or e<=13) for k,e in results)
