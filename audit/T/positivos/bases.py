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

