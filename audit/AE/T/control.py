"""Controles directos para la nota T. No se importa el código de búsqueda."""
from itertools import combinations, product
if not __debug__: raise RuntimeError("Se requieren aserciones")
coeffs = [c for c in product((-1,0,1), repeat=5) if sum(c)==3]

def free(t):
    return all(len({sum(q) for q in combinations(t,r)}) == len(list(combinations(t,r)))
               for r in range(2,len(t)//2+1))

def check(X):
    rows = [(sum(t), {sum(x*y for x,y in zip(c,t)) for c in coeffs})
            for t in combinations(X,5) if free(t)]
    assert len({s for s,D in rows})>=2
    I = set.intersection(*(D for s,D in rows))
    # Una excepción admisible z está en alguna lista y obliga v=z+s.
    V = {z+s for z in set.union(*(D for s,D in rows)) for s,D in rows}
    M = max(len(set.intersection(*(D|{v-s} for s,D in rows))) for v in V)
    return tuple(sorted(I)), M

forms = [
    ((0,1,2,3,4,5,6,8),tuple(range(9,16)),8),
    ((0,1,2,3,4,5,7,8),(6,9,10,11,12,13,14),8),
    ((0,1,2,3,4,6,7,8),tuple(range(10,15)),6),
    ((0,1,3,4,5,7,8,11),(12,15,16,19,20),6),
    ((0,2,3,4,5,7,8,10),(9,12,14,15,17),6),
    (tuple(range(9)),tuple(range(10,15)),6),
]
for X,I,M in forms:
    assert not any(free(t) for t in combinations(X,6))
    assert check(X)==(I,M)
print('Cinco listas excepcionales y progresión de nueve verificadas')
P=tuple(range(9))
T=next(q for q in combinations(P,5) if free(q))
ext={x+y-z for x,y in combinations(T,2) for z in T if z not in (x,y)}-set(P)
for w in ext:
    X=P+(w,)
    assert any(free(t) for t in combinations(X,6)) or check(X)[1]<5
print('Extensiones de la progresión comprobadas',len(ext))
for a,b,c in combinations(range(1,10),3):
    X={a*i+b*j+c*k for i,j,k in product(range(2),repeat=3)}
    if len(X)!=8:continue
    I,M=check(X)
    s=a+b+c
    assert len(I)<=9 and all(z-s in X or 2*z==3*s for z in I)
print('Control de cubos con generadores entre 1 y 9 superado')
A=tuple(range(1,22))+(24,25,27)
def disjoint_sums(T):
    seen={0}
    for x in T:
        nxt={x+y for y in seen}
        if seen & nxt:return False
        seen |= nxt
    return True
assert len(A)==24 and disjoint_sums((1,2,4,8,16))
assert not any(disjoint_sums(q) for q in combinations(A,6))
print('Ejemplo de 24 sin seis disociados verificado')
