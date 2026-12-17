"""Erdős 963. Cálculo sobre once magnitudes y las catorce impares."""
from collections import Counter,defaultdict
from fractions import Fraction
from itertools import combinations,product
from math import gcd
from pathlib import Path
from sys import argv
if not __debug__:
    raise RuntimeError("Activar las aserciones de Python")
# Restricción de las formas lineales al núcleo de las filas de once.cpp.
def simple(A):
    return tuple(sorted(max(v,tuple(-x for x in v)) for v in A))
def parse(s):
 m,v=s.split(':')
 m=list(map(int,m.split()[1:]))
 M=[m[i:i+4] for i in range(0,len(m),4)]
 ps=[next(j for j in range(4) if r[j]) for r in M]
 A=[]
 for a in v.split():
    w=list(map(int,a[:-1].split(',')))
    for j,r in zip(ps,M):
        w=[x*r[j]-w[j]*b for x,b in zip(w,r)]
    A.append(tuple(x for i,x in enumerate(w) if i not in ps))
 g=gcd(*(x for v in A for x in v))
 return simple([tuple(x//g for x in v)for v in A])

def det(x,y):return x[0]*y[1]-x[1]*y[0]
def cross(x,y):return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def canon(A):
 B=list(combinations(A,2))
 m=max(abs(det(x,y)) for x,y in B)
 def rep(x,y):
    V=[(det(x,v),det(y,v)) for v in A];g=gcd(*(t for v in V for t in v))
    return simple([(i//g,j//g)for i,j in V])
 return min(rep(x,y) for x,y in B if abs(det(x,y))==m for x,y in [(x,y),(y,x)] for y in [y,tuple(-i for i in y)])
def canon3(A):
 B=[]
 for x,y,z in combinations(A,3):
    D=[cross(x,y),cross(y,z),cross(z,x)]
    k=abs(sum(x*y for x,y in zip(z,D[0])))
    if not k:continue
    V=[tuple(sum(x*y for x,y in zip(v,w))for w in D) for v in A]
    g=gcd(*(t for v in V for t in v))
    B.append((k,simple([tuple(i//g for i in v) for v in V])))
 return max(B)[1]

# R(T) es el conjunto de diferencias positivas entre sumas.
def kernel(A):
 R=[]
 for T in combinations(A,4):
    S=[0]
    for x in T:S.extend([s+x for s in S])
    if len(set(S))!=16:continue
    R.append({abs(x-y) for x,y in combinations(S,2)})
 K=set.intersection(*R); U=set.union(*R)
 M=set()
 for p in min(R,key=len)-K:
    Z=set.intersection(*(t for t in R if p not in t))-K
    for q in Z:M.add(tuple(sorted((p,q))))
 return K,M,U

def ok6(B):
 def rec(S,i,n):
    if not n:return True
    for j in range(i,len(B)-n+1):
        T={x+B[j] for x in S}
        if not T&S and rec(T|S,j+1,n-1):return True
    return False
 return rec({0},0,6)
def cliques(Y,ok,k):
    if k==0:
        yield ()
        return
    for i,x in enumerate(Y):
        if len(Y)-i<k:break
        for T in cliques([y for y in Y[i+1:] if ok(x,y)],ok,k-1):
            yield (x,)+T

def trad(A,Z,stats):
    S=(0,)+Z
    for T in combinations(S,6):
        R=set()
        for e in product((-1,0,1),repeat=6):
            if not any(e):continue
            t=sum(e);z=sum(a*b for a,b in zip(T,e))
            if not t and not z:break
            if t:R.add(Fraction(-z,t))
        else:break
    else:raise ValueError(Z)
    stats["traslaciones"]+=1
    for t in R:
        k=t.denominator
        if k%2:continue
        F=tuple(abs(t.numerator+k*x) for x in S)
        if len(set(F))<14:continue
        stats["admisibles"]+=1
        assert ok6(F+tuple(k*x for x in A)),(A,Z,t)

def verify(A,stats):
 K,M,U=kernel(A)
 M={p for p in M if sum(p)%2}
 stats['A']+=1
 if len(K)>=13:
    for Z in cliques(sorted(K),lambda x,y:y-x in K,13):
        trad(A,Z,stats)
 def ok(x,y):
    p,q=(y-x)//2,(y+x)//2
    return p in K or q in K or (p,q) in M
 L=max([max(K)]+[q for p,q in M])
 X=set(range(27,4*L,2)) if len(K)>=13 else {p+q for p,q in M if p+q>=27}
 for x in X:
    Y={abs(x-2*a) for a in K if a<x}|{q-p for p,q in M if q+p==x}
    if len(Y)<13:continue
    stats['x']+=1
    for Z in cliques(sorted(Y),ok,13):
        stats['Z']+=1
        if ok6(Z+(x,)):continue
        stats['Z5']+=1
        if not ok6(tuple(2*t for t in A)+Z+(x,)):
            raise ValueError((A,Z,x))

# Codificación de los vectores mediante base equilibrada, sin redondeo.
def form(A):
 n=len(A[0]);b=128*max(abs(x) for v in A for x in v)+1
 B={abs(sum(x*b**i for i,x in enumerate(v))) for v in A}
 K,M,U=kernel(B)
 assert K==B
 def vec(x):
    v=[]
    for i in range(n):
        t=(x+b//2)%b-b//2
        v.append(t);x=(x-t)//b
    assert x==0
    return tuple(v)
 L=set()
 def add(x):
    if not x:return
    v=vec(abs(x))
    g=gcd(*v)
    L.add(tuple(i//g for i in v))
 def compare(S):
    for x,y in combinations(S|{0},2):
        add(x+y);add(x-y)
 compare(U)
 D=defaultdict(set)
 for p,q in M:
    D[p+q].add(q-p)
    D[q-p].add(q+p)
 compare(set(D))
 for x,Z in D.items():
    if len(Z)<2 or x in {2*a for a in K}:continue
    if n==3:
        assert all(i%2==0 for i in vec(x)) and all(tuple(3*int(i==j)for i in range(3)) in A for j in range(3))
        continue
    Y=Z|{abs(x+s*2*a)for a in K for s in (-1,1)}
    Y-={0,x}
    def ok(y,z):
        p=abs(y-z)//2;q=(y+z)//2
        assert (y+z)%2==0
        return p in K or q in K or (p,q) in M
    # Conservar la compatibilidad de cada par.
    for y,z in combinations(Y,2):
        for p in [abs(y-z)//2,(y+z)//2]:
            if p not in U:
                for u in U:add(p-u);add(p+u)
    for C in cliques(sorted(Y),ok,13):
        raise ValueError(('clique',A,x,C))
 return L


def generar(familias,numeros):
    L={parse(l) for l in open(familias) if l.startswith('familia')}
    assert all(len(a)==11 and len(a[0]) in (2,3) for a in L)
    B={canon(a) for a in L if len(a[0])==2}
    T={canon3(a) for a in L if len(a[0])==3}
    print('Familias iniciales en dos y tres parámetros',len(B),len(T))
    total=0
    for a in sorted(T):
        planos=form(a)
        total+=len(planos)
        for r in planos:
            i=next(i for i,x in enumerate(r) if x)
            P=simple(tuple(v[j]*r[i]-v[i]*r[j] for j in range(3) if j!=i)for v in a)
            if (0,0) not in P and len(set(P))==11:B.add(canon(P))
    print('Planos y familias finales en dos parámetros',total,len(B))
    C=set()
    total=0
    for a in sorted(B):
        rectas=form(a)
        total+=len(rectas)
        for r in rectas:
            X=sorted(abs(det(v,r)) for v in a)
            if X[0] and len(set(X))==11:
                g=gcd(*X)
                C.add(tuple(x//g for x in X))
    D={tuple(map(int,l.split()))for l in open(numeros)}
    print('Rectas y listas distintas obtenidas de familias',total,len(C))
    print('Listas directas, comunes y unión',len(D),len(C&D),len(C|D))
    return C|D

def escribir(L,nombre):
    with open(nombre,'w') as f:
        for A in sorted(L):print(*A,file=f)

def cierre(L):
    stats=Counter()
    for A in sorted(L):
        assert len(set(A))==len(A)==11 and gcd(*A)==1 and min(A)>0
        verify(A,stats)
    print('Listas, máximos con 13 vecinos, cliques, solo impares con d <= 5')
    print(stats["A"],stats["x"],stats["Z"],stats["Z5"])
    print('Traslaciones, desplazamientos admisibles',stats['traslaciones'],stats['admisibles'])
    print('Sin candidatos de tamaño 25')

if __name__=='__main__':
    if argv[1]=='generar':escribir(generar(argv[2],argv[3]),argv[4])
    elif argv[1]=='cierre':cierre({tuple(map(int,l.split())) for l in open(argv[2])})
    else:raise ValueError(argv)
