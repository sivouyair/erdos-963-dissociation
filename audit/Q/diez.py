"""Prueba de diez puntos para el reparto 5+5 cuando un lado es una progresión."""
from propio import candidates, bound, choose
if not __debug__:raise RuntimeError("Se requieren aserciones")
R=tuple(range(5))
hc,K=candidates(R)
assert hc=={5,6,7} and K=={-1,1,2,3,4,5,6,7,9}
# Si hay cinco comunes y el otro lado tiene a lo sumo tres ternas comunes,
# algún valor común exige n-J contenido en K*. Se quita la traslación.
Js={tuple(x-B[0] for x in B) for B in choose(sorted(-s for s in K),5)}
print('Diez puntos, formas',len(Js),'raíces',sum(bound(R,J,4)for J in sorted(Js)))
