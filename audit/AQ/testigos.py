"""Controles directos con enteros de precisión arbitraria."""
from itertools import combinations
from math import comb
from collections import Counter
if not __debug__:raise ValueError('No usar -O')
def todos(A):
    for k in range(1,len(A)):
        if len({sum(t)for t in combinations(A,k)})!=comb(len(A),k):return False
    return True
def primero(A,T=(),S=({0},)):
    # Extiende conservando todas las sumas de cada cardinal.
    if len(T)==7:return T
    for i,x in enumerate(A):
        if len(A)-i+len(T)<7:return
        P=[set(y)for y in S]+[set()]
        for k in range(len(S)):
            W={x+a for a in S[k]}
            if W&P[k+1]:break
            P[k+1]|=W
        else:
            t=primero(A[i+1:],T+(x,),P)
            if t:return t
def intervalo(n,k):
    c=0;L=[]
    for Q in combinations(range(n),k):
        c+=1
        if len({sum(t)for t in combinations(Q,k//2)})==comb(k,k//2):
            assert todos(Q);L.append(Q)
    print(n,k,c,len(L),L[:2])
    assert c==comb(n,k)
    return L
def revisar():
    for n,k in [(7,5),(13,6),(22,7)]:assert not intervalo(n,k)
    assert intervalo(23,7)==[(0,1,2,10,16,19,22),(0,3,6,12,20,21,22)]
    A=[tuple(map(int,l.split()))for l in open('casos_U.tsv')]
    assert len(A)==len(set(A))==129
    C=Counter()
    with open('testigos.tsv','w')as f:
        for i,a in enumerate(A,1):
            assert len(set(a))==len(a)==23
            t=primero(a,(),({0},));assert t and todos(t)and set(t)<=set(a)
            C[sum(x%2==0 for x in a)]+=1
            print(i,*t,sep='\t',file=f)
    print('Testigos por tamaño par',sorted(C.items()))
    assert C=={12:118,13:11}
    N=Counter()
    for l in open('minimo'):
        n,d,*r=map(int,l.split())
        N[n,d]+=1
        A=list(zip(*[r[k::d] for k in range(d)]))
        assert len(A)==len(set(A))==n
        if n==13:assert r==list(range(13))
        for Q in combinations(A,6):
            assert len({tuple(map(sum,zip(*t)))for t in combinations(Q,3)})<20
    print('Modelos',sorted(N.items()))
    assert N=={(12,1):13,(12,2):2,(13,1):1}
if __name__=='__main__':revisar()
