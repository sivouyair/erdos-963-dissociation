#include<bits/stdc++.h>
using namespace std;
int K4[]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,21,17,16,11,10,5,5,5,5,0,0,0,0};
int K3[]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,50,39,33,29,14,10,10,6,2,8,3,0,0};
int g[105][105],J[53],I[53];
// J e I acotan las intersecciones de grados cuatro y menos tres.
// g[a][d] comprueba el límite de la clase anterior a una clase grande.
void init(){
 for(int a=27;a<=52;a++){
  J[a]=I[a]=0;
  for(int u=(a+1)/2;u<=min(22,a-1);u++){
   int v=a-u;
   J[a]=max(J[a],K4[u]+(v>=14?K4[v]:57-v));
   I[a]=max(I[a],K3[u]+(v>=14?K3[v]:200));
  }
 }
 for(int a=0;a<=88;a++)for(int d=0;d<=104;d++){
  g[a][d]=1;
  if(a>=54&&d){
   int D=0;
   for(int u=(a+1)/2;u<=min(44,a-1);u++){
    int v=a-u;
    int k=max(0,44-u);
    
    if(v>=27){D=max(D,k+max(0,44-v));continue;}
    for(int f=(u+1)/2;f<=min(22,u-1);f++){
     int w=u-f;
     int jk=w>=14&&f>=15?(max(0,19-f)+(w==14?6:max(0,19-w))):k;
     if(f>=17&&w>=13)jk=min(jk, max(0,19-f));
     if(f>=19)jk=min(jk,max(0,18-w));
     if(f>=21)jk=0;
     D=max(D,min(jk,k)+min(v>=25?22:v>=23?28:999,(w>=7?max(0,60+K4[f]-w-v):86-v)));
    }
   }
   if(d>D)g[a][d]=0;
  }
 }
}
// Reglas sobre las cuatro clases antes de separar módulo 32.
bool rule(int a,int b,int c,int d){
 if(a>=45&&c>8)return false;
 if(a>=46&&c>max(1,53-a))return false;
 if(a>=53&&c)return false;
 if(a>=80){bool ok=false;for(int u=(a+1)/2;u<=44;u++)if(b<=I[u]+I[a-u])ok=true;if(!ok)return false;}
 return g[a][d];
}
// Una de las ocho pruebas, desde el lado de tamaño x.
bool ck(int a,int b,int c,int d,int x,int y,int z){
 if(c<=8)return !(x==a&&a>=45&&b>y);
 int h=c-z,v=a-x;

 if(!v){
  if(a>=23&&b>y){
   if(h>8||(a>=27&&z&&b-y+z>J[a]+1))return false;
   if(a>=30&&h>1)return false;
  }
  if(a>=36&&z>=2&&y>I[a])return false;
  if(a>=40&&a+h>=77&&h>=34&&y>=22)return false;
  if(a>=39&&a+h>=76&&h>=34){
   bool ok=false;
   for(int u=(a+1)/2;u<=22;u++){
    int v=a-u;
    auto M=[&](int f,int w){
     if(f>=21&&h>=34&&w>=17)return 9;
     if(f>=19&&f<=20&&w+h>=78-f&&w>=17)return K3[f];
     if(f==18&&w+h>=60&&w>=17)return K3[f];
     return 999;
    };
    if(y<=M(u,v)+M(v,u))ok=true;
   }
   if(!ok)return false;
  }

  return true;
 }
 if(v>=7){
  if(x==20&&v>=20&&v+z>=42&&y>15)return false;
  if(x==18&&h>=16&&y>K3[x])return false;
  if(x==19&&h>=15&&y>10)return false;
  if(x==20&&h>=14&&y>10)return false;
  if(x>=21&&h>=9&&y>K3[x])return false;
  
  if(x>=14&&v+z>=61&&y>K3[x])return false;
  if(x>=15&&v>=8&&v+z>=50&&z>=14&&y>K3[x])return false;
  if(x>=21&&z>=3&&v+z>=33&&(v>=17||h>0)&&y>9)return false;
  if(x>=14 && h>=22 && y>K3[x])return false;
 }
 return true;
}
using X=array<int,4>;
vector<int> vals(int n,int opposite){
 int cap=opposite>=9?22:44;vector<int>out={0};if(n)out.push_back(n);
 for(int j=max(1,n-cap);j<=min(cap,n-1);j++)out.push_back(j);
 return out;
}
bool valid(int a,int b,int c,int d,int x,int y,int z){
 return ck(a,b,c,d,x,y,z)&&ck(a,b,c,d,a-x,b-y,c-z);
}
// La traslación por cuatro posiciones permite suponer 2x <= a.
bool rec(int a,int b,int c,int d,X&out){
 auto A=vals(a,c),B=vals(b,d),C=vals(c,a),D=vals(d,b);
 bool found=false;
 for(int x:A)if(2*x<=a)for(int z:C){
  for(int y:B)if(valid(a,b,c,d,x,y,z)){
   for(int t:D)if(valid(c,d,a,b,z,t,a-x)&&valid(b,c,d,a,y,z,t)&&valid(d,a,b,c,t,a-x,b-y)){
    out={x,y,z,t};
    found=true;
    cout<<a+b+c+d<<" : "<<a<<" "<<b<<" "<<c<<" "<<d<<" / ";for(int i:out)cout<<i<<" ";cout<<"\n";
   }
  }
 }
 return found;
}
int main(){
 init();
 for(int n=136;n>=136;n--){
  int ok=0,previas=0;
  for(int a=(n+3)/4;a<=88;a++)for(int b=0;b<=a;b++)for(int c=0;c<=a;c++){
   int d=n-a-b-c;
   if(d<0||d>a||!rule(a,b,c,d)||!rule(b,c,d,a)||!rule(c,d,a,b)||!rule(d,a,b,c))continue;
   previas++; X out;
   if(rec(a,b,c,d,out)){
    ok++;
   }
  }
  cout<<n<<" cuaternas "<<previas<<" cuaternas_con_filas "<<ok<<endl;
 }
}
