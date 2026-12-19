#include<bits/stdc++.h>
using namespace std;
using I=long long;
using V=array<I,4>;
using T=array<I,5>;
template<class X> X prim(X a){I g=0;for(auto x:a)g=gcd(g,x);if(g)for(auto&x:a)x/=g;return a;}
V cross(V a,V b,V c){
 V v;for(int i=0;i<4;i++){int j=(i+1)%4,k=(i+2)%4,l=(i+3)%4;
 v[i]=(i%2?-1:1)*(a[j]*(b[k]*c[l]-b[l]*c[k])+a[k]*(b[l]*c[j]-b[j]*c[l])+a[l]*(b[j]*c[k]-b[k]*c[j]));}return v;}
T canon(T t){
 sort(t.begin(),t.end());auto a=t[0];for(auto&x:t)x-=a;
 auto b=t;for(int i=0;i<5;i++)b[i]=t[4]-t[4-i];return min(t,b);}
bool good(T t){I a[10];int n=0;for(int i=0;i<5;i++)for(int j=0;j<i;j++)a[n++]=t[i]+t[j];sort(a,a+10);return adjacent_find(a,a+10)==a+10;}
set<T> lists[5];
void emit(V x,int d){
 T t={x[0],x[1],x[2],x[3],0};if(good(t))lists[d].insert(d==1?prim(canon(t)):canon(t));}
void general(vector<V> B,int d){
 V v={};for(auto u:B)for(int j=0;j<4;j++)v[j]=v[j]*65536+u[j];emit(v,d);}
set<I> extras(T t){
 I s=accumulate(t.begin(),t.end(),0LL);set<I>r;
 for(int i=0;i<5;i++)for(int j=0;j<i;j++){r.insert(s-2*t[i]-2*t[j]);for(int k=0;k<5;k++)if(k!=i&&k!=j)r.insert(t[i]+t[j]-t[k]);}
 for(I x:t){r.erase(x);}
 return r;}
