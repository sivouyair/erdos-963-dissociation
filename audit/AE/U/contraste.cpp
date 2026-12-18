// Contraste del recuento sin fijar la posición del máximo.
// Las columnas se indexan por el exponente en la órbita de -3.
#include <array>
#include <iostream>
#include <cassert>
using namespace std;
const int I[]={100,100,100,100,100,100,100,100,9,5,4,0,0,0};
const int J[]={13,9,8,5,4};
int local(int f,int w){return max(0,(f==11?18:f==12?14:8)-w);}
bool feasible(int a,int b,int c,int d){
 if(a>=26 && c)return false;
 if(a>=27 && d>0 && d>43-a)return false;
 if(a>=40){
  int bound=0;
  for(int u=18;u<=22;u++)if(a-u<=22)bound=max(bound,J[u-18]+J[a-u-18]);
  if(b>bound)return false;
 }
 if(c<=1)return true;
 if(a>22)return false;
 if(a<16)return true;
 for(int w=a-13;w*2<=a;w++){
  int f=a-w,lim=66;
  if(w>=8 && c>=24-w)lim=min(lim,I[f]+I[w]);
  if(f>10 && c>=12)lim=min(lim,local(f,w));
  if(b<=lim)return true;
 }
 return false;
}
bool valid(int a,int b,int c,int x,int y,int z){
 if(c<=1)return true;
 if(x==a){
  if(a>=15 && (z<c || a+c>=32 || (a>=19 && c>=10)) && y!=b)return false;
  return a<18 || z<2 || y<=J[a-18];
 }
 int w=a-x;
 if(x>13 || w>13)return x==0;
 if(x<=7 || w==1)return true;
 if(c>=12 && x>10 && b>local(x,w))return false;
 return y<=I[x] || (c-z<=5 && z+w<=18);
}
int main(){
 int r=1;
 for(int i=0;i<8;i++){if(i<4)assert((17*r)%32==(17*(i==0?1:i==1?29:i==2?9:5))%32);r=29*r%32;}
 assert(r==1);
 long long rows=0,splits=0,survive=0;
 for(int a=0;a<=44;a++)for(int b=0;b<=44;b++)for(int c=0;c<=44;c++){
  int d=66-a-b-c;if(d<0||d>44)continue;
  if(!feasible(a,b,c,d)||!feasible(b,c,d,a)||!feasible(c,d,a,b)||!feasible(d,a,b,c))continue;
  rows++;
  for(int t=0;t<=d;t++)for(int z=0;z<=c;z++)
  for(int y=0;y<=b;y++)for(int x=0;x<=a;x++){
   splits++;
   if(valid(d,a,b,t,a-x,b-y)&&valid(d,a,b,d-t,x,y)&&
      valid(c,d,a,z,t,a-x)&&valid(c,d,a,c-z,d-t,x)&&
      valid(b,c,d,y,z,t)&&valid(b,c,d,b-y,c-z,d-t)&&
      valid(a,b,c,x,y,z)&&valid(a,b,c,a-x,b-y,c-z))survive++;
  }
 }
 cout<<"Cuaternas ordenadas "<<rows<<"\nDivisiones sin poda previa "<<splits<<"\nSupervivientes "<<survive<<'\n';
 return survive!=0;
}
