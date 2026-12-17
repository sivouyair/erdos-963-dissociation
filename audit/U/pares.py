from familias import *
def cliques(Y,k,ok):
 if not k:yield ();return
 for i,y in enumerate(Y):
  if len(Y)-i<k:break
  for U in cliques([z for z in Y[i+1:]if ok(y,z)],k-1,ok):
   yield (y,)+U
def grupos(A,k,generic=False):
 D,S,M=tabla(A)
 assert len(D)+len(S)<k-1 or (len(A)==12 and len(D)+len(S)==10 and k==11)
 if len(D)+len(S)==10:
  assert D==set(range(1,9))|{10} and S in ({11},{13})
  print("Diez",A,D,S,flush=True)
 if not generic:M={(p,q)for p,q in M if (p+q)%2}
 Y={q+j*p for p,q in M for j in (1,-1)}
 Y=Y|{y+2*j*d for y in Y for d in D for j in (1,-1)}|{2*s-y for y in Y for s in S}
 def ok(x,y):
  if (y-x)%2:return False
  p=(y-x)//2;q=(x+y)//2
  return p in D or q in S or (p,q)in M
 return list(cliques(sorted(Y),k,ok))
def especificos(A):
 D,S,M=tabla(A)
 Y={q+j*p for p,q in M for j in (1,-1)}
 Y=Y|{y+2*j*d for y in Y for d in D for j in (1,-1)}|{2*s-y for y in Y for s in S}
 R=65536
 def vec(v):
  x=(v+R//2)%R-R//2
  return x,(v-x)//R
 C=[vec(v)for v in A]
 assert max(abs(v) for a in C for v in a)<R//128
 V=Y|{y+2*j*d for y in Y for d in D for j in (1,-1)}|{2*s-y for y in Y for s in S}
 lines=set()
 for a,b in co(V,2):
  x,y=vec(a-b);g=gcd(x,y)
  if x<0 or (x==0 and y<0):g=-g
  lines.add((y//g,-x//g))
 for x,y in lines:
  W={x*u+y*v for u,v in C}
  if len(W)==12:yield norm(W)
if __name__=='__main__':
 L=listas('doce.txt')
 for l in open('doce.txt'):
  d,*A=map(int,l.split())
  if d!=2:continue
  G=grupos(A,11,True)
  assert all(set(B)&{2*x for x in A} for B in G)
  L.update(especificos(A))
 print('Especiales',len(L),flush=True)
 n=0
 for A in sorted(L|{tuple(range(13))}):
  k=23-len(A)
  G=grupos(A,k)
  n+=len(G)
  if G:print(A,len(G),G[:1],flush=True)
  for B in G:
   T=tuple(2*x for x in A)+tuple(B)
   assert any(libre(z) for z in co(T,7))
 print('Sin supervivientes en',n,'casos')
 assert n==129
 assert all(not libre(T) for T in co(range(22),7))
 print('En los primeros 22 enteros no hay siete libres.')
