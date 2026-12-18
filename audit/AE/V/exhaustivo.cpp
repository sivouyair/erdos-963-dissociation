// Enumeración directa en las ocho orientaciones, sin máscaras ni simetría.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
struct Caps {int prev,next,J,I,IZ;};
Caps tab[89];
const int K[]={50,39,33,20,13,9,8,2,0};
const int hmin[]={16,15,14,9,9};
const int ymax[]={13,10,10,6,2};
using Row=array<int,8>;
// 0 original, 1 nuevas reglas locales en V, 2 nuevas reglas locales en Z.
inline bool test(const Row&r,int i,int mode){
    int x=r[i],y=r[(i+1)%8],z=r[(i+2)%8];
    int v=r[(i+4)%8],e=r[(i+5)%8],h=r[(i+6)%8];
    int a=x+v,c=z+h;
    if(!v && a>=45 && e)return false;
    if(c<9)return true;
    if(!v){
        if(a>=23 && e && h>8)return false;
        if(a>=27 && e && z && e+z>1+tab[a].J)return false;
        if(a>=30 && e && h>(mode?0:1))return false;
        if(a>=36 && z>=2 && y>(mode==2?tab[a].IZ:tab[a].I))return false;
        if(a>=41 && h>=34 && y>(mode?4*(44-a):18))return false;
        return true;
    }
    if(v<7 || x<14)return true;
    assert(x<=22);
    if(x>=21 && z>=3 && v+z>=33 && (v>=17 || h) && y>9)return false;
    if(x>=18 && h>=hmin[x-18] && y>ymax[x-18])return false;
    if(x==17 && (h>=22 || (h>=18 && z))){
        int d=r[(i+3)%8]+r[(i+7)%8];
        if(mode==2 ? y>13 : (e && d>=9 && y>18))return false;
    }
    if(mode!=2 && h>=22 && y>K[x-14])return false;
    if(x>=15 && v>=8 && z>=(mode==2?9:14) && v+z>=(mode==2?46:50)
       && y>(mode==2 && x==17?13:K[x-14]))return false;
    return true;
}
vector<int> opts[89][2];
void run(int mode){
    long long rows=0,volume=0,kept=0;
    for(int a=0;a<=88;a++)for(int b=0;b<=88;b++)for(int c=0;c<=88;c++){
        int d=136-a-b-c;
        if(d<0||d>88)continue;
        int A[]={a,b,c,d};
        bool ok=true;
        for(int i=0;i<4;i++){
            int n=A[i],opp=A[(i+2)%4];
            if(n>=45 && opp>max(0,53-n))ok=false;
            if(mode==2){if(n>55)ok=false;}
            else if(A[(i+3)%4]>tab[n].prev || A[(i+1)%4]>tab[n].next)ok=false;
        }
        if(!ok)continue;
        rows++;
        for(int x:opts[a][c>=9])for(int y:opts[b][d>=9])
        for(int z:opts[c][a>=9])for(int t:opts[d][b>=9]){
            volume++;
            Row r{x,y,z,t,a-x,b-y,c-z,d-t};
            bool pass=true;
            for(int i=0;i<8;i++)if(!test(r,i,mode)){pass=false;break;}
            if(pass){
                kept++;
                for(auto n:r)assert(n==17);
            }
        }
    }
    cout<<"Modo "<<mode<<" cuaternas "<<rows<<" divisiones "<<volume<<" uniformes "<<kept<<endl;
    assert(kept==1 && rows==(mode==2?13017:13001) && volume==(mode==2?161109419:161090159));
}
int main(){
    for(int n=0;n<=88;n++){
        int j;
        auto &s=tab[n];
        cin>>j>>s.prev>>s.next>>s.J>>s.I>>s.IZ;
        assert(cin && j==n);
        for(int b:{0,1})for(int k=0;k<=n;k++)
            if(!k||k==n||max(k,n-k)<=(b?22:44))opts[n][b].push_back(k);
    }
    run(0);
}
