#include <bits/stdc++.h>
using namespace std;
int K4[]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,21,16,15,11,10,9,8,0,0};
int K3[]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,50,39,33,20,13,9,8,2,0};
int g[105],J[53],I[53];
int B(int n){return n==14?6:max(0,19-n);}
int before(int f,int w){
 int r=B(f)+(w>=14?B(w):24-w);
 if(f>=19)r=min(r,max(0,18-w));
 if(f>=17 && w>=13)r=min(r,B(f));
 return r;
}
void init(){
 for(int a=27;a<=44;a++){
  for(int u=(a+1)/2;u<=22;u++){
   int v=a-u;
   J[a]=max(J[a],K4[u]+((v>=14&&u>=15?44:57)-v));
   I[a]=max(I[a],K3[u]+(v>=14?K3[v]:200));
  }
 }
 for(int a=54;a<=88;a++){
  for(int u=(a+1)/2;u<=44;u++){
   int v=a-u;
   for(int f=(u+1)/2;f<=22;f++){
    int w=u-f;
    int r=before(f,w);
    int s=(w>=7?max(0,60+K4[f]-w-v):86-v);
    if(v>=23)s=min(s,28);
    if(v>=26)s=min(s,22);
    if(v>=27)s=min(s,44-v);
    g[a]=max(g[a],r+s);
   }
  }
 }
}
bool rule(int a,int b,int c,int d){
 if(a>=45&&c>8)return false;
 if(a>=46&&c>max(1,53-a))return false;
 if(a>=53&&c)return false;
 if(a>=80){bool ok=false;for(int u=(a+1)/2;u<=44;u++)if(b<=I[u]+I[a-u])ok=true;if(!ok)return false;}
 return a<54||d<=g[a];
}
bool ck(int a,int b,int c,int d,int x,int y,int z){
 int v=a-x,h=c-z;
 if(c<=8)return !(x==a&&a>=45&&b>y);
 if(!v){
  if(a>=23&&b>y){
   if(h>8||(a>=27&&z&&b-y+z>J[a]+1))return false;
   if(a>=30&&h>1)return false;
  }
  if(a>=36&&z>=2&&y>I[a])return false;
  if(a>=41&&h>=34&&y>18)return false;
  return true;
 }
 if(v>=7){
  if(x>=21&&z>=3&&v+z>=33&&(v>=17||h)&&y>9)return false;
  if(x==17&&d>=9&&b>y&&(h>=22||(h>=18&&z))&&y>18)return false;
  if(x>=18&&h>=(x>=21?9:34-x)&&y>(x==21?6:x==22?2:x==19||x==20?10:13))return false;
  if(x>=14 && (h>=22) && y>K3[x])return false;
  if(x>=15&&v>=8&&v+z>=50&&z>=14&&y>K3[x])return false;
 }
 return true;
}
long long count_all=0;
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
 count_all+=1LL*A.size()*B.size()*C.size()*D.size();
 bool found=false;
 for(int x:A)if(2*x<=a)for(int z:C){
  for(int y:B)if(valid(a,b,c,d,x,y,z)){
   for(int t:D)if(valid(c,d,a,b,z,t,a-x)&&valid(b,c,d,a,y,z,t)&&valid(d,a,b,c,t,a-x,b-y)){
    out={x,y,z,t};
    if(a!=34||b!=34||c!=34||d!=34||x!=17||y!=17||z!=17||t!=17)abort();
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
  cout<<"Divisiones previas "<<count_all<<endl;
  if(ok!=1)abort();
  cout<<n<<" cuaternas "<<previas<<" supervivientes "<<ok<<endl;
 }
}
