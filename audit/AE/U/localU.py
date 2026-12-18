from local import casos,filas5,co
from collections import defaultdict
from functools import lru_cache
if not __debug__:raise RuntimeError('Se necesitan las aserciones')
def test(X):
 rows=list(filas5(X))
 from random import Random
 Random(963).shuffle(rows)
 n=len(rows)
 allrows=(1<<n)-1
 cover=[defaultdict(int) for _ in range(3)]
 for i,row in enumerate(rows):
  for k,V in enumerate(row):
   for x in V:cover[k][x]|=1<<i
 A,B,C=cover
 def index(P):return (P&-P).bit_length()-1
 @lru_cache(None)
 def hit(P,k):
  if not P:return True
  if not k:return False
  return any(hit(P&~B[x],k-1) for x in rows[index(P)][1])
 @lru_cache(None)
 def conflicts(i):
  return sum(1<<j for j in range(i+1,n) if len(rows[i][2]&rows[j][2])<7)
 @lru_cache(None)
 def sparse(P,other):
  # Los pares incompatibles deben ser tocados por un mismo valor de B.
  L=None
  while P:
   i=index(P);P&=P-1
   Q=P&conflicts(i)
   while Q:
    j=index(Q);Q&=Q-1
    if not other:return False
    U=rows[i][1]|rows[j][1]
    L=U if L is None else L&U
    if not L:return False
  return True
 def allowed(P,k,other):
  return hit(P,k) or sparse(P,other)
 assert not allowed(allrows,3,True)
 assert all(not allowed(allrows^m,1,False) for m in C.values())
 totals=[sum(b)//4 for a,b,c in rows]
 assert all(len(b)==5 and sum(b)%4==0 for a,b,c in rows)
 for m in C.values():
  P=allrows^m
  S=set()
  while P and len(S)<3:
   S.add(totals[index(P)]);P&=P-1
  assert len(S)==3
 return sum(allowed(allrows^m,3,True) for m in A.values()),sum(hit(allrows^m,1) for m in A.values())
if __name__=='__main__':
 for size,src in [(13,None),(12,'doce.txt'),(11,'once.txt')]:
  L=casos(src) if src else [tuple(range(13))]
  from multiprocessing import Pool
  with Pool(4) as pool:res=pool.map(test,L,chunksize=10)
  assert max(x for x,y in res)<={11:17,12:13,13:7}[size]
  print(size,len(L),[max(V) for V in zip(*res)],flush=True)
