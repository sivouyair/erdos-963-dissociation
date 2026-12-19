#define SEGUNDA
#include "arbol.cpp"
set<List> agenda[5],salida[25][5];
long long nodes[5],tests[5],joins[5];
int K; // Se excluyen K libres en la unión.
List reduce_basis(List a,int d){
 // Una columna por parámetro. Hacemos diagonales las primeras filas independientes.
 for(int k=0;k<d;k++){
  int z=-1;
  for(int i=0;i<a.size();i++){
   for(int j=k;j<d;j++)if(a[i][j]){
    z=i;for(auto&v:a)swap(v[j],v[k]);break;
   }
   if(z>=0)break;
  }
  assert(z>=0);
  V p=a[z];
  for(int j=0;j<d;j++)if(j!=k&&p[j]){
   Z g=0;for(auto&v:a){v[j]=v[j]*p[k]-v[k]*p[j];g=gcd(g,v[j]);}
   assert(g);for(auto&v:a)v[j]/=g;
  }
  Z g=0;for(auto&v:a)g=gcd(g,v[k]);if(p[k]<0)g=-g;
  for(auto&v:a)v[k]/=g;
 }
 for(int k=0;k<d;k++){
  for(auto&v:a)if(v[k]){if(v[k]<0)for(auto&w:a)w[k]*=-1;break;}
 }
 return a;
}
List normal(List a,int d){
 if(d>1)return reduce_basis(a,d);
 a=prim(a);if(a.back()[0]%2==0)return {};
 V y=a.back();a.pop_back();
 for(auto x:a)if(x[0]%2)return {};
 sort(a.begin(),a.end());V l=a.front();for(auto&x:a)x=x-l;y=y-l;
 List b;for(auto i=a.rbegin();i!=a.rend();i++)b.push_back(a.back()-*i);
 b.push_back(a.back()-y);a.push_back(y);return min(a,b);
}
void queuejob(List a,int d){
 if(set<V>(a.begin(),a.end()).size()!=a.size())return;
 a=normal(a,d);if(!a.empty())agenda[d].insert(a);
}
struct Work{
 int d,n,target;List ref,A,B;set<V> cuts;
 void cut(V v){
  if(d<=1||v==zero)return;
  Z g=0;for(Z t:v.v)g=gcd(g,t);if(v<zero)g=-g;for(auto&t:v.v)t/=g;
  cuts.insert(v);
 }
 void specialize(List q){if(d>1)for(auto v:values(q,0))if(v>zero)cut(v);}
 struct Row{List Q,D,S;};
 vector<Row> rows;
 bool par(V x,V y){
    for(auto&r:rows){
     if(binary_search(r.D.begin(),r.D.end(),x-y)||binary_search(r.S.begin(),r.S.end(),x+y))continue;
     if(d>1){
      specialize(r.Q);
      for(auto v:r.D)cut(x-y-v);
      for(auto v:r.S)cut(x+y-v);
     }
     return false;
    }
    return true;
 }
 bool usable(V x){
  if(!par(x,B.back()))return false;
  for(int s=2;s<=min(K-1,(int)B.size());s++){
   // s miembros de B, K-1-s del lado A, y el nuevo x.
   for(auto &J:choose(B.size(),s)){
    if(J.back()!=B.size()-1)continue;
    List U=pick(B,J);U.push_back(x);
    if(s==K-2&&freeQ(U)){specialize(U);return false;}
    if(s==K-2)continue;
    for(auto &I:choose(n,K-1-s)){
     List Q=pick(A,I);Q.insert(Q.end(),U.begin(),U.end());
     if(freeQ(Q)){specialize(Q);return false;}
    }
   }
  }
  return true;
 }
 void search(const List&E){
  if(B.size()>=target){
   List out=A;out.insert(out.end(),B.begin(),B.end());
   joins[d]++;
   salida[out.size()][d].insert(simple(out));
   if(n!=7||B.size()==7)return;
  }
  if(E.size()+B.size()<target||B.size()>=n)return;
  for(int i=0;i<E.size();i++){
   if(E.size()-i+B.size()<target)break;
   B.push_back(E[i]);List F;
   for(int j=i+1;j<E.size();j++)if(usable(E[j]))F.push_back(E[j]);
   search(F);B.pop_back();
  }
 }
 void run(List input,int dim){
  ref=input;d=dim;A=ref;V y=A.back();A.pop_back();B={y};n=A.size();target=(K==6?12:23)-n;
  for(auto&I:choose(n,K-2)){
   List Q=pick(A,I);if(freeQ(Q))rows.push_back({Q,values(Q,0),values(Q,2)});
  }
  assert(!rows.empty());
  if(reversa)reverse(rows.begin(),rows.end());
  auto&f=rows[0];specialize(f.Q);set<V>cand;
  for(auto v:f.D)cand.insert(y+v);
  for(auto v:f.S)cand.insert(v-y);
  List E;
  for(auto x:cand){
   if(x==y||find(A.begin(),A.end(),x)!=A.end())continue;
   if(par(x,y))E.push_back(x);
  }
  if(reversa)reverse(E.begin(),E.end());
  if((int)E.size()+1>=target){tests[d]++;search(E);}
  for(V r:cuts)queuejob(project(ref,r,d),d-1);
 }
};
void add(List A,int d){
 V v=A[0];for(auto&x:A)x=x-v;
 A.push_back(unit(d));queuejob(A,d+1);
}
void stage(){
 for(int i=4;i>0;i--){
  cerr<<"dim "<<i<<" bases "<<agenda[i].size()<<endl;
  for(auto &q:agenda[i]){Work w;w.run(q,i);nodes[i]++;}
  cerr<<nodes[i]<<" pasan "<<tests[i]<<" completos "<<joins[i]<<" perfiles";
  for(int n:{12,13,14,23})cerr<<" "<<salida[n][i].size();cerr<<endl;
  agenda[i].clear();
 }
}
#ifndef FINAL
int main(int argc,char**argv){
 init();K=6;
 for(int n:{6,7})for(int d=1;d<=3;d++)for(auto A:small[n][d])add(A,d);
 stage();
 for(int d=1;d<=4;d++)assert(salida[14][d].empty());
 for(int n:{12,13,14})for(int d=1;d<=4;d++)for(auto A:salida[n][d]){cout<<n<<" ";show(d,A);}
}
#endif
