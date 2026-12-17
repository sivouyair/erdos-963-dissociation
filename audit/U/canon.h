T canonical2(T t){
 I X[5],Y[5];
 for(int i=0;i<5;i++){X[i]=lo(t[i]);Y[i]=(t[i]-X[i])/R;}
 auto det=[&](int i,int j,int k){return (X[j]-X[i])*(Y[k]-Y[i])-(X[k]-X[i])*(Y[j]-Y[i]);};
 I lim=0;
 for(int i=0;i<5;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)lim=max(lim,abs(det(i,j,k)));
 if(!lim)abort();
 T best;best.fill(LLONG_MAX);
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j)for(int k=0;k<5;k++)if(abs(det(i,j,k))==lim){
  T u={};I g=lim;
  for(int l=0;l<5;l++)g=gcd(g,gcd(det(i,l,k),det(i,j,l)));
  I sign=det(i,j,k)>0?1:-1;
  if(lim/g>1200)abort();
  for(int l=0;l<5;l++)u[l]=(det(i,l,k)/g+R*(det(i,j,l)/g))*sign;
  best=min(best,canon(u));
 }
 return best;
}
T canonical3(T t){
 V a={},b={},c={};
 for(int i=0;i<4;i++){
  I z=t[i]-t[4];a[i]=lo(z);z=(z-a[i])/R;b[i]=lo(z);c[i]=(z-b[i])/R;
 }
 auto row=prim(cross(a,b,c));
 T x={row[0],row[1],row[2],row[3],-accumulate(row.begin(),row.end(),0LL)};
 sort(x.begin(),x.end());T y=x;reverse(y.begin(),y.end());for(I&v:y)v=-v;
 x=min(x,y);if(!x[0])abort();
 T u={};
 for(int j=1;j<4;j++)for(int k=0;k<4;k++)u[k]=R*u[k]+(k==j?x[0]:k==0?-x[j]:0);
 return canon(u);
}
