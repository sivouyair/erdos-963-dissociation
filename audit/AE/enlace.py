"""Consecuencias lógicas, suponiendo las cotas matemáticas S a V."""
from itertools import product,combinations
if not __debug__:raise RuntimeError('Se requieren aserciones')
# G(0)=0, G(1)=1 y G(2)<=3 son elementales. T, pp. 7–11 y p. 6.
G=[0,1,3,6,6+7,24]
for n in [31,65,135]:G.append(G[-1]+n)
assert G==[0,1,3,6,13,24,55,120,255]
thresholds=[2*g+2 for g in G]
assert thresholds==[2,4,8,14,28,50,112,242,512]
def deduction(n):return sum(n>=x for x in thresholds)
assert all(deduction(n)>=n.bit_length()-1 for n in range(1,1024))
assert deduction(1024)==9
print('Umbrales suficientes condicionados',thresholds)
print('Comprobación aritmética para los tamaños de 1 a 1023')
# Pruebas de regresión del argumento de cambio de base en dimensiones pequeñas.
for d in range(1,5):
    for L in range(1,7):
        M=L+1
        for v in product(range(-L,L+1),repeat=d):
            assert (sum(x*M**i for i,x in enumerate(v))==0)==(not any(v))
# La operación de descartar el cero y parejas opuestas tiene pérdida exacta.
for k in range(256):
    A=set(range(-k,k+1))
    assert len(A)==2*len({abs(x)for x in A if x})+1
print('Controles de cambio de base y signos superados')
