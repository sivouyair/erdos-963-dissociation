"""Representantes bajo permutaciones y cambios de signo de los cuatro ejes."""
from itertools import combinations,permutations,product
def normal(v):
    return v if next(i for i in v if i)>0 else tuple(-i for i in v)
def familia(n):
    formas=sorted({normal(t) for t in product([-1,0,1],repeat=4) if sum(map(abs,t))==3})
    pendientes=set(combinations(formas,n))
    while pendientes:
        X=min(pendientes)
        yield X
        for sigma in permutations(range(4)):
            for signos in product((-1,1),repeat=4):
                pendientes.discard(tuple(sorted(normal(tuple(t[i]*s for i,s in zip(sigma,signos))) for t in X)))
if __name__=='__main__':
    for n in (1,2,3):
        for X in familia(n):print(n,*sum(X,()))
