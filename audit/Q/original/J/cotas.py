"""Desigualdades auxiliares de la última sección."""
from itertools import product
K3={18:18,19:18,20:12,21:9,22:9,23:8,24:6,25:3,26:0}
assert max(K3[i]+K3[j] for i,j in product(K3,repeat=2)if i+j>=44)==21
def J(n):return 50-n if n<=39 else 6 if n<=44 else 0
K4=dict(enumerate([21,17,16,15,14,13,12,6,6,4,3,2,2],14))
for u in range(27,53):
    for v in range(1,u+1):
        if u+v<53:continue
        if v>=27:
            assert u+v+J(u)+J(v)<=104
        else:
            for f in range((u+1)//2,min(26,u-1)+1):
                w=u-f
                other=86-v if w<=6 else max(0,60+K4[f]-w-v)
                assert u+v+J(u)+other<=136
for o in range(132,151):
    for v in range(37,56):
        u=256-o-v
        if not 51<=u<=69:continue
        assert (o+1)//2+1-2>=65
        if u<=53:
            assert o>=148 and 1+(o-112+1)//2+u-2>=66
print("Desigualdades auxiliares verificadas")
