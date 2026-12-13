xmeansure=0:2*1e4:10*1e6;
ymeansure=0:2*1e4:4*1e6;
[X,Y]=meshgrid(xmeansure,ymeansure); 
High=1.4*1e5; 
xC=5*1e6;
yC=2*1e6;
R=6*1e5;
tha=0:pi/10:2*pi;
XC=xC+R*cos(tha);
YC=yC+R*sin(tha);
figure('Name','电流分布') 
plot(XC,YC,'-O')
xlim([xmeansure(1),xmeansure(end)]);
ylim([ymeansure(1),ymeansure(end)]);
axis equal
Num=length(XC);
dlx=XC(1:Num-1)-XC(2:end);
dly=YC(1:Num-1)-YC(2:end);
I=2*1e5; 
XI=(XC(2:end)+XC(1:Num-1))./2;
YI=(YC(2:end)+YC(1:Num-1))./2;
Bxall=zeros(size(X));Byall=zeros(size(X));
Bzall=zeros(size(X));
for m=1:size(X,1)
    for n=1:size(Y,2)
        [Bx,By,Bz] = CalMagfromI(I,dlx,dly,0,X(m,n),Y(m,n),High,XI, YI, 0);
        Byall(m,n)=sum(Bx(:))*1e9;
        Bxall(m,n)=sum(By(:))*1e9;
        Bzall(m,n)=sum(Bz(:))*1e9;
    end
end
xRange=[0,10000000];
yRange=[0,4000000];
fileName='Bz.grd';
WriteSurferGrd(xRange,yRange,Bzall,fileName)
m=size(X,1);
n=size(Y,2);
X_cordinate=reshape(X',[m*n,1]);
Y_cordinate=reshape(Y',[m*n,1]);
Bxxx=reshape(Bxall',[m*n,1]);
Byyy=reshape(Byall',[m*n,1]);
Bzzz=reshape(Bzall',[m*n,1]);
Datacat1=[X_cordinate,Y_cordinate,Bxxx*10000,Byyy,Bzzz];
save data.txt -ascii Datacat1
figure('Name','线圈产生得磁场单位nT')
subplot(221)
contourf(xmeansure,ymeansure,Bxall,20)
grid on
title('Bx',"FontSize",13)
xlabel('Distance/km',"FontSize",13)
ylabel('Distance/km',"FontSize",13)
ax = gca;
ax.YAxis.Exponent = 3
ax.XAxis.Exponent = 3
colorbar
colormap('jet')
subplot(222)
contourf(xmeansure,ymeansure,Byall,20)
grid on
title('By')
xlabel('Distance/km',"FontSize",13)
ylabel('Distance/km',"FontSize",13)
ax = gca;
ax.YAxis.Exponent = 3
ax.XAxis.Exponent = 3
colorbar
subplot(223)
contourf(xmeansure,ymeansure,Bzall,20)
grid on
title('Bz')
xlabel('Distance/km',"FontSize",13)
ylabel('Distance/km',"FontSize",13)
ax = gca;
axis equal;
colorbar
function [Bx,By,Bz] = CalMagfromI(I,dlx,dly,dlz,x,y,z,x0,y0,z0)
C0=4*pi*1e-7/(4*pi).*I;
r3=(sqrt((x-x0).^2+(y-y0).^2+(z-z0).^2)).^3;
Ax=dly.*(z-z0)-dlz.*(y-y0);
Ay=dlz.*(x-x0)-dlx.*(z-z0);
Az=dlx.*(y-y0)-dly.*(x-x0);
Bx=C0.*Ax./r3;
By=C0.*Ay./r3;
Bz=C0.*Az./r3;
end
