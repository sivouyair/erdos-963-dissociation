from pares import *
L=listas('doce.txt')
for l in open('doce.txt'):
 d,*A=map(int,l.split())
 if d==2:L.update(especificos(A))
with open('casos_U.tsv','w') as out:
 for A in sorted(L|{tuple(range(13))}):
  for B in grupos(A,23-len(A)):
   print(*sorted([2*x for x in A]+list(B)),file=out,sep='\t')
