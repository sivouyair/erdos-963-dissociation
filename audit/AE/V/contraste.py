"""Segundo recorrido, sin elegir una clase máxima ni identificar rotaciones."""
from itertools import product
from math import prod
if not __debug__:raise RuntimeError('Activar aserciones')
K=dict(enumerate([50,39,33,20,13,9,8,2,0],14))
R=dict(enumerate([21,16,15,11,10,9,8,0,0],14))
def splits(n,M):
 return [(n-j,j)for j in range(1,n//2+1)if n-j<=M]
J={a:max(R[x]+(44 if y>=14 and x>=15 else 57)-y for x,y in splits(a,22)) for a in range(27,45)}
I={a:max(K[x]+K[y] for x,y in splits(a,22)) for a in range(36,45)}
after={a:max(I[x]+I[y] for x,y in splits(a,44)) for a in range(80,89)}
def own(n):return 6 if n==14 else max(0,19-n)
def cap(f,w,v):
 if f>=17 and w>=13:left=own(f)
 elif f>=19:left=18-w
 else:left=own(f)+(own(w)if w>=14 else 24-w)
 right=86-v if w<7 else max(0,60+R[f]-w-v)
 if v>=27:right=min(right,44-v)
 elif v==26:right=min(right,22)
 elif v>=23:right=min(right,28)
 return left+right
prev={a:max(cap(f,w,v) for u,v in splits(a,44)for f,w in splits(u,22)) for a in range(54,89)}
def cap_c(a):
 if a<=44:return 88
 return max(0,53-a)
def acceptable(A):
 for i,a in enumerate(A):
  if A[(i+2)%4]>cap_c(a) or A[(i+1)%4]>after.get(a,88) or A[i-1]>prev.get(a,88):return False
 return True
def halves(a,c):
 m=44 if c<9 else 22
 return [x for x in range(a+1) if min(x,a-x)==0 or max(x,a-x)<=m]
def permitted(a,b,c,d,x,y,z):
 h=c-z
 v=a-x
 if c<9:return a<45 or v!=0 or y==b
 if v==0:
  if a>=23 and y<b:
   if h>(1 if a>=30 else 8):return False
   if z and a>=27 and b-y+z-1>J[a]:return False
  if a>=41 and h>=34 and y>18:return False
  return a<36 or z<2 or y<=I[a]
 if v<7 or x<14:return True
 if h>=22 or (x>=15 and v>=8 and z>=14 and z+v>=50):
  if y>K[x]:return False
 bound={18:(16,13),19:(15,10),20:(14,10),21:(9,6),22:(9,2)}
 if x in bound:
  fixed,upper=bound[x]
  if h>=fixed and y>upper:return False
 if x==17 and d>=9 and y<b and h>=18 and (z or h>=22) and y>18:return False
 if x>=21 and v+z>=33 and z>=3 and (h or v>=17) and y>9:return False
 return True
def walk(A):
 a,b,c,d=A
 P,Q,R0,S=[halves(A[i],A[(i+2)%4])for i in range(4)]
 # Para cada elección de las dos mitades opuestas se preparan máscaras de
 # las otras dos clases. Cada par de posiciones a distancia cuatro se prueba junto.
 def mask(a,b,c,d,x,z,Y):
  out=0
  for y in Y:
   if permitted(a,b,c,d,x,y,z) and permitted(a,b,c,d,a-x,b-y,c-z):
    out |= 1<<y
  return out
 # y,t determinan las elecciones admisibles de z y de la segunda mitad de a.
 back={}
 for y,t in product(Q,S):
  Z=mask(b,c,d,a,y,t,R0)
  if Z:
   X=mask(d,a,b,c,t,b-y,P)
   if X:back[y,t]=(X,Z)
 if not back:return
 for x,z in product(P,R0):
  Y=mask(a,b,c,d,x,z,Q)
  if not Y:continue
  T=mask(c,d,a,b,z,a-x,S)
  if not T:continue
  while Y:
   y=(Y&-Y).bit_length()-1
   Y&=Y-1
   U=T
   while U:
    t=(U&-U).bit_length()-1
    U&=U-1
    X,Z=back.get((y,t),(0,0))
    if X>>(a-x)&1 and Z>>z&1:yield (x,y,z,t,a-x,b-y,c-z,d-t)
if __name__=='__main__':
 rows=0
 volume=0
 result=[]
 for a in range(89):
  for c in range(cap_c(a)+1):
   for b in range(max(0,136-a-c-88),min(88,136-a-c)+1):
    d=136-a-b-c
    A=(a,b,c,d)
    if not acceptable(A):continue
    rows+=1
    volume+=prod(len(halves(A[i],A[(i+2)%4]))for i in range(4))
    result.extend(walk(A))
 print("Cuaternas ordenadas",rows)
 print("Divisiones antes de las máscaras",volume)
 print("Supervivientes",result)
 assert result==[(17,)*8]
