from clasificar import *
def rref(b):
 a=list(b);k=0
 for j in range(len(a[0])):
  if k==len(a):break
  i=next((i for i in range(k,len(a)) if a[i][j]),None)
  if i is None:continue
  a[k],a[i]=a[i],a[k]
  u=a[k]
  for i,v in enumerate(a):
   if i!=k and v[j]:a[i]=prim(tuple(u[j]*x-v[j]*y for x,y in zip(v,u)))
  k+=1
 return tuple(a)
def signed(t):
 # normalized A odd residue 1, B residue 5 times first. t contains oriented points
 g=gcd(*t)
 r=t[0]//g
 return r%2==1 and all((x//g-r)%8==0 for x in t)
def relations(k):
 # vectors on k in A, 6-k in B
 from itertools import product
 return [w for w in product((-1,0,1),repeat=6) if sum(map(bool,w)) in [4,6] and next(v for v in w if v)>0 and (sum(w)+4*sum(w[k:]))%8==0]
relations=[relations(i)for i in range(7)]
def dis(q):
 S={0}
 for x in q:
  u={x+y for y in S}
  if S&u:return False
  S|=u
 return True
def blocking(A,B):
 for j in (2,3,4,5,6):
  for w in co(B,j):
   for v in co(A,6-j):
    if dis(v+w):return v+w,6-j
 raise AssertionError((A,B))
def extend(b,stats):
 d=len(b)
 if d==1 and not signed(b[0]):return
 t,dec=pack(b)
 if len(set(map(abs,t)))!=len(t) or 0 in t:return
 bad=set()
 for q in co(t,6):
  if independent(q):
   bad=set(pairs(q));break
 if not bad:
  tests=[(q,D(q)|{-sum(q)})for q in co(t,5)if independent(q)]
  q,y=tests[0]
  bad.update(pairs(q))
  for x in y.copy():
   miss=next(((p,L)for p,L in tests if x not in L),None)
   if miss is None:continue
   y.remove(x)
   if d>1:
    p,L=miss
    bad.update(pairs(p))
    bad.update(x-z for z in L)
  y={-x for x in y if x and abs(x) not in set(map(abs,t))}
  if d==1:
   y={x for x in y if (x//gcd(*t)-5*(t[0]//gcd(*t)))%8==0}
  for w in co(sorted(y),15-len(t)):
   if len(set(map(abs,w)))<len(w):continue
   q,k=blocking(t,w)
   stats[d]+=1
   if d>1:
    for v in relations[k]:bad.add(sum(x*y for x,y in zip(q,v)))
 if d<=1:return
 for r in {dec(x) for x in bad}:
  assert any(r)
  V=cut(b,r)
  if d==2:
   if signed(V[0]):yield V
  else:yield rref(V)
def solve(G):
 stats=Counter()
 while G:
  d=len(next(iter(G)))
  print('Dimensión y familias',d,len(G),flush=True)
  G={v for b in G for v in extend(b,stats)}
 print('Selecciones descartadas o ramificadas',sorted(stats.items()),flush=True)
if __name__=='__main__':
 b=tuple(zip(*[(1,i,j,k)for i in [0,1]for j in [0,1]for k in [0,1]]))
 print('Cubos')
 solve({b})
 T=[tuple(map(int,l.split()))for l in open('casos.txt')]
 assert len(T)==3
 print('Excepciones y progresión de nueve')
 solve({((1,)*len(x),x)for x in T})
