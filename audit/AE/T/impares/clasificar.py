"""Nota T. Espacios de formas lineales sobre Q. Todos los cálculos son enteros."""
from itertools import combinations as co, permutations as perm
from math import gcd
from collections import Counter
import sys
if not __debug__:raise RuntimeError("Activar las aserciones")
inverse='--inverso' in sys.argv

def prim(v):
 g=gcd(*v)
 if next((x for x in v if x),0)<0:g=-g
 return tuple(x//g for x in v) if g else v

def normal(v):
 w=sorted(v)
 return prim(min(tuple(x-w[0] for x in w),tuple(w[-1]-x for x in reversed(w))))

def independent(t):
 return len({x+y for x,y in co(t,2)})==len(t)*(len(t)-1)//2

def D(t):
 s=sum(t)
 return {s-x-y for x,y in co(t,2)}|{s-2*x for x in t}

def cube(t):
 a,b=t[1:3]
 return any(tuple(sorted((0,a,b,c,a+b,a+c,b+c,a+b+c)))==t for c in t[3:5])

def pairs(t):
 for x,y,z,w in co(t,4):
  yield x+y-z-w
  yield x+z-y-w
  yield x+w-y-z

def cut(b,e):
 i=next(j for j,x in enumerate(e) if x)
 return tuple(prim(tuple(e[i]*x-e[j]*y for x,y in zip(r,b[i])))for j,r in enumerate(b)if i!=j)

def pack(b):
 M=max(abs(x)for r in b for x in r)
 base=128*M+1
 t=tuple(sum(y*base**j for j,y in enumerate(col))for col in zip(*b))
 def dec(n):
  v=[]
  for _ in b:
   y=(n+base//2)%base-base//2
   v.append(y)
   n=(n-y)//base
  assert not n and max(map(abs,v))<=60*M
  return prim(v)
 return t,dec

def roots():
 # Permutar los cinco índices reduce 4060 ternas a 47 representantes.
 ext=[(x,y,z)for x,y in co(range(5),2)for z in range(5)if z!=x and z!=y]
 seen=set()
 cases=list(co(ext,3))
 for r in (reversed(cases) if inverse else cases):
  if r in seen:continue
  for p in perm(range(5)):
   seen.add(tuple(sorted((min(p[x],p[y]),max(p[x],p[y]),p[z])for x,y,z in r)))
  yield tuple(tuple(int(i==j) for j in range(5))+tuple((i==x)+(i==y)-(i==z) for x,y,z in r) for i in range(4))
 assert len(seen)==4060

def stats(t,bad=None):
 # Si bad es un conjunto, registrar los cortes para cada fallo.
 tests=[]
 for q in co(t,5):
  if not independent(q):continue
  tests.append((sum(q),D(q)))
  if bad is not None:bad.update(pairs(q))
 if inverse:tests.reverse()
 a,u=tests[0]
 j,w=next((s,e)for s,e in tests if s!=a)
 if bad is not None:bad.add(a-j)
 free=[];exc=[]
 for x in u|w:
  holes=[(s,e) for s,e in tests if x not in e]
  if not holes:free.append(x);continue
  s,e=holes[0]
  if bad is not None:bad.update(x-y for y in e)
  second=next(((g,l) for g,l in holes if g!=s),None)
  if second:
   if bad is not None:
    g,l=second
    bad.add(g-s)
    bad.update(x-y for y in l)
  else:exc.append(x+s)
 if bad is not None:bad.update(x-y for x,y in co(set(exc),2))
 return tuple(sorted(free)),len(free)+max(Counter(exc).values(),default=0)

def six():
 # Seis con parejas distintas y dos ternas complementarias de igual suma.
 G={((1,0,-1,0,0,0),(0,1,-1,0,0,0),(0,0,0,1,0,-1),(0,0,0,0,1,-1))}
 for d in (4,3,2,1):
  print('Seis, dimensión y familias',d,len(G),flush=True)
  H=set()
  for b in G:
   t,dec=pack(b)
   if not independent(t):continue
   bad=set()
   if d==1:
    assert stats(t)[1]<=2
   else:
    tests=[D(q) for q in co(t,5)]
    if inverse:tests.reverse()
    possible=0
    for x in tests[0]|tests[1]:
     holes=[e for e in tests if x not in e]
     if len(holes)<2:possible+=1
     else:
      for e in holes[:2]:bad.update(x-y for y in e)
    assert possible<=2
   for e in {dec(x)for x in bad}:
    v=cut(b,e)
    H.add((normal(v[0]),)if d==2 else v)
  G=H

def sieve(g,n):
 # El primer quinteto se mantiene libre en las ramas de dimensión mayor que uno.
 passed=set()
 for d in range(len(next(iter(g))),0,-1):
  print('Tamaño, dimensión y familias',n,d,len(g),flush=True)
  H=set()
  for b in g:
   if d==1:
    t=b[0]
    if n==8 and cube(t):continue
    if any(independent(q)for q in co(t,6)):continue
    if stats(t)[1]>=5:passed.add(b)
    continue
   t,dec=pack(b)
   if len(set(t))<n or not independent(t[:5]):continue
   q=next((q for q in co(t[::-1]if inverse else t,6)if independent(q)),None)
   if q is not None:bad=set(pairs(q))
   else:
    if n==8 and cube(tuple(x-min(t)for x in sorted(t))):continue
    bad=set()
    common,m=stats(t,bad)
    if m>=5:
     assert n==8 and d==2 and m==5 and len(common)<5
     passed.add(b)
   for e in {dec(x)for x in bad}:
    assert any(e)
    v=cut(b,e)
    if d==2:
     r=v[0]
     if len(set(r))==n and independent(r[:5]):H.add((normal(r),))
    else:H.add(v)
  g=H
 return passed

def grow(group):
 for b in group:
  t,_=pack(b)
  i=next(q for q in co(range(len(t)),5) if independent(tuple(t[j]for j in q)))
  for j,k in co(i,2):
   for l in i:
    if l==j or l==k:continue
    x=t[j]+t[k]-t[l]
    if x in t:continue
    # Reordenar para conservar el quinteto elegido en las primeras posiciones.
    order=i+tuple(h for h in range(len(t))if h not in i)
    if len(b)==1:yield (normal(t+(x,)),)
    else:yield tuple(tuple(r[h]for h in order)+(r[j]+r[k]-r[l],)for r in b)

def main():
 six()
 g=set(roots())
 assert len(g)==47
 h=sieve(g,8)
 exceptions=[]
 print('Familias de ocho retenidas por dimensión',sorted(Counter(map(len,h)).items()))
 for b in sorted(h):
  if len(b)>1:continue
  v=b[0];C,m=stats(v)
  if len(C)>=5 or m>=6:
   assert len(C)<=7
   print('Ocho',v,C,m)
   if m>=7:exceptions.append(v)
 assert len(exceptions)==2
 for n in (9,10):
  g=set(grow(h))
  h=set()
  for d in (2,1):
   r={b for b in g if len(b)==d}
   if r:h.update(sieve(r,n))
  if n==9:
   assert h=={(tuple(range(9)),)}
   v=next(iter(h))[0]
   C,m=stats(v)
   assert len(C)==5
   print('Nueve',v,C,m)
   exceptions.append(v)
  else:assert not h
 print('Sin diez con cinco valores ampliados')
 with open('casos.txt','w')as f:
  for r in exceptions:print(*r,file=f)
if __name__=='__main__':main()
