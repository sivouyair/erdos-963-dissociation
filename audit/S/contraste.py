"""Segundo cálculo por conjuntos explícitos. No requiere Lean ni tablas externas."""
from itertools import combinations as co, product
from math import gcd, comb
if not __debug__: raise RuntimeError('Activar aserciones')
def free(t):
    k=len(t)//2
    return len(set(map(sum,co(t,k))))==comb(len(t),k)
def deg(t,k):
    return {sum(i*x for i,x in zip(w,t)) for w in product((-1,0,1),repeat=len(t)) if sum(w)==k}
def inter(v):return set.intersection(*v)
def union(v):return set.union(*v)
def hexa(a,b):
    f=(-a-b,-b,-a,0,a,b,a+b)
    g=[q for q in co(f,4) if free(q)]
    d=[{abs(x) for x in deg(q,0)}-{0} for q in g]
    l=[deg(q,2)for q in g]
    assert inter(d)==(set(range(1,6)) if b==2*a else {a,b,a+b})
    assert inter(l)=={0}
    exceptions={(u,v) for u in union(d)-inter(d) for v in union(l)-inter(l)
       if all(v+u!=2*x and v-u!=2*x for x in f) and
       all(u in r or v in s for r,s in zip(d,l))}
    expected={2:{(6,1),(6,-1),(8,1),(8,-1)},3:{(5,4),(5,-4)}}
    assert exceptions==(expected.get(b,set()) if a==1 else set())
    p=(-a-b,-b,-a,a)
    r=tuple(-x for x in p)
    assert free(p) and not deg(p,3)&deg(r,3) and deg(p,2)&deg(r,2)=={0,a,-a}
    assert len({sum(q)for q in g})>1
    assert sum(len({sum(q)for q,L in zip(g,l) if u not in L})<=1 for u in union(l))<=3
cases=[(a,b)for b in range(2,9) for a in range(1,b) if gcd(a,b)==1]+[(1,11)]
for a,b in cases:hexa(a,b)
print('Razones verificadas',len(cases))
F=tuple(range(-6,7,2))
W=list(co(range(-9,10,2),6))
keep=[w for w in W if not any(map(free,co(F+w,6)))]
assert keep==[tuple(range(-5,6,2))]
print('Selecciones',len(W),'admisible',keep)
q4=[(0,1,2,4,7),(2,6,8,9,10),(5,8,10,11,12),(0,1,2,5,12)]
assert all(not deg(p,4)&deg(q,4)for p,q in co(q4,2))
assert all(not deg(q4[i],3)&deg(q4[i+1],3) for i in [0,2])
qs=[(0,1,2,4,7),(5,8,10,11,12),(2,5,7,8,9),(3,4,5,7,10),
    (0,1,3,6,12),(0,6,9,11,12),(0,1,2,4,12),(0,8,10,11,12)]
assert all(free(t)and len(set(t))==5 and set(t)<=set(range(13)) for t in q4+qs)
for k in (3,4):
    rows=[(sum(t),deg(t,k),deg(t,2)) for t in qs]
    roots={u+v for u in union([r[1] for r in rows]) for v in union([r[2]for r in rows])}
    if k==3: roots.update(sum(t)for t in qs)
    assert min(roots)>=-24 and max(roots)<=84
    vals={z:len(inter([x|{z-v for v in y} for s,x,y in rows if k==4 or s!=z]))for z in roots|{1000}}
    m=max(vals.values())
    assert m=={3:8,4:5}[k]
    print('Grado',k,'máximo',m,'parámetros',sorted(z for z in vals if vals[z]==m))
caps={8:9,9:5,10:4,11:3,12:0,13:0}
def check(a,b,c,d):
    if c>=6 and a>=8 and b>caps[a]:return False
    if a==12 and c>0 and b>(10 if c==1 else 3):return False
    return not (a==11 and c>=3 and b>(9 if c==3 else 7))
rows=[t for t in product(range(13),repeat=4) if sum(t)==32]
survive=[t for t in rows if all(check(*(t[i:]+t[:i])) for i in range(4))]
assert survive==[(8,8,8,8)]
print('Repartos ordenados',len(rows),'supervivientes',survive)
m=max(u+v+caps[u]+caps[v] for u,v in product(caps,repeat=2) if u+v>=20)
assert m<32
print('Máximo en la división grande',m)
# Distancias del lado anterior para la progresión de trece.
short=[tuple(u+i for u in qs[0]) for i in range(3)]
nine=[(0,1,5,8,11),(0,3,6,10,11),(1,4,7,11,12)]
assert all(free(t) and set(t)<=set(range(13)) for t in short+nine)
assert len(set(map(sum,short)))==3 and list(map(sum,nine))==[25,30,35]
assert all(max(deg(t,0))==10 for t in short)
assert all(9 not in deg(t,0) for t in nine)
print('Distancia nueve excluida por tres totales')
