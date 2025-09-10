clear,clf



t=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
resolution =100; 
theta = 0;
x=(((wR+wL)/2)/((wR-wL)/b))*sin(theta);
y=(((wR+wL)/2)/((wR-wL)/b))*cos(theta)*(-1);
sRK = [x,y,theta];
sEF=sRK;
[xbar,ybar,R,Tlap] = robotcircle(b,wL,wR,x,y,theta);
i=1;
tstop = Tlap;
h=(tstop-t)/resolution;

%plot
xplotRK =zeros(1,resolution);
yplotRK =zeros(1,resolution);
xplotEF =zeros(1,resolution);
yplotEF =zeros(1,resolution);


for t =t:h:tstop
xplotRK(i)=sRK(1);
yplotRK(i)=sRK(2);
xplotEF(i)=sEF(1);
yplotEF(i)=sEF(2);
%RK4
k1 = fvel(t,sRK,b,aL,aR,wL,wR);
k2 = fvel(t+(h/2),sRK+(h*k1/2),b,aL,aR,wL,wR);
k3 = fvel(t+(h/2),sRK+(h*k2/2),b,aL,aR,wL,wR);
k4 = fvel(t+h,sRK+h*k3,b,aL,aR,wL,wR);
sRK = sRK + (h/6)*(k1+2*k2+2*k3+k4);
%Euelr
sEF = sEF + h*fvel(t,sEF,b,aL,aR,wL,wR);

i=i+1;
end

t=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
resolution =resolution/10; 
theta = 0;
x=(((wR+wL)/2)/((wR-wL)/b))*sin(theta);
y=(((wR+wL)/2)/((wR-wL)/b))*cos(theta)*(-1);
sE10 = [x,y,theta];
[xbar,ybar,R,Tlap] = robotcircle(b,wL,wR,x,y,theta);
i=1;
tstop = Tlap;
h=(tstop-t)/resolution;

yplotE10 = zeros(1,resolution);
xplotE10 = zeros(1,resolution);

for t =t:h:tstop
xplotE10(i)=sE10(1);
yplotE10(i)=sE10(2);
sE10 = sE10 + h*fvel(t,sE10,b,aL,aR,wL,wR);
i=i+1;

end


plot(xplotEF,yplotEF,"k");
grid on;axis equal;hold on;
plot(xplotRK,yplotRK,"r")
plot(xplotE10,yplotE10,"b")
hold off;

