// Las filas son relaciones sobre cuatro parámetros impares independientes al inicio.
#include <bits/stdc++.h>
using namespace std;
using Z=long long;
using V=array<Z,4>;
using Mat=vector<V>;
const V cero={};
int piv(V a){for(int i=0;i<4;i++)if(a[i])return i;return 4;}
V norm(V a){
 Z g=0;for(Z x:a)g=gcd(g,x);
 if(!g)return a;
 if(a[piv(a)]<0)g=-g;
 for(Z &x:a)x/=g;
 return a;
}
V contra(V a,V b){
 int i=piv(b);if(!a[i])return a;
 V r;for(int j=0;j<4;j++)r[j]=a[j]*b[i]-b[j]*a[i];
 return norm(r);
}
V resto(V a,const Mat&M){
 for(auto b:M)a=contra(a,b);
 return norm(a);
}
bool permitido(V a){return accumulate(a.begin(),a.end(),0LL)%2==0;}
Mat anadir(Mat M,V a){
 for(V &b:M)b=contra(b,a);
 M.push_back(a);sort(M.begin(),M.end());return M;
}
Mat X,pares,prohibidas;
vector<Mat> inicial;
set<Mat> visto;
set<vector<Z>> numeros,sol;
long long nodos[4],libres[4];
Mat filas(const Mat&F){
 Mat L;
 for(int n=1;n<243;n++){
  int i=n;V r={};int s=0;
  for(auto v:F){
   int w=i%3;i/=3;
   if(w==2)w=-1;
   if(w){s++;for(int j=0;j<4;j++)r[j]+=w*v[j];}
  }
  if(s>=3&&permitido(r))L.push_back(norm(r));
 }
 sort(L.begin(),L.end());L.erase(unique(L.begin(),L.end()),L.end());return L;
}
void combinaciones(const Mat&F,int n,Mat&temp,int start,vector<Mat>&L){
 if(!n){L.push_back(filas(temp));return;}
 for(int i=start;i+n<=int(F.size());i++){
  temp.push_back(F[i]);combinaciones(F,n-1,temp,i+1,L);temp.pop_back();
 }
}
// Devuelve verdadero si al añadir x no se crea una selección disociada de cinco.
bool distinto(const vector<Z>&a,Z x){
 for(int i=0;i<int(a.size());i++)for(int j=0;j<i;j++)
 for(int k=0;k<j;k++)for(int l=0;l<k;l++){
  Z t[]={a[i],a[j],a[k],a[l]},S[16]={};bool dis=true;
  for(int b=0;b<4&&dis;b++){
   int n=1<<b;
   for(int w=0;w<n;w++){
    S[w+n]=S[w]+t[b];
    for(int p=0;p<n;p++)if(S[w+n]==S[p])dis=false;
   }
  }
  if(!dis)continue;
  bool posible=false;
  for(int p=0;p<16&&!posible;p++)for(int q=0;q<16;q++)if(S[p]-S[q]==x){posible=true;break;}
  if(!posible)return false;
 }
 return true;
}
int meta=11;
void completa(vector<Z>&F,vector<Z>&P,int i){
 if(int(F.size())==meta){auto A=F;sort(A.begin(),A.end());sol.insert(A);return;}
 for(;i+meta-int(F.size())<=int(P.size());i++)if(distinto(F,P[i])){
  F.push_back(P[i]);completa(F,P,i+1);F.pop_back();
 }
}
// Los puntos de una recta se normalizan por su máximo común divisor.
void recta(const Mat&M){
 V a={};int m=0;
 for(auto r:M)m|=1<<piv(r);
 int i=__builtin_ctz(15^m);
 a[i]=1;for(auto r:M)a[i]*=r[piv(r)];
 for(auto r:M)a[piv(r)]=-r[i]*(a[i]/r[piv(r)]);
 a=norm(a);
 for(auto x:a)if(x%2==0)return;
 auto valor=[&](V b){return abs(inner_product(a.begin(),a.end(),b.begin(),0LL));};
 for(auto b:prohibidas)if(!valor(b))return;
 vector<Z> F;for(auto b:X)F.push_back(valor(b));sort(F.begin(),F.end());
 if(!numeros.insert(F).second)return;
 vector<Z> G;
 for(auto x:F){if(G.size()>=4&&!distinto(G,x))return;G.push_back(x);}
 vector<Z>P;
 for(auto b:pares){Z t=valor(b);if(t&&distinto(F,t))P.push_back(t);}
 sort(P.begin(),P.end());P.erase(unique(P.begin(),P.end()),P.end());
 if(P.size()+F.size()>=size_t(meta))completa(F,P,0);
}
void visita(const Mat&M);
// Cada cláusula carece de restricciones si alguna igualdad es idéntica.
// Si queda una cláusula pendiente se visitan todos sus núcleos posibles.
bool exige(const vector<Mat>&L,const Mat&M){
 Mat mejor;bool falta=false;
 for(const auto&cl:L){
  Mat R;bool si=false;
  for(auto a:cl){
   a=resto(a,M);
   if(a==cero){si=true;break;}
   if(permitido(a))R.push_back(a);
  }
  if(si)continue;
  sort(R.begin(),R.end());R.erase(unique(R.begin(),R.end()),R.end());
  if(!falta||R.size()<mejor.size()){mejor=move(R);falta=true;if(mejor.empty())break;}
 }
 if(!falta)return true;
 for(auto a:mejor)visita(anadir(M,a));
 return false;
}
// Proyección exacta de las formas al subespacio. En cada coordenada libre
// se elimina el pivote sin dividir una fila por separado.
V proyectar(V a,const Mat&M){
 for(auto b:M){
  int i=piv(b);V r;for(int j=0;j<4;j++)r[j]=a[j]*b[i]-a[i]*b[j];a=r;
 }
 return a;
}
struct Forma {V original; Z valor;};
// Codificar la proyección con base mayor que cada dígito de una relación.
vector<Forma> formas(const Mat&M){
 Mat P=X;P.insert(P.end(),pares.begin(),pares.end());
 Z maximo=0;
 for(auto &a:P){
  a=proyectar(a,M);
  for(Z x:a)maximo=max(maximo,abs(x));
 }
 Z base=5*maximo+1;
 vector<Forma>L;
 for(int i=0;i<int(P.size());i++){
  Z s=0;for(auto x:P[i])s=s*base+x;
  assert(abs(s)<LLONG_MAX/8);
  L.push_back({i<int(X.size())?X[i]:pares[i-X.size()],s});
 }
 return L;
}
using Fila=array<int,5>;
bool libre(const vector<Forma>&P,Fila I){
 Z S[16]={};for(int j=0;j<5;j++){
  int n=1<<j;Z t=P[I[j]].valor;
  for(int l=0;l<n;l++){
   Z v=S[l]+t;
   for(int h=0;h<n;h++)if(v==S[h])return false;
   if(n<16)S[l+n]=v;
  }
 }
 return true;
}
void extiende(vector<int>&F,const vector<Forma>&P,const Mat&M,int i,set<Fila>&tratados){
 if(int(F.size())==meta){
  cerr<<"familia ";for(auto a:M)for(auto s:a)cerr<<s<<" ";cerr<<" :";for(int i:F){cerr<<" ";for(auto s:P[i].original)cerr<<s<<",";}cerr<<endl;return;
 }
 for(;i+meta-int(F.size())<=int(P.size());i++){
  if(!P[i].valor)continue;
  bool ok=true;
  for(int a:F)if(abs(P[a].valor)==abs(P[i].valor))ok=false;
  if(!ok)continue;
  for(int a=0;a<int(F.size())&&ok;a++)for(int b=0;b<a&&ok;b++)for(int c=0;c<b&&ok;c++)for(int d=0;d<c&&ok;d++){
   Fila I={F[d],F[c],F[b],F[a],i};
   if(!libre(P,I))continue;
   ok=false;
   if(tratados.insert(I).second){
    Mat L;for(int j:I)L.push_back(P[j].original);
    if(exige({filas(L)},M))abort();
   }
  }
  if(ok){F.push_back(i);extiende(F,P,M,i+1,tratados);F.pop_back();}
 }
}
void visita(const Mat&M){
 for(auto a:M)if(!permitido(a))return;
 // Una resta de dos ecuaciones, hecha primitiva, también debe tener suma par.
 for(size_t i=0;i<M.size();i++)for(size_t j=0;j<i;j++){
  V a;for(int l=0;l<4;l++)a[l]=M[i][l]-M[j][l];
  if(!permitido(norm(a)))return;
 }
 if(M.size()==3){nodos[3]++;recta(M);return;}
 if(!visto.insert(M).second)return;
 nodos[M.size()]++;
 for(auto a:prohibidas)if(resto(a,M)==cero)return;
 if(!exige(inicial,M))return;
 libres[M.size()]++;
 vector<int>F(X.size());iota(F.begin(),F.end(),0);set<Fila> tratados;
 extiende(F,formas(M),M,X.size(),tratados);
}
int main(int argc,char**argv){
 Mat B;
 for(int i=0;i<4;i++){V a={};a[i]=1;B.push_back(a);}
 for(int n=1;n<81;n++){
  int j=n;V v={};
  for(auto &x:v){x=j%3;j/=3;if(x==2)x=-1;}
  if(v[piv(v)]==1&&permitido(v))pares.push_back(v);
 }
 assert(pares.size()==20);
 if(argc>1)reverse(pares.begin(),pares.end());
 int k,id=0;
 while(cin>>k){
  X=B;while(k--){V a;for(auto &x:a)cin>>x;if(argc>1){rotate(a.begin(),a.begin()+1,a.end());a[2]=-a[2];}X.push_back(a);}
  prohibidas=pares;
  for(int i=0;i<int(X.size());i++)for(int j=0;j<i;j++)for(int s:{-1,1}){
   V a;for(int h=0;h<4;h++)a[h]=X[i][h]+s*X[j][h];prohibidas.push_back(norm(a));
  }
  Mat F;inicial.clear();combinaciones(X,5,F,0,inicial);visto.clear();
  visita({});
  cerr<<++id<<" nodos";for(auto x:nodos)cerr<<" "<<x;cerr<<" libres";for(auto x:libres)cerr<<" "<<x;
  cerr<<" listas "<<numeros.size()<<" soluciones "<<sol.size()<<endl;
 }
 for(auto a:sol){for(auto x:a)cout<<x<<" ";cout<<"\n";}
}
