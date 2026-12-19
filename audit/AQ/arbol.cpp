#include<bits/stdc++.h>
using namespace std;
#ifdef INVERSO
constexpr bool reversa=true;
#else
constexpr bool reversa=false;
#endif
using Z=int64_t;
struct V{
 array<Z,4> v={};
 Z& operator[](int j){return v[j];}
 V operator*(Z k)const{V a=*this;for(Z&t:a.v)t*=k;return a;}
 V operator+(const V&b)const{V a=*this;for(int i=0;i<4;i++)a[i]+=b.v[i];return a;}
 V operator-(const V&b)const{return *this+b*(-1);}
 auto operator<=>(const V&)const=default;
};
V zero;
V unit(int i){V x;x[i]=1;return x;}
using List=vector<V>;
Z gcdall(const List&A){Z g=0;for(auto a:A)for(Z z:a.v)g=gcd(g,z);return g;}
List prim(List A){Z g=gcdall(A);assert(g);for(auto&a:A)for(Z&z:a.v)z/=g;return A;}
List simple(List A){sort(A.begin(),A.end());V p=A.front();for(auto&x:A)x=x-p;
 List B;for(auto i=A.rbegin();i!=A.rend();i++)B.push_back(A.back()-*i);return prim(min(A,B));}
void show(int d,List A,ostream&o=cout){o<<d;for(auto x:A)for(int i=0;i<d;i++)o<<" "<<x[i];o<<"\n";}
List project(const List&A,V r,int d){
 int k=d-1;while(k>=0&&!r[k])k--;assert(k>=0&&d>1);
 List L;
 for(auto x:A){V y;for(int i=0,j=0;i<d;i++)if(i!=k)y[j++]=r[k]*x[i]-r[i]*x[k];L.push_back(y);}
 return prim(L);
}
// Selección de coordenadas afines por eliminación exacta.
Z det(V x,V y,V z){return x[0]*(y[1]*z[2]-y[2]*z[1])+x[1]*(y[2]*z[0]-y[0]*z[2])+x[2]*(y[0]*z[1]-y[1]*z[0]);}
List canon(List A,int d){
 if(d==1)return simple(A);
 assert(d==2||d==3);List best;
 for(auto a:A)for(auto b:A)for(auto c:A)for(auto e:(d==3?A:List{a+unit(2)})){
  V x=b-a,y=c-a,z=e-a;Z D=det(x,y,z);if(!D)continue;
  List L;
  for(auto f:A){V w=f-a;L.push_back(V{det(w,y,z),det(x,w,z),det(x,y,w)}*(D<0?-1:1));}
  sort(L.begin(),L.end());L=prim(L);if(best.empty()||L<best)best=L;
 }
 assert(!best.empty());return best;
}
map<pair<int,int>,vector<vector<int>>> choices;
auto& choose(int n,int r){
 auto key=pair(n,r);
 if(!choices.count(key)){
  vector<int>w;auto &out=choices[key];
  auto rec=[&](auto&&self,int i)->void{
   if((int)w.size()==r){out.push_back(w);return;}
   for(int t=i;t<n;t++){w.push_back(t);self(self,t+1);w.pop_back();}
  };rec(rec,0);
 }
 return choices.at(key);
}
List pick(const List&A,const vector<int>&J){List B;for(int j:J)B.push_back(A[j]);return B;}
List values(const List&A,int g){
 List S;
 for(int m=0;m<(1<<A.size());m++)for(int n=m;;n=(n-1)&m){
  if(2*popcount((unsigned)n)-popcount((unsigned)m)==g){
   V x;for(int k=m;k;k&=k-1){int h=countr_zero((unsigned)k);x=x+A[h]*((n>>h&1)?1:-1);}S.push_back(x);
  }
  if(!n)break;
 }
 sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());return S;
}
bool freeQ(const List&A){
 assert(A.size()<=7);V s[36];int n=0;
 for(auto &I:choose(A.size(),A.size()/2)){
  V x;for(int i:I)x=x+A[i];
  for(int i=0;i<n;i++)if(x==s[i])return false;
  s[n++]=x;
 }return true;
}
set<List> small[9][4],seed[4];long long stats[4];
void little(int d,List A,const List&E,int k){
 if(A.size()>=6){small[A.size()][d].insert(canon(A,d));if(A.size()==8)return;}
 for(int j=k;j<E.size();j++){
  V x=E[j];if(find(A.begin(),A.end(),x)!=A.end())continue;
  bool ok=true;
  for(auto&I:choose(A.size(),4)){
   List q=pick(A,I);q.push_back(x);if(!freeQ(q))continue;
   ok=false;
   if(d>1)for(auto r:values(q,0))if(r>zero){
    List t=project(List(A.begin(),A.begin()+4),r,d);if(freeQ(t))seed[d-1].insert(canon(t,d-1));
   }
   break;
  }
  if(ok){A.push_back(x);little(d,A,E,j+1);A.pop_back();}
 }
}
void init(){
 seed[3].insert({zero,unit(0),unit(1),unit(2)});
 for(int d=3;d>=1;d--){
  for(List A:seed[d]){ List E=values(A,1); if(reversa)reverse(E.begin(),E.end()); little(d,A,E,0); }
  cerr<<"Bases "<<d<<" "<<seed[d].size()<<" listas";
  for(int n=6;n<=8;n++)cerr<<" "<<small[n][d].size();cerr<<endl;
  assert(small[8][d].empty());
 }
}
#ifndef SEGUNDA
int main(){init();for(int n:{6,7})for(int d=1;d<=3;d++)for(auto A:small[n][d]){cout<<n<<" ";show(d,A);}}
#endif
