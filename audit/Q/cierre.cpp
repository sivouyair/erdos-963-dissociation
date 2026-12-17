// Revisión de las extensiones y los acoplamientos. C++17. Todos los cálculos son enteros.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <array>
#include <map>
#include <set>
#include <vector>
#include <numeric>
#include <limits>
#include <fstream>
#include <string>
using namespace std;
using V=vector<int>;
using F=set<V>;
ostream& operator<<(ostream& out,const V& x){for(auto a:x)out<<' '<<a;return out;}

// Crece la lista de sumas si no hay colisión. Devuelve el primer testigo.
bool take(const V& x,int start,int r,V& selected,const V& sums){
 if(!r)return true;
 for(int i=start;i+r<=(int)x.size();++i){
  V a; a.reserve(2*sums.size());
  int j=0,k=0,n=sums.size();
  while(j<n||k<n){
   if(k==n||(j<n&&sums[j]<sums[k]+x[i])) a.push_back(sums[j++]);
   else if(j==n||sums[j]>sums[k]+x[i]) a.push_back(sums[k++]+x[i]);
   else break;
  }
  if((int)a.size()!=2*n)continue;
  selected.push_back(x[i]);
  if(take(x,i+1,r-1,selected,a))return true;
  selected.pop_back();
 }
 return false;
}
V witness(const V& x,int r){
 V w;take(x,0,r,w,{0});return w;
}
struct Kernel {
 int bound;
 V common;
 vector<V> missing;
 explicit Kernel(const V& x){
  int n=x.size();
  bound=accumulate(x.end()-4,x.end(),0);
  assert(bound>0&&bound<=512);
  vector<V> have;
  for(int a=0;a<n;a++)for(int b=0;b<a;b++)for(int c=0;c<b;c++)for(int d=0;d<c;d++){
   array<int,16> S{};
   int r=1;
   for(int i:{a,b,c,d}){
    for(int j=0;j<r;j++)S[j+r]=S[j]+x[i];
    r*=2;
   }
   sort(S.begin(),S.end());
   if(adjacent_find(S.begin(),S.end())!=S.end())continue;
   V R(bound+1);
   for(int j=0;j<16;j++)for(int k=0;k<j;k++)R[S[j]-S[k]]=1;
   have.push_back(move(R));
  }
  assert(!have.empty());
  missing.resize(bound+1);
  for(int i=1;i<=bound;i++){
   for(int j=0;j<(int)have.size();j++)if(!have[j][i])missing[i].push_back(j);
   if(missing[i].empty())common.push_back(i);
  }
  assert(includes(common.begin(),common.end(),x.begin(),x.end()));
 }
 bool allowed(int p,int q)const{
  assert(p>0&&q>p);
  if(p>bound)return false;
  if(q>bound)return missing[p].empty();
  auto& a=missing[p]; auto& b=missing[q];
  size_t i=0,j=0;
  while(i<a.size()&&j<b.size()){
   if(a[i]==b[j])return false;
   if(a[i]<b[j])i++;else j++;
  }
  return true;
 }
};
long long fam,rat,groups,remaining,withOne,extensions;
F oddsets;
ofstream logfQ("testigos.txt"),trees("extensiones.txt");
void certify(const V& a,const V& y,int scale,int num){
 // Se prefieren testigos que usan un solo par.
 V w=witness(y,6);
 if(!w.empty())return;
 remaining++; oddsets.insert(y);
 V z=y;
 for(int i:a){
  z.push_back(scale*i);
  w=witness(z,6);z.pop_back();
  if(!w.empty())break;
 }
 if(!w.empty())withOne++;
 else {for(int i:a)z.push_back(scale*i);w=witness(z,6);}
 assert(w.size()==6);
 logfQ<<a<<" / "<<scale<<" "<<num<<" /"<<y<<" /"<<w<<"\n";
}
void shifts(const V& a,const V& z){
 fam++;
 // Elegir seis con 64 sumas de (valor,cardinalidad), codificadas sin acarreo.
 int base=1+6*max(z.back(),a.back());
 V X;for(int u:z)X.push_back(base+u);
 X.insert(X.end(),a.begin(),a.end());
 auto T=witness(X,6);
 assert(T.size()==6);
 set<pair<int,int>> roots;
 for(int mask=1;mask<729;mask++){
  int b=0,c=0,m=mask;
  for(int u:T){int sign=m%3;m/=3;if(sign==2)sign=-1;
   b+=sign*(u>=base);c-=sign*(u%base);}
  assert(b||c);
  if(!b)continue;
  if(b<0)b=-b,c=-c;
  int d=gcd(b,c);
  if((b/d)%2==0)roots.emplace(b/d,c/d);
 }
 for(auto [b,c]:roots){
  V y;for(int u:z)y.push_back(abs(b*u+c));
  sort(y.begin(),y.end());
  if(adjacent_find(y.begin(),y.end())!=y.end())continue;
  rat++;certify(a,y,b,c);
 }
}
template<class Edge,class Act> void visit(V& chosen,const V& pool,int more,Edge& edge,Act& act){
 if(!more){act(chosen);return;}
 for(int j=0;j+more<=(int)pool.size();j++){
  V next;
  for(int k=j+1;k<(int)pool.size();k++)if(edge(pool[j],pool[k]))next.push_back(pool[k]);
  if((int)next.size()<more-1)continue;
  chosen.push_back(pool[j]);visit(chosen,next,more-1,edge,act);chosen.pop_back();
 }
}
int main(){
 F lists;
 V x(11);
 while(cin>>x.front()){
  for(int i=1;i<11;i++){cin>>x[i];assert(cin&&x[i-1]<x[i]);}
  assert(x[0]>0&&x.back()<=128&&accumulate(x.begin(),x.end(),0,[](int a,int b){return gcd(a,b);})==1);
  assert(lists.insert(x).second);
 }
 assert(lists.size()==18276);
 for(int n=11;n<=13;n++){
  F more;fam=rat=groups=remaining=withOne=extensions=0;oddsets.clear();
  map<int,int> hist;
  for(const V& a:lists){
   assert(witness(a,5).empty());
   Kernel K(a);
   if(n>11)trees<<a<<"\n";
   hist[K.common.size()]++;
   for(int u:K.common)if(!binary_search(a.begin(),a.end(),u)){
    V t=a;t.insert(lower_bound(t.begin(),t.end(),u),u);extensions++;
    assert(witness(t,5).empty());more.insert(t);
   }
   int need=25-n;
   V seed{0};
   auto diff=[&](int u,int v){return K.missing[v-u].empty();};
   auto tr=[&](const V& z){shifts(a,z);};
   visit(seed,K.common,need-1,diff,tr);
   // Si el máximo es >= 4B, se aplica el caso de traslaciones.
   int limit=(int(K.common.size())<need-1?2:4)*K.bound;
   V pool;
   for(int y=1;y<limit;y+=2)pool.push_back(y);
   auto edge=[&](int u,int v){return K.allowed((v-u)/2,(v+u)/2);};
   auto check=[&](const V& y){groups++;certify(a,y,2,0);};
   seed.clear();visit(seed,pool,need,edge,check);
  }
  cout<<"n="<<n<<" listas="<<lists.size()<<" |K|: ";
  for(auto [k,b]:hist)cout<<k<<"->"<<b<<" ";
  cout<<"extensiones="<<extensions<<" distintas="<<more.size()<<"\n";
  cout<<"traslaciones="<<fam<<" desplazamientos="<<rat<<" grupos="<<groups<<" sin6enimpares="<<remaining<<" conUnPar="<<withOne<<" imparesDistintos="<<oddsets.size()<<endl;
  lists=move(more);
 }
 assert(lists.empty());
 V ex;for(int i=1;i<=21;i++)ex.push_back(i);
 for(int i:{24,25,27})ex.push_back(i);
 assert(witness(ex,6).empty()&&!witness(ex,5).empty());
 cout<<"Ejemplo de 24 comprobado"<<endl;
}
