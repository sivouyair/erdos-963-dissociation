"""Auditoría de las listas numéricas de T sin importar su generador."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
from math import gcd
if not __debug__:raise RuntimeError('Ejecutar sin -O')
ROOT=Path(__file__).resolve().parent/'T'/'positivos'
def parse(s):return tuple(map(int,s.split()))
def rows(f):return [parse(l)for l in (ROOT/f).read_text().splitlines()]
@lru_cache(maxsize=280000)
def mask(T):
    # El bit i de B marca la suma i. Un solapamiento equivale a colisión.
    B=1
    for x in T:
        if B & (B<<x):return None
        B|=B<<x
    assert B.bit_count()==16
    # D empieza con las sumas positivas o nulas y permite restar cada punto.
    D=B
    for x in T:D|=D>>x
    return D&~1
def kernel(A):
    K=-1
    for T in combinations(A,4):
        d=mask(T)
        if d is not None:K &= d
    assert K>=0 and all((K>>x)&1 for x in A)
    return K
A=rows('listas.txt'); X=rows('extensiones.txt')
assert len(A)==len(set(A))==18276 and len(X)==len(set(X))==30
pool=set(A+X)
for size in range(11,14):
    groups={t for t in pool if len(t)==size}
    nxt=set();hist=Counter();tries=0
    for t in sorted(groups):
        assert tuple(sorted(set(t)))==t and min(t)>0 and gcd(*t)==1
        K=kernel(t)
        hist[K.bit_count()]+=1
        for x in t:K ^= 1<<x
        while K:
            bit=K&-K;K-=bit
            nxt.add(tuple(sorted(t+(bit.bit_length()-1,))))
            tries+=1
    assert nxt=={t for t in pool if len(t)==size+1}
    print(size,'listas',len(groups),'tamaños de K',sorted(hist.items()),'extensiones',tries,'distintas',len(nxt))
def count(T):
    B=1
    for x in T:B|=B<<x
    return B.bit_count()
tally=Counter()
for line in (ROOT/'testigos.txt').read_text().splitlines():
    a,(scale,offset),b,w=map(parse,line.split('/'))
    assert a in pool and scale>0 and scale%2==0 and all(x>0 and x%2 for x in b)
    full={scale*x for x in a}|set(b)
    assert len(full)==25 and len(w)==6 and set(w)<=full and count(w)==64
    tally[len(a)]+=1
assert tally=={11:51,12:330,13:23}
print('Sextetos con 64 sumas',sum(tally.values()))
example=tuple(range(1,22))+(24,25,27)
scores=Counter(count(t) for t in combinations(example,6))
assert max(scores)<64
print('Ejemplo de 24, sextetos',sum(scores.values()),'máximo de sumas distintas',max(scores))
