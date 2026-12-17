"""Caso 5+4 del residuo propio. Aritmética entera y racional exacta."""
from pares import *
from fractions import Fraction

def candidates(R):
    Ps=[P for P in choose(R,4) if free(P)]
    hc=set.intersection(*(H(P) for P in Ps))
    U=set.union(*(L(P)for P in Ps))
    K={s for s in U if len({sum(P) for P in Ps if s not in L(P)})<=1}
    return hc,K

def exceptions():
    T=(0,1,32,1024,33)
    C=list(map(digits,T))
    U=set.union(*(L(P) for P in choose(T,4)))
    sets=[set(T),{x+y for x,y in choose(T,2)},U,set.union(*(H(P)for P in choose(T,4)))]
    planes={primitive(digits(x-y)) for S in sets for x,y in choose(S,2)}
    # Comprobar si K* es progresión requiere preservar también las ternas.
    planes.update(primitive(digits(x+y-2*z)) for x,y in choose(U,2) for z in U if x+y!=2*z)
    def test(v):
        R=tuple(dot(x,v)for x in C)
        if len(set(R))<5 or not free(R[:4]):return
        hc,K=candidates(R)
        if len(hc)+len(K)<9:return
        if len(hc)+len(K)==9 and len({b-a for a,b in zip(sorted(K),sorted(K)[1:])})>1:return
        S=sorted(R)
        A=primitive([x-S[0]for x in S])
        return min(A,tuple(A[-1]-x for x in A[::-1]))
    assert test((1,9,81)) is None
    for a in planes:assert test(cross(a,(1,129,129**2))) is None
    return {R for a,b in choose(planes,2) if (R:=test(cross(a,b)))}

# Pares (a,b) representan a + b*delta.
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]
def forms(Q):
    pairs=[add(x,y) for x,y in choose(Q,2)]
    S=(sum(x for x,y in Q),sum(y for x,y in Q))
    degree={sub(S,x)for x in pairs}|{sub(sub(S,x),x)for x in Q}
    return pairs,degree

def roots(x,A):
    for y in A:
        a,b=sub(x,y)
        if b:yield Fraction(-a,b)

def bound(R,J,limit=5):
    hc,K=candidates(R)
    vals={(x,0)for x in hc}|{(s,1) for s in set.intersection(*({x+t for x in K}for t in J))}
    if len(vals)<=limit:return 0
    F=[(x,0) for x in R]+[(t,1)for t in J]
    # Basta un prefijo de pruebas que deje <=5 candidatos genéricos.
    critical=set()
    generic=vals.copy()
    for Q in choose(F,5):
        pairs,degree=forms(Q)
        if len(set(pairs))<10:continue
        for x,y in choose(pairs,2):critical.update(roots(x,[y]))
        for x in generic-degree:critical.update(roots(x,degree))
        generic&=degree
        if len(generic)<=limit:break
    assert len(generic)<=limit
    for t in critical:
        def ev(x):return x[0]*t.denominator+x[1]*t.numerator
        A=list(map(ev,F))
        if len(set(A))!=len(A):continue
        V=set(map(ev,vals))
        for Q in choose(A,5):
            if not free(Q):continue
            S=sum(Q)
            V&={S-x-y for x,y in choose(Q,2)}|{S-2*x for x in Q}
            if len(V)<=limit:break
        assert len(V)<=limit,(R,J,t,V)
    return len(critical)

if __name__=='__main__':
    for R in sorted(exceptions()):
        hc,K=candidates(R)
        # J es una traslación de cuatro puntos de -K, módulo traslación.
        Js={tuple(x-B[0] for x in B) for B in choose(sorted(-s for s in K),4)}
        print(R,len(Js),sum(bound(R,J)for J in sorted(Js)),flush=True)
