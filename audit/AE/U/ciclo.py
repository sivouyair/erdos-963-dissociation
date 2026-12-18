from itertools import product
I=[100]*8+[9,5,4,0,0,0]
def choices(a):
 return ((u,a-u) for u in range((a+1)//2,min(13,a-1)+1))
def K(a):
 if a<18:return 99
 return max(min(I[u]+I[v],max(0,[18,14,8][u-11]-v) if u>=11 else 99)for u,v in choices(a))
def glob(a,b,c,d):
 if c>=2 and a>22:return False
 if c and a>=26:return False
 if a>=27 and d and a+d>43:return False
 if a>=40 and b>max(K(u)+K(a-u) for u in range((a+1)//2,23)):return False
 if c>=2 and a>=16:
  for u,v in choices(a):
   if v>=8 and c+v>=24 and b>I[u]+I[v]:continue
   if u>=11 and c>=12 and v>=2 and b>max(0,[18,14,8][u-11]-v):continue
   break
  else:return False
 return True
def check(a,b,c,d,x,y,z):
 v=a-x;h=c-z
 if c<2:return True
 if not v:
  if a>=15 and y<b and (h or a+c>=32 or (a>=19 and c>=10)):return False
  if a>=18 and z>=2 and y>K(a):return False
 elif x>=8 and v>=2:
  if x>=11 and c>=12 and b>max(0,[18,14,8][x-11]-v):return False
  if (h>=6 or z+v>18) and y>I[x]:return False
 return True
def sides(a,c):
 if c>=2:return sorted({0,a,*range(max(0,a-13),min(13,a)+1)})
 return list(range(a+1))
def test():
 assert __debug__
 print("Cotas directas de 18 a 22", [K(x) for x in range(18,23)])
 X=[]
 for a in range(17,45):
  for b,c in product(range(a+1), repeat=2):
   d=66-a-b-c
   if not 0<=d<=a:continue
   T=(a,b,c,d)*2
   if all(glob(*T[i:i+4]) for i in range(4)):X.append(T)
 print("Cuaternas", len(X))
 n=0
 passes=[0]*8
 for T in X:
  for W in product(*(sides(T[i],T[i+2]) for i in range(4))):
   n+=1
   Z=W+tuple(T[i]-W[i] for i in range(4))+W
   for j in range(8):
    if not check(*(T+T)[j:j+4],*Z[j:j+3]):break
    passes[j]+=1
   else:raise AssertionError((T,W))
 print("Divisiones",n)
 print("Después de cada posición",passes)
if __name__=='__main__':test()
