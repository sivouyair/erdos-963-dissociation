// Segunda comprobación del cierre numérico. No usa los núcleos ni las parejas de Python.
#include <bits/stdc++.h>
using namespace std;
using V=vector<int>;
const int B=512;
using Bits=bitset<2*B+1>;
bool seis(const V &v, int i=0, int k=6, set<int> s={0}){
 if(!k)return true;
 for(int j=i;j+k<=(int)v.size();j++){
  auto t=s;
  for(int w:s)t.insert(w+v[j]);
  if(t.size()==2*s.size()&&seis(v,j+1,k-1,t))return true;
 }
 return false;
}
V A; vector<Bits> todas;Bits comun;
long long total, grupos, pasan, tras, adm, dentro, pasanDentro;
int corte;
void desplaza(V z){
 tras++;
 z.insert(z.begin(),0);
 // Buscar seis sin ninguna relación equilibrada por sumas con la misma cardinalidad.
 V T;bool ok=false;
 vector<int> masks;
 for(int m=0;m<(1<<14);m++)if(__builtin_popcount(m)==6)masks.push_back(m);
 sort(masks.begin(),masks.end(),[](int a,int b){if(a==b)return false;return ((a>>__builtin_ctz(a^b))&1)!=0;});
 for(int m:masks){
  if(ok)break;
  T.clear();for(int i=0;i<14;i++)if((m>>i)&1)T.push_back(z[i]);
  set<pair<int,int>> S={{0,0}};
  for(int x:T){auto U=S;for(auto [n,y]:U)S.emplace(n+1,y+x);}
  ok=S.size()==64;
 }
 assert(ok);
 set<pair<int,int>> cambios;
 for(int m=1;m<729;m++){
  int n=0,y=0,r=m;
  for(int t:T){int e=r%3;r/=3;if(e==2)e=-1;n+=e;y-=e*t;}
  if(!n)continue;
  if(n<0)n=-n,y=-y;
  int g=gcd(n,y);n/=g;y/=g;
  if(n%2==0)cambios.emplace(n,y);
 }
 for(auto [n,y]:cambios){
  V F;for(int j:z)F.push_back(abs(n*j+y));
  if(set<int>(F.begin(),F.end()).size()!=14)continue;
  adm++;for(int a:A)F.push_back(n*a);
  assert(seis(F));
 }
}
vector<vector<bool>> vecino;
void buscar(const V &Y, V &T,bool dist){
 if((int)T.size()==(dist?13:14)){
  if(dist){desplaza(T);return;}
  grupos++;dentro+=T.back()<corte;
  if(seis(T))return;
  pasan++;pasanDentro+=T.back()<corte;V L=T;for(int a:A)L.push_back(a*2);
  assert(seis(L));return;
 }
 for(size_t j=0;j<Y.size()&&T.size()+Y.size()-j>=(dist?13:14);j++){
  int x=Y[j];V L;
  for(size_t i=j+1;i<Y.size();i++)if(dist?comun[B+Y[i]-x]:vecino[x][Y[i]])L.push_back(Y[i]);
  T.push_back(x);buscar(L,T,dist);T.pop_back();
 }
}
int main(){
 int x;
 while(cin>>x){
  A={x};for(int j=1;j<11;j++){cin>>x;assert(cin&&x>A.back());A.push_back(x);}
  assert(A[0]>0&&A.back()<B/4);total++;
  todas.clear();comun.set();
  for(int m=0;m<(1<<11);m++)if(__builtin_popcount(m)==4){
   Bits R;R[B]=1;bool dis=true;
   for(int j=0;j<11;j++)if((m>>j)&1){
    int v=A[j];if(R[B+v]){dis=false;break;}
    R=R|(R<<v)|(R>>v);
   }
   if(dis){todas.push_back(R);comun&=R;}
  }
  assert(!todas.empty());
  sort(todas.begin(),todas.end(),[](const Bits &a,const Bits &b){return a.count()<b.count();});
  // Para x >= 4L toda semisuma con x supera L. Las diferencias pequeñas
  // fuerzan a que todas las semisumas superen L. Aquí L se toma de la unión completa.
  Bits U;for(auto &r:todas)U|=r;int L=B;while(!U[B+L])L--;
  V Z,T;for(int j=1;j<=L;j++)if(comun[B+j])Z.push_back(j);
  buscar(Z,T,true);
  // Por encima de 2L solo hay vecinos por diferencia. Con menos de 13
  // distancias posibles, el máximo ha de estar por debajo de 2L.
  int fin=(Z.size()<13?2:4)*L;
  corte=4*Z.back();
  vecino.assign(fin,vector<bool>(fin,false));V Y;
  for(int i=1;i<fin;i+=2){
   Y.push_back(i);
   for(int j=i+2;j<fin;j+=2){
    int a=(j-i)/2,b=(j+i)/2;
    if(a>L)break;
    if(comun[B+a]||(b<=L&&comun[B+b])){vecino[i][j]=true;continue;}
    if(b>L)continue;
    bool bien=true;
    for(auto &r:todas)if(!r[B+a]&&!r[B+b]){bien=false;break;}
    vecino[i][j]=bien;if(bien)corte=max(corte,4*b);
   }
  }
  buscar(Y,T,false);
 }
 cout<<"Listas "<<total<<", traslaciones "<<tras<<", admisibles "<<adm<<endl;
 cout<<"Grupos en intervalo ampliado "<<grupos<<", pasan solo impares "<<pasan<<", finales 0"<<endl;
 cout<<"Grupos con el corte de Python "<<dentro<<", pasan solo impares "<<pasanDentro<<endl;
 V ejemplo;for(int j=1;j<=21;j++)ejemplo.push_back(j);
 for(int a:{24,25,27})ejemplo.push_back(a);
 assert(!seis(ejemplo));cout<<"Ejemplo de 24 sin seis comprobado"<<endl;
}
