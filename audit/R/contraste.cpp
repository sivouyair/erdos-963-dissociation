// Prueba acotada por enumeración directa. C++17, enteros entre 0 y 24.
// Usa sumas de subconjuntos y recorre las 243 palabras de cada quinteto.
#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
#ifdef NDEBUG
#error Se requieren las aserciones
#endif
using A = array<int,8>;
long long sets=0, cubes=0, nine=0;
bool cube(const A& X) {
  for(int i=1;i<8;++i) for(int j=i+1;j<8;++j)for(int k=j+1;k<8;++k){
    int a=X[i], b=X[j], c=X[k];
    if(a+b+c!=X.back())continue;
    A V{0,a,b,c,a+b,b+c,a+c,a+b+c};
    sort(V.begin(),V.end());
    if(V==X)return true;
  }
  return false;
}
bool good(const array<int,5>& t){
  // Sin igualdad de sumas entre subconjuntos con el mismo tamaño.
  bool used[6][121]={};
  for(int m=0;m<32;m++){
    int s=0,n=0;
    for(int j=0;j<5;j++)if(m&(1<<j)){s+=t[j];n++;}
    if(used[n][s])return false;
    used[n][s]=true;
  }
  return true;
}
int main(){
 vector<array<int,5>> ix;
 for(int m=0;m<256;m++)if(__builtin_popcount(m)==5){
   array<int,5> v{};int i=0;
   for(int j=0;j<8;j++)if(m&(1<<j))v[i++]=j;
   ix.push_back(v);
 }
 vector<array<int,5>> words;
 for(int m=0;m<243;m++){
   array<int,5> word{};int d=0,v=m;
   for(int &x:word){x=v%3-1;v/=3;d+=x;}
   if(d==3)words.push_back(word);
 }
 assert(words.size()==15);
 A X{};
 auto process=[&](){
   sets++;
   bool first=true;
   set<int> I;
   for(auto v:ix){
     array<int,5> t{};
     for(int i=0;i<5;i++)t[i]=X[v[i]];
     if(!good(t))continue;
     set<int> z;
     for(auto w:words){
       int p=0;
       for(int i=0;i<5;i++)p+=w[i]*t[i];
       if(first||I.count(p))z.insert(p);
     }
     first=false; I.swap(z);
     if(I.size()<8)break;
   }
   assert(!first);
   bool c=cube(X);
   assert(c==(I.size()>=8));
   if(!c)return;
   cubes++;
   set<int> want;
   for(int x:X)want.insert(X.back()+x);
   if(X.back()%8==0){
     int d=X.back()/8;
     A special{0,d,2*d,3*d,5*d,6*d,7*d,8*d};
     if(special==X){nine++;want.insert(12*d);}
   }
   assert(want==I);
 };
 auto rec=[&](auto&& self,int i)->void{
   if(i==8){process();return;}
   for(int j=X[i-1]+1;j<=24-(7-i);j++){X[i]=j;self(self,i+1);}
 };
 rec(rec,1);
 assert(sets==346104);
 cout<<"Con mínimo cero y máximo hasta 24, total "<<sets<<", cubos "<<cubes<<", excepciones "<<nine<<"\n";
}
