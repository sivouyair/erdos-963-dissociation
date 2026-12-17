if not __debug__:raise RuntimeError("Ejecutar sin -O")
from itertools import combinations as co
from math import gcd
from collections import Counter
def norm(A):
 a,b=min(A),max(A)
 g=gcd(*(x-a for x in A))
 return min(tuple(sorted((x-a)//g for x in A)),tuple(sorted((b-x)//g for x in A)))
def libre(t):
 s=[sum(z)for z in co(t,len(t)//2)]
 return len(s)==len(set(s))
def filas(A):
 for t in co(A,5):
  if not libre(t):continue
  s=sum(t)
  D={a-b for a in t for b in t}
  Q={a+b for a,b in co(t,2)}
  for x in t:
   Q.update(s-x-2*y for y in t if x!=y)
   for a,b in co(t,2):
    if x!=a and x!=b:D.add(2*(a+b)-s+x)
  yield D,Q
def tabla(A):
 F=list(filas(A))
 d=set.intersection(*(x for x,y in F))
 s=set.intersection(*(y for x,y in F))
 m=set()
 for p in set.union(*(x for x,y in F))-d:
  if p>0:
   for q in set.intersection(*(y for x,y in F if p not in x))-s:m.add((p,q))
 return {v for v in d if v>0},s,m
def cortes(A):
 R=65536
 def vec(v):
  x=(v+R//2)%R-R//2
  return x,(v-x)//R
 C=[vec(v)for v in A]
 assert max(abs(v) for a in C for v in a)<R//12
 V={0}
 # Se incluyen las comparaciones que pueden hacer perder libertad.
 for x,y in filas(A):
  V.update(x);V.update(y)
 for t in co(A,5):
  if libre(t):V.update(sum(t)-x for x in t)
 lines=set()
 for a,b in co(V,2):
  x,y=vec(a-b);g=gcd(x,y)
  if x<0 or (x==0 and y<0):g=-g
  lines.add((y//g,-x//g))
 for x,y in lines:
  W={x*u+y*v for u,v in C}
  if len(W)==12:yield norm(W)
def listas(path):
 L=set();F=set()
 for l in open(path):
  d,*A=map(int,l.split())
  if d==1:L.add(tuple(A))
  else:
   assert d==2
   F.add(tuple(A))
 print('Listas y familias',len(L),len(F))
 info=Counter()
 for A in F:
  D,S,M=tabla(A)
  info[len(D),len(S),len(M)]+=1
  L.update(cortes(A))
 print('Genéricos',info,'listas finales',len(L))
 return L
if __name__=='__main__':
 import sys
 L=listas(sys.argv[1])
 for A in sorted(L):
  print(*A,file=sys.stdout)
