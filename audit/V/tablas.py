"""Recalcula las envolventes de las páginas 6 y 9 por particiones."""
from itertools import combinations, product
from contraste import K,R,permitted,acceptable,walk,I
if not __debug__:raise RuntimeError('Activar aserciones')
def parts(n):return [(f,n-f) for f in range((n+1)//2,14)]
U={8:9,9:5,10:4,11:0,12:0,13:0}
one={11:11,12:7,13:3}
two={11:15,12:11,13:5}
def b4(f,w):
 if f>=11:return 0
 return (5 if f==8 else 0)+((5 if w==8 else 0) if w>=8 else 18-w)
def b3(f,w):
 bounds=[U[f]+37-w]
 if w>=8:bounds.append(U[f]+U[w])
 if f>=11:bounds.append(max(0,one[f]+1-w))
 if (f,w)==(10,7):bounds.append(4+16)
 if f+w==16 and f in (9,10):bounds.append(U[f]+39-2*(f-7)-w)
 return min(bounds)
def fixed(f,w,h):
 if f==w==11:return 0
 if f>=11:return max(0,two[f]+1-w)
 assert h+w>=24
 return U[f]+U[w]
for n in range(15,23):
 C=parts(n)
 m=max(b3(*p)for p in C)
 k=max(b4(*p)for p in C)
 assert m<=K[n] and k<=R[n]
 print('Tamaño',n,'directas',m,k,end='')
 if n>=18:
  h,c=[(16,13),(15,10),(14,10),(9,6),(9,2)][n-18]
  r=max(fixed(*p,h)for p in C)
  assert r<=c
  print(' fijas',h,r,end='')
 print()
# P = (-a-b, -b, 0, b), con cálculo formal de los vectores.
P=((-1,-1),(0,-1),(0,0),(0,1))
forms={tuple(sum(x*y for x,y in zip(row,c)) for row in zip(*P))
       for c in product((-1,0,1),repeat=4) if sum(c)==1}
assert len(forms)==13
print('Formas de grado uno en P',len(forms))
# Sensibilidad de una fila. La relajación es solo una prueba del filtro.
A=(42,39,22,33)
W=(20,39,22,16,22,0,0,17)
assert not list(walk(A)) and acceptable(A)
old=I[39]
I[39]=max(old,22+K[22])
try:
 assert W in list(walk(A))
 print('Si se relaja el límite de 17 a 22 reaparece',W)
finally:I[39]=old
