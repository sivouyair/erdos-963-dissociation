"""Comprobación explícita de las familias de once. Vectores enteros sin empaquetar."""
from itertools import combinations as co
from math import gcd
from collections import defaultdict,Counter
from bases import parse,canon,canon3,simple,det
if not __debug__:raise RuntimeError("Activar aserciones")
def neg(x):return tuple(-a for a in x)
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def pos(x):return max(x,neg(x))
def twice(x):return add(x,x)
def halves(x,y):
 for v in (add(x,y),sub(x,y)):
  assert all(i%2==0 for i in v)
  yield pos(tuple(i//2 for i in v))
def sets(A):
 z=(0,)*len(A[0]); R=[]
 for q in co(A,4):
  L={z}
  for x in q:L|={add(x,y)for y in L}
  if len(L)==16:R.append({pos(sub(x,y))for x,y in co(L,2)})
 K=set.intersection(*R); U=set.union(*R)
 assert len(set(A))==11 and K==set(A)
 # Clasificar valores por la máscara de cuaternas donde no aparecen.
 miss={x:sum(1<<i for i,L in enumerate(R)if x not in L) for x in U}
 M=defaultdict(set)
 for p,q in co(U-K,2):
  if miss[p]&miss[q]:continue
  h,k=pos(add(p,q)),pos(sub(p,q))
  M[h].add(k);M[k].add(h)
 return K,U,M,miss
def cuts(A,stats):
 n=len(A[0])
 K,U,M,miss=sets(A)
 bad=set()
 def line(r):
  if not any(r):return
  g=gcd(*r);bad.add(pos(tuple(x//g for x in r)))
 def allpairs(S):
  for u in S:line(u)
  for u,v in co(S,2):line(add(u,v));line(sub(u,v))
 allpairs(U)
 allpairs(M)
 for x,Y in M.items():
  if len(Y)<2 or x in {twice(v)for v in K}:continue
  stats['repetidos',n]+=1
  if n==3:
   assert all(i%2==0 for i in x)and all(tuple(3*int(i==j)for i in range(3))in K for j in range(3))
   continue
  assert n==2
  def compatible(y,z):
   p,q=halves(y,z)
   for v in (p,q):
    if v not in U:
     for t in U:line(add(v,t));line(sub(v,t))
   return p in K or q in K or (p in U and q in U and not (miss[p]&miss[q]))
  pool=sorted((Y|{pos(add(x,twice(u)))for u in K}|{pos(sub(x,twice(u)))for u in K})-{x,(0,0)})
  # Búsqueda por eliminación de un vértice con pocos vecinos.
  nbr={w:set()for w in pool}
  for y,z in co(pool,2):
   if compatible(y,z):nbr[y].add(z);nbr[z].add(y)
  def possible(P,m):
   if m==0:return True
   while len(P)>=m:
    u=min(P,key=lambda t:len(nbr[t]&P))
    P=P-{u}
    if possible(P&nbr[u],m-1):return True
   return False
  assert not possible(set(pool),13)
 return bad
def main():
 L={parse(l)for l in open('families')if l.startswith('familia')}
 assert all(len(a)==11 and len(a[0])in(2,3)for a in L)
 B={canon(a) for a in L if len(a[0])==2}
 T={canon3(a) for a in L if len(a[0])==3}
 print('Iniciales',len(B),len(T),flush=True)
 stats=Counter()
 for A in sorted(T):
  for r in cuts(A,stats):
   i=next(i for i,x in enumerate(r)if x)
   P=simple(tuple(v[j]*r[i]-v[i]*r[j]for j in range(3)if j!=i)for v in A)
   if (0,0)not in P and len(set(P))==11:B.add(canon(P))
 print('Dos parámetros',len(B),flush=True)
 C=set()
 for A in sorted(B):
  for r in cuts(A,stats):
   X=sorted(abs(det(v,r)) for v in A)
   if X[0] and len(set(X))==11:
    g=gcd(*X)
    C.add(tuple(x//g for x in X))
 D={tuple(map(int,l.split()))for l in open('lines')}
 print('Familias, directas, unión',len(C),len(D),len(C|D))
 print('Máximos formales repetidos',stats['repetidos',2],stats['repetidos',3])
 with open('nuevas','w')as f:
  for t in sorted(C|D):print(*t,file=f)
if __name__=='__main__':main()
