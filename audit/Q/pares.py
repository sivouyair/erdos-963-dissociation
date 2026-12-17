"""Prueba finita por estratos racionales. Python 3.10+, sin bibliotecas externas."""
from itertools import combinations as choose
from math import gcd, comb
if not __debug__: raise RuntimeError("Se requieren las aserciones")

def primitive(x):
    g=gcd(*x)
    assert g
    if next(t for t in x if t)<0:g=-g
    return tuple(t//g for t in x)

def diff(x,y):
    return tuple(a-b for a,b in zip(x,y))

def cross(x,y):
    a,b,c=x
    d,e,f=y
    return (b*f-c*e,c*d-a*f,a*e-b*d)

def dot(x,y): return sum(a*b for a,b in zip(x,y))

# B > máximo dígito en valor absoluto. La primera coordenada no
# nula impide que un polinomio entero de estos coeficientes se anule.
def digits(x):
    a=(x+16)%32-16
    b=((x-a)//32+16)%32-16
    c=(x-a-32*b)//1024
    assert max(map(abs,(a,b,c)))<=8
    return a,b,c

def D(P):
    return set(P)|{x+y-z for x,y in choose(P,2) for z in P if z not in (x,y)}

def L(P):
    return {x+y for x,y in choose(P,2)}|{sum(P)-2*x for x in P}

def H(P):return {sum(P)-x for x in P}

def free(P):return len({x+y for x,y in choose(P,2)})==comb(len(P),2)

def reps(T):
    sets=[set(T), {x+y for x,y in choose(T,2)}]
    if len(T)==5:sets.append({a+b for a in T for b in T})
    for f in (D,L,H):
        sets.append(set().union(*(f(P) for P in choose(T,4))))
    planes={primitive(digits(x-y)) for S in sets for x,y in choose(S,2)}
    yield (1,9,81)
    for a in planes:yield cross(a,(1,129,129**2))
    for a,b in choose(planes,2):yield cross(a,b)

def cases(n):
    base=(0,1,32,1024)
    seen=set()
    for E in choose(sorted(D(base)-set(base)-{33}),n-5):
        T=base+(33,)+E
        C=list(map(digits,T))
        for v in reps(T):
            R=tuple(dot(x,v) for x in C)
            if len(set(R))<n or not free(R[:4]):continue
            if any(free(Q) for Q in choose(R,5)):continue
            S=sorted(R)
            A=primitive([x-S[0] for x in S])
            A=min(A,tuple(A[-1]-x for x in A[::-1]))
            if A not in seen:seen.add(A);yield A

def check(R):
    i=len(R)
    Ps=[P for P in choose(R,4) if free(P)]
    assert len({sum(P)for P in Ps})>=2
    if i==5 and len(set.intersection(*(H(P)for P in Ps)))==3:assert R==(0,1,2,3,4)
    assert len(set.intersection(*(H(P)for P in Ps)))<=(3 if i==5 else 0)
    k=min(len(L(P)&L(Q)) for P,Q in choose(Ps,2))
    d=min(len(D(P)) for P in Ps)
    assert 10<=d<=16
    U=set.union(*(L(P)for P in Ps))
    assert sum(len({sum(P) for P in Ps if s not in L(P)})<=1 for s in U)<={5:9,6:6,7:3}[i]
    assert k<={5:7,6:5,7:3}[i]
    assert k+d<={5:21,6:19,7:16}[i]
    return k,d,k+d

if __name__=="__main__":
    for i in (5,6,7):
        data=[check(R) for R in cases(i)]
        print(i,len(data),tuple(map(max,zip(*data))),flush=True)
