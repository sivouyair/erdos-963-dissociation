"""Cálculo de las cotas válidas sin diferenciar dos residuos propios pares."""
from itertools import product
from math import comb
import contraste as ad
if not __debug__:raise RuntimeError('Se necesitan aserciones')
def splits(n,M):
    return [(f,n-f)for f in range((n+1)//2,min(M,n-1)+1)]
for p,q in [(15,1),(50,6),(15,5),(77,7),(15,2)]:
    zero=[i for i in range(p+q+1) if not sum((-1)**j*comb(p,i-j)*comb(q,j) for j in range(min(q,i)+1))]
    assert not any(x+1 in zero for x in zero)
    if (p,q) in [(50,6),(15,2)]:assert not zero
    print('Rejilla',p,q,'ceros',zero)
for n,j,k in [(6,3,50),(6,5,6),(6,4,21),(5,3,15),(5,4,5),(7,4,77),(7,6,7)]:
    assert sum(sum(t)==j for t in product((-1,0,1),repeat=n))==k
R={14:21}
for n in range(15,23):
    R[n]=max((5 if f==8 else 0)+(18-w if f<11 else 0)for f,w in splits(n,13))
assert ad.R==R
print('K4',R)
J={}
for n in range(27,45):
    J[n]=max(R[u]+(44 if u>=15 and v>=14 else 57)-v for u,v in splits(n,22))
assert ad.J==J
print('J',J)
print('Precedente',ad.prev)
# Pares de residuos en las ocho orientaciones para el caso uniforme.
for i in range(8):
    alpha=pow(-3,i,32)
    assert alpha%4==1
    for r,expected in [(29,[-3]),(25,[-7]),(4,[4]),(54,[])]:
        assert [d for d in range(-7,8)if (r-d)*alpha%32==0]==expected
    for r,j,weights in [(29,-3,{0}),(25,-7,set()),(4,4,{0}),(54,6,{1})]:
        assert {b for b in (-1,0,1) if abs(j-b)<=6 and (j+16*b-r)*alpha%32==0}==weights
assert all(17+17-f>23 for f in (9,10))
assert all(L+1-(17-f)<17 for f,L in [(11,15),(12,11),(13,5)])
assert 5+9<17 and 4<7 and 5+10<17 and 16<17
print('Comprobaciones aritméticas del caso uniforme correctas')
with open('insumos.txt','w') as out:
    for n in range(89):
        print(n,ad.prev.get(n,88),ad.after.get(n,88),J.get(n,88),ad.I.get(n,88),ad.I.get(n,88),file=out)
