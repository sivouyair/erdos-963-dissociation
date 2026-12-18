#include "formas.h"
using A=vector<I>;
const I R=65536;
I lo(I x){return ((x%R+3*R/2)%R)-R/2;}
A orient(A t,int d){
 sort(t.begin(),t.end());I a=t.front();for(auto&x:t)x-=a;
 if(d==1)t=prim(t);
 auto b=t;for(int i=0;i<(int)t.size();i++)b[i]=t.back()-t[t.size()-1-i];return min(t,b);}
set<A> tasks[5];
#ifndef TARGET
#define TARGET 11
#endif
const int N=TARGET;
inline bool dep(I a,I b,I c,I d,I e,I f){
 I t[6]={a,b,c,d,e,f};
 for(int i=0;i<6;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)for(int l=0;l<k;l++){
  I x=t[i],y=t[j],z=t[k],w=t[l];
  if(x+y==z+w||x+z==y+w||x+w==y+z)return true;
 }
 I s=a+b+c+d+e+f;
 if(s%2)return false;
 for(int i=1;i<6;i++)for(int j=1;j<i;j++)if(a+t[i]+t[j]==s/2)return true;
 return false;
}
#include "canon.h"
set<I> cuts;
long long steps[5][13];
void cut(I a,I b,I c,I d,I e,I f){
 I t[6]={a,b,c,d,e,f};
 for(int i=0;i<6;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)for(int l=0;l<k;l++){
  I x=t[i],y=t[j],z=t[k],w=t[l];
  for(I v:{x+y-z-w,x+z-y-w,x+w-y-z})cuts.insert(abs(v));
 }
 I s=a+b+c+d+e+f;
 for(int i=1;i<6;i++)for(int j=1;j<i;j++)cuts.insert(abs(2*(a+t[i]+t[j])-s));
}
void dfs(int d,A&a,const A&E){
 int n=a.size();steps[d][n]++;
 if(n==N){tasks[d].insert(orient(a,d));return;}
 if(n+(int)E.size()<N)return;
 for(int g=0;g+(N-n)<=(int)E.size();g++){
   I x=E[g]; A left;
   for(int k=g+1;k<(int)E.size();k++){
    I y=E[k];
    bool ok=true;
    for(int i=n-1;i>=3&&ok;i--)for(int j=i-1;j>=2&&ok;j--)for(int h=j-1;h>=1&&ok;h--)for(int l=h-1;l>=0;l--){
     if(!dep(a[i],a[j],a[h],a[l],x,y)){
      if(d>1)cut(a[i],a[j],a[h],a[l],x,y);
      ok=false;break;
     }
    }
    if(ok)left.push_back(y);
   }
   a.push_back(x);dfs(d,a,left);a.pop_back();
 }
}
void start(int d,T t){
 cuts.clear();
 if(d>1)for(I x:t){ for(int j=0;j<d;j++){I a=lo(x);if(abs(a)>1000)abort();x=(x-a)/R;}if(x)abort();}
 A a(t.begin(),t.end());auto Z=extras(t);
 A E(Z.begin(),Z.end());
 if(d==1){
   for(int j=0;j<2;j++){
    A e;
    if(a[1]+a[2]<a[4]){
     for(I x:E)if(a[2]<x&&x<a[4]&&(x>a[3]||!good({0,a[1],a[2],x,a[4]})))e.push_back(x);
     if(e.size()>=N-5u)dfs(d,a,e);
    }
    for(I&v:E)v=a[4]-v;
    auto b=a;for(int i=0;i<5;i++)a[i]=b[4]-b[4-i];
   }
   return;
 }
 dfs(d,a,E);
 for(auto z:cuts){
   if(!z)abort();
   V row={};for(int j=0;j<d;j++){row[j]=lo(z);z=(z-row[j])/R;}if(z)abort();
   int h=0;while(!row[h])h++;
   T u={};int k=0;
   for(I x:t){
    V v={};for(int j=0;j<d;j++){v[j]=lo(x);x=(x-v[j])/R;}if(x)abort();
    I value=0;
    for(int j=d-1;j>=0;j--)if(j!=h){
      I y=v[j]*row[h]-v[h]*row[j];
      if(d>2&&abs(y)>1200)abort();
      value=value*R+y;
    }
    u[k++]=value;
   }
   if(good(u))lists[d-1].insert(d==2?prim(canon(u)):d==3?canonical2(u):canonical3(u));
 }
}
int main(int argc,char**){
 if(argc>1)return 2;
 general({V{1,0,0,0},V{0,1,0,0},V{0,0,1,0},V{0,0,0,1}},4);
 for(int d=4;d>=1;d--){
  cerr<<"bases "<<d<<" "<<lists[d].size()<<endl;
  for(auto t:lists[d]){start(d,t);}
  cerr<<"final "<<d<<" "<<tasks[d].size()<<" pasos ";for(auto i:steps[d])cerr<<" "<<i;cerr<<endl;
  for(auto &a:tasks[d]){cout<<d;for(auto v:a)cout<<" "<<v;cout<<"\n";}
 }
}
