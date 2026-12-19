#define SEGUNDA
#include "arbol.cpp"
int main(){
 int n,d;set<List> C[15][4];
 while(cin>>n>>d){
  assert(n>=12&&n<=14&&d<=2&&d>0);
  List A(n);for(auto&x:A)for(int i=0;i<d;i++)cin>>x[i];
  for(auto&I:choose(n,6))assert(!freeQ(pick(A,I)));
  if(d==2){
   // Se consideran todos los triángulos no degenerados.
   C[n][d].insert(canon(A,d));
  }else C[n][d].insert(simple(A));
 }
 for(int n:{12,13,14})for(int d=1;d<=2;d++){
  cerr<<n<<" "<<d<<" "<<C[n][d].size()<<endl;
  for(auto A:C[n][d]){cout<<n<<" ";show(d,A);}
 }
}
