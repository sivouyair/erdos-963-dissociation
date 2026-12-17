"""Control de N, pp. 3–4. No importa código ni tablas de las notas."""
from itertools import product, combinations as choose
from math import gcd
from functools import lru_cache
if not __debug__:raise RuntimeError("Se requieren las aserciones")
@lru_cache(None)
def signs(n,d):
 return [v for v in product((-1,0,1),repeat=n) if sum(v)==d]
def vals(seq,d):
 return {sum(a*b for a,b in zip(seq,v)) for v in signs(len(seq),d)}
def free(T):
 r=len(T)//2
 return len({sum(v) for v in choose(T,r)})==[6,10,20][len(T)-4]
def standard(T):
 s=sorted(T);l=[x-s[0] for x in s];g=gcd(*l)
 return min(tuple(x//g for x in l),tuple((l[-1]-x)//g for x in reversed(l)))
def check(T):
 G=[Q for Q in choose(T,4) if free(Q)]
 assert len({sum(Q)for Q in G})>=2
 S=[sum(Q)for Q in G]
 F={d:[vals(Q,d)for Q in G]for d in (1,2,3)}
 core={d:set.intersection(*lst)for d,lst in F.items()}
 A={}
 for d,lst in F.items():
  miss={z:sum(1<<i for i,X in enumerate(lst) if z not in X)for z in set.union(*lst)}
  A[d]=miss
 masks=[sum(1<<i for i,w in enumerate(S)if w==s)for s in set(S)]
 def one(m):
  return any((b&m)==m for b in masks)
 star={d:{x for x,m in M.items()if one(m)}for d,M in A.items()}
 n=len(T);k=len(core[2]);h=len(core[3]);b=len(star[2])
 if n==5:
  assert h<=3 and (h!=3 or T==(0,1,2,3,4))
  assert k<=5 or (k==7 and min(map(len,F[1]))<=13)
  return h,k
 assert h==0
 pairs=sum(one(A[1][x]&A[3][y])for x in A[1].keys()-star[1]for y in A[3].keys()-star[3])
 c=len(star[1])+len(star[3])+pairs//(10-n)
 if n==6:
  assert b<=6 and b+c<=20
  return b,b+c
 assert b<=3 and k==1 and c<=12
 assert any(len(set.intersection(*U))==1 for U in choose(F[2], min(5,len(G))))
 return b,c

# Codificación de las tres coordenadas a, b, c en base 256.
# Cada punto tiene coordenadas entre -1 y 1. Aun en las diferencias
# de dos combinaciones de cuatro términos, cada dígito tiene módulo ≤ 8.
def coeff(t):
 a=(t+128)%256-128;t=(t-a)//256
 b=(t+128)%256-128
 return a,b,(t-b)//256
def strata(V):
 # Se fija a=1, permitido al ser distinto de 0. Líneas en (b,c).
 lines=set()
 for D in V:
  for p,q in choose(sorted(D),2):
   a,b,c=coeff(p-q)
   assert max(map(abs,(a,b,c)))<=8
   if b or c:
    g=gcd(a,b,c)
    lines.add((a//g,b//g,c//g))
 # Punto genérico, punto genérico sobre cada línea y todos los cruces.
 yield 1,100,10000
 for a,b,c in lines:
  if c: yield c,1000*c,-a-1000*b
  else: yield b,-a,1000*b
 for (a,b,c),(d,e,f) in choose(lines,2):
  if b*f!=e*c: yield b*f-e*c,c*d-f*a,e*a-b*d
def instances(n):
 base=(0,1,256,65536)
 rest=sorted(vals(base,1)-set(base)-{257})
 seen=set()
 for extra in choose(rest,n-5):
  P=(*base,257,*extra)
  # Cada estrato conserva igualdad de puntos, de sumas de cuatro
  # y de todos los valores de igual grado sobre cualquier cuaterna.
  V=[set(P),{sum(Q)for Q in choose(P,4)}]
  V+=[set.union(*(vals(Q,d)for Q in choose(P,4)))for d in (1,2,3)]
  V.append({x+y for x in P for y in P})
  C=list(map(coeff,P))
  for u,v,w in strata(V):
   L=tuple(a*u+b*v+c*w for a,b,c in C)
   if len(set(L))!=n or not free(L[:4]):continue
   if any(free(Q)for Q in choose(L,5)):continue
   t=standard(L)
   if t not in seen:seen.add(t);yield t
def ten():
 # Generación alternativa por todas las relaciones equilibradas de seis.
 R=1000
 T=(0,1,2,4,R)
 E=sorted({e for e in vals(T,1) if abs(e)>500 and e!=R})
 assert len(E)==18 and all(abs(abs(e)-R)<=7 for e in E)
 def family():
  yield 1000,1
  for d in (2,4,6,8,10):
   for b in range(-70,71):
    if gcd(b,d)==1:yield b,d
 valid=set();tests=0
 for b,d in family():
  W=[(e%R if e%R<500 else e%R-R)*d+(b if e>0 else -b)for e in E]
  P={j*d for j in range(5)}|{b}
  for Q in choose(sorted(set(W)-P),4):
   X=tuple(sorted(P.union(Q)))
   tests+=1
   if any(free(A) for A in choose(X,6)):continue
   valid.add(standard(X))
 for T in valid:
  assert not set.intersection(*(vals(Q,3)for Q in choose(T,5) if free(Q)))
 print('10 | pruebas con puntos distintos',tests,'| normalizadas admisibles',len(valid))
for n in (5,6,7):
 results=[check(t)for t in instances(n)]
 print(n,'| listas normalizadas',len(results),'| máximos por columna',tuple(map(max,zip(*results))),flush=True)
ten()
