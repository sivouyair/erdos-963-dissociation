"""Comprobaciones pequeñas de la nota Q. Requiere Python 3.10+."""
from collections import Counter
from itertools import combinations
from pathlib import Path
if not __debug__:raise RuntimeError("Se requieren aserciones")
def sums(T):
    # Una suma por máscara, independientemente de los programas de búsqueda.
    return {sum(x for j,x in enumerate(T) if (m>>j)&1) for m in range(1<<len(T))}
B=tuple(range(1,24,2))+(27,29)
C=set(B)|set(range(2,17,2))
Y={}
for t in combinations(B,5):
    S=sums(t)
    if len(S)==32:
        Y[t]={x-y for x in S for y in S if x>y}
assert set.intersection(*Y.values())==C
print('Quintetos disociados de B',len(Y),'intersección',sorted(C))
for x in [18,20,32]:
    print('Quintetos que admiten',x,[t for t in Y if x not in Y[t]])
def rows(path):
    return [tuple(map(int,l.split())) for l in Path(path).read_text().splitlines()]
A=rows('extensiones.txt')
assert A[:-1]==rows('original/doce.txt')
print('Extensiones de doce idénticas a H',len(A)-1,'única de trece',A[-1])
cases=Counter()
exceptions=[]
for line in Path('testigos.txt').read_text().splitlines():
    a,(k,r),b,w=[tuple(map(int,f.split())) for f in line.split('/')]
    even={k*i for i in a}
    assert len(even)==len(a) and min(even)>0 and all(x%2==0 for x in even)
    assert len(a)+len(b)==25 and len(set(b))==len(b) and all(x%2 and x>0 for x in b)
    assert len(w)==6 and set(w)<=even|set(b) and len(sums(w))==64
    cases[len(a),len(set(w)&even)]+=1
    if len(a)==11:
        assert b==B and k==2 and r==0
        exceptions.append(even)
assert not set.intersection(*exceptions)
assert cases==Counter({(11,1):51,(12,1):329,(12,2):1,(13,1):23})
print('Testigos comprobados por número de pares disponibles y usados',sorted(cases.items()))
print('Total',sum(cases.values()))
