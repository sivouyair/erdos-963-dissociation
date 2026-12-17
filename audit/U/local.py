from familias import *
def filas5(A):
 for t,(_,D) in zip((q for q in co(A,5) if libre(q)),filas(A)):
  s=sum(t)
  yield D,{s-x for x in t},{s-a-b for a,b in co(t,2)}|{s-2*x for x in t}
def cortes5(A):
 V={0}
 for x,y in filas(A):V.update(x)
 for a,b,c in filas5(A):V.update(a|b|c)
 for T in co(A,5):V.add(sum(T))
 R=65536
 def vec(v):
  x=(v+R//2)%R-R//2
  return x,(v-x)//R
 C=[vec(v)for v in A]
 assert max(abs(v)for a in C for v in a)<R//12
 lines=set()
 for a,b in co(V,2):
  x,y=vec(a-b);g=gcd(x,y)
  if x<0 or (x==0 and y<0):g=-g
  lines.add((y//g,-x//g))
 for x,y in lines:
  W={x*u+y*v for u,v in C}
  if len(W)==len(A):yield norm(W)
def casos(path):
 F=set();L=set()
 for l in open(path):
  d,*A=map(int,l.split())
  if d==1:L.add(tuple(A))
  else:
   assert d==2; F.add(tuple(A))
 for A in sorted(F):L.update(cortes5(A))
 print('Familias y rectas',len(F),len(L),flush=True)
 return sorted(F|L)
