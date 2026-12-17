"""Revisar las ocho posiciones de cada fila de sin17.cpp."""
from pathlib import Path
from collections import Counter
if not __debug__: raise RuntimeError('Se requieren las aserciones')
rows=set()
hist=Counter()
for line in Path('filas.txt').read_text().splitlines():
    if '/' not in line:continue
    l,r=line.split('/')
    A=list(map(int,l.split(':')[1].split()))
    B=list(map(int,r.split()))
    assert sum(A)==136 and A[0]==max(A) and 2*B[0]<=A[0]
    B.extend(a-x for a,x in zip(A,B.copy()))
    assert len(B)==8 and min(B)>=0 and tuple(B) not in rows
    rows.add(tuple(B))
    if min(B)==max(B):continue
    good=[]
    for p in range(8):
        x,y,z,t,v,e,h,r=B[p:]+B[:p]
        if x==17 and v>=7 and t+r>=9 and e>0 and (h>=22 or (z>0 and h>=18)):
            good.append(y)
    assert good and max(good)>=19
    hist[max(good)]+=1
assert len(rows)==24 and sum(hist.values())==23
print('Máximo y elegible por fila no uniforme:',sorted(hist.items()))
