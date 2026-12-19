#define FINAL
#include "ampliar.cpp"
int main(){
 K=7;int n,d;
 while(cin>>n>>d){
  assert((n==12||n==13)&&(d==1||d==2));
  List A(n);for(auto&x:A)for(int i=0;i<d;i++)cin>>x[i];
  add(A,d);
 }
 stage();
 for(int d=1;d<=3;d++){
  for(auto a:salida[23][d])show(d,a);
  assert(salida[23][d].empty());
 }
}
