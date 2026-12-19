from itertools import combinations,permutations
from math import gcd
def planos(P):
 # Todas las coordenadas baricéntricas, sin preferir el orden de los puntos.
 for (a,b),(c,d),(e,f) in permutations(P,3):
  D=(c-a)*(f-b)-(d-b)*(e-a)
  if not D:continue
  yield D,[((x-a)*(f-b)-(y-b)*(e-a),(c-a)*(y-b)-(d-b)*(x-a)) for x,y in P]
def firma(P):
 def normal(D,Q):
  g=gcd(D,*(v for p in Q for v in p))
  return (abs(D)//g,tuple(sorted((x//g,y//g) for x,y in Q)))
 return min(normal(D,Q)for D,Q in planos(P)if D>0)
def cabe(A,P):
 D,Q=next(planos(P))
 for u,v,w in permutations(A,3):
  if {D*u+(v-u)*x+(w-u)*y for x,y in Q}=={D*t for t in A}:return True
 return False
def comparar(file1,file2):
 P={};Q={};N=set();M=set()
 for l in open(file1):
  n,d,*A=map(int,l.split())
  if n!=12:continue
  if d==1:N.add(tuple(A));continue
  X=list(zip(A[::2],A[1::2]))
  P[firma(X)]=X
 for l in open(file2):
  d,*A=map(int,l.split())
  if d==1:M.add(tuple(A));continue
  def vec(a):
   x=(a+32768)%65536-32768
   return x,(a-x)//65536
  X=list(map(vec,A))
  Q[firma(X)]=X
 print('Planos distintos AQ y U',len(P),len(Q),'comunes',len(P.keys()&Q.keys()))
 assert P.keys()==Q.keys()
 print('Numéricas AQ y U',len(N),len(M),'comunes',len(N&M))
 L=set()
 for A in sorted(N|M):
  if not any(cabe(A,X)for X in P.values()):L.add(A)
 print('Fuera de los planos',len(L),'faltan en AQ',len(L-N),'faltan en U',len(L-M))
 assert L<=M and L<=N
 with open('minimo','w') as out:
  for l in open(file1):
   n,d,*A=map(int,l.split())
   if n==13 or d==2 or tuple(A)in L:out.write(l)
if __name__=='__main__':
 import sys
 comparar(*sys.argv[1:])
