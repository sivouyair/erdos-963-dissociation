"""Clasificación de ocho puntos por igualdades de formas lineales.
Python 3.10+, solo biblioteca estándar. No se usan tablas de las otras notas.
"""
from itertools import combinations as co, product
from math import gcd
from collections import Counter
if not __debug__:
    raise RuntimeError("Activar las aserciones de Python")

def prim(v):
    g = gcd(*v)
    if not g: return tuple(v)
    if next(x for x in v if x) < 0: g = -g
    return tuple(x//g for x in v)

def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def add(*rows): return tuple(map(sum,zip(*rows)))

def ternary(t,k):
    return {tuple(dot(row,c) for row in zip(*t))
            for c in product((-1,0,1),repeat=5) if sum(c)==k}

def differences(rows):
    return {prim(sub(x,y)) for x,y in co(rows,2)}

def planes():
    # Se traslada el quinto punto a cero. Las filas son formas en x1,...,x4.
    t = tuple(tuple(int(i==j) for j in range(4)) for i in range(5))
    w,z = ternary(t,1),ternary(t,3)
    assert len(w)==45 and len(z)==15
    def deps(q): return differences([add(a,b) for a,b in co(q,2)])
    h = deps(t) | differences(w) | differences(z)
    for x in w-set(t):
        for r in co(t,4):
            q = r+(x,)
            bad = deps(q)
            if (0,)*4 in bad: continue
            h.update(bad)
            h.update(prim(sub(y,v)) for v in ternary(q,3) for y in z)
    h.discard((0,)*4)
    def orbit(u):
        a = tuple(sorted((*u,-sum(u))))
        return min(a,tuple(-x for x in reversed(a)))
    reps = {prim(orbit(u)[:4]) for u in h}
    assert reps <= h
    return sorted(reps),sorted(h)

def independent(q):
    return len({a+b for a,b in co(q,2)}) == 10

def D3(q):
    s = sum(q)
    return {s-a-b for a,b in co(q,2)} | {s-2*a for a in q}

def extensions(t):
    s = sum(t)
    return ({a+b-c for a,b in co(t,2) for c in t if c!=a and c!=b} |
            {s-2*a-2*b for a,b in co(t,2)}) - set(t)

def normal(v,linear):
    a = sorted(v)
    w = min(tuple(x-a[0] for x in a),tuple(a[-1]-x for x in reversed(a)))
    return prim(w) if linear else w

def prefilter(t):
    # Todo valor común debe pasar todas las sustituciones libres de un punto.
    z = D3(t)
    if len(z)<8: return
    accepts = []
    for x in extensions(t):
        left = z
        for q in co(t,4):
            v = q+(x,)
            if independent(v):
                left = left & D3(v)
                if len(left)<8: break
        if len(left)>=8: accepts.append((x,left))
    for (x,a),(y,b),(z,c) in co(accepts,3):
        if len(a&b&c)>=8: yield (*t,x,y,z)

def cut(basis,e):
    # e contiene los coeficientes de una ecuación en los parámetros libres.
    i = next(j for j,x in enumerate(e) if x)
    return tuple(prim(tuple(e[i]*u-e[j]*v for u,v in zip(row,basis[i])))
                 for j,row in enumerate(basis) if j!=i)

def restrictions(basis,rows):
    ans = {prim(tuple(dot(u,h) for u in basis)) for h in rows}
    ans.discard((0,)*len(basis))
    return sorted(ans)

# En esta fase una columna de la base inicial tiene norma máxima uno.
# Tras el primer corte <=3. Tras el segundo <=2*3*(4*3*3)=216.
# Restar el mínimo y formar puntos extra usa a lo sumo diez veces esa cota.
BASE = 1_000_000
def pack(basis):
    assert max(abs(x) for u in basis for x in u)<=216
    return tuple(sum(a*BASE**j for j,a in enumerate(col)) for col in zip(*basis))

def unpack(x,d):
    v=[]
    for _ in range(d):
        a=(x+BASE//2)%BASE-BASE//2
        v.append(a)
        x=(x-a)//BASE
    assert not x and max(map(abs,v))<=2160
    return tuple(v)

def initial():
    reps,h = planes()
    print("Planos y órbitas",len(h),len(reps),flush=True)
    assert max(abs(x) for u in h for x in u)<=3
    full=tuple(tuple(int(i==j) for j in range(4)) for i in range(4))
    anchors={d:set() for d in range(1,5)}
    def keep(d,t):
        v=t+(0,)
        if independent(v):anchors[d].add(normal(v,d==1))
    keep(4,pack(full))
    for first in reps:
        W=cut(full,first)
        keep(3,pack(W))
        for second in restrictions(W,h):
            U=cut(W,second)
            keep(2,pack(U))
            x,y=U
            for a,b in restrictions(U,h):
                keep(1,tuple(a*j-b*i for i,j in zip(x,y)))
    return anchors

def cube(t):
    # t está normalizado y contiene 0. El test exige las ocho sumas distintas.
    a,b=t[1:3]
    return any(tuple(sorted((0,a,b,c,a+b,a+c,b+c,a+b+c)))==t for c in t[3:5])

def intersection(t):
    common=None
    for q in co(t,5):
        if not independent(q): continue
        common=D3(q) if common is None else common & D3(q)
        if len(common)<8: return None
    assert common is not None
    return common

def inspect(t):
    common=intersection(t)
    if common is None:return 'small'
    assert cube(t), t
    if len(common)==8:
        assert common=={x+t[-1] for x in t},t
        return 'cube'
    assert t==(0,1,2,3,5,6,7,8) and common==set(range(8,17)), (t,common)
    return 'exception'

def normalize(rows):
    # Una lista de d filas, una por parámetro, y ocho columnas.
    cols=sorted(zip(*rows))
    if len(set(cols))!=8:return None
    a=tuple(sub(x,cols[0]) for x in cols)
    b=tuple(sub(cols[-1],x) for x in reversed(cols))
    return tuple(zip(*min(a,b)))

def children(basis):
    d=len(basis)
    # Codificación exacta de las formas en los d parámetros.
    M=max(abs(x) for row in basis for x in row)
    b=32*M+1
    t=tuple(sum(a*b**(d-1-i) for i,a in enumerate(col)) for col in zip(*basis))
    assert tuple(sorted(t))==t
    assert inspect(t)!='exception'
    tests=[]
    roots=set()
    for q in co(t,5):
        if not independent(q):continue
        tests.append(D3(q))
        # Una igualdad nueva entre sumas de parejas puede destruir este quinteto.
        pairs=[x+y for x,y in co(q,2)]
        roots.update(x-y for x,y in co(pairs,2))
    for z in tests[0]:
        missing=next((D for D in tests if z not in D),None)
        if missing is not None:roots.update(z-x for x in missing)
    def row(r):
        out=[]
        for i in range(d):
            a=(r+b//2)%b-b//2
            out.append(a)
            r=(r-a)//b
        assert not r and max(map(abs,out))<=10*M
        return prim(out[::-1])
    for e in {row(r) for r in roots}:
        assert any(e)
        V=normalize(cut(basis,e))
        if V is not None:yield V

def reduce_all(groups):
    pools={d:set() for d in range(1,5)}
    for d in (4,3,2,1):
        for t in groups[d]:
            for s in prefilter(t):
                if d==1:
                    pools[1].add((normal(s,True),))
                else:
                    cols=[unpack(x,d) for x in s]
                    f=normalize(tuple(zip(*cols)))
                    assert f is not None
                    pools[d].add(f)
        print('Dimensión, anclas, familias iniciales',d,len(groups[d]),len(pools[d]),flush=True)
    for d in (4,3,2):
        print('Familias a refinar',d,len(pools[d]),flush=True)
        for w in pools[d]:
            pools[d-1].update(children(w))
    count=Counter(inspect(w[0]) for w in pools[1])
    print('Rectas',len(pools[1]),sorted(count.items()),flush=True)
    assert count['exception']==1

def converse():
    # Las tres aristas simbólicas se codifican en base 32.
    t=tuple(sorted(a+32*b+1024*c for a,b,c in product((0,1),repeat=3)))
    assert sum(independent(q) for q in co(t,5))==8
    assert inspect(t)=='cube'
    print('Cubo simbólico verificado')

if __name__=='__main__':
    converse()
    reduce_all(initial())
