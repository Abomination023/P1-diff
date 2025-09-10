%Initialvärden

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
s = [x,y,theta];
[xbar,ybar,R,Tlap] = robotcircle(b,wL,wR,x,y,theta);
i=1;
tstop = Tlap;
h=(tstop-t)/resolution;

%plot
xplot =zeros(1,resolution);
yplot = zeros(1,resolution);

%RK4
for t =t:h:tstop
xplot(i) = s(1);
yplot(i)=s(2);
k1 = fvel(t,s,b,aL,aR,wL,wR);
k2 = fvel(t+(h/2),s+(h*k1/2),b,aL,aR,wL,wR);
k3 = fvel(t+(h/2),s+(h*k2/2),b,aL,aR,wL,wR);
k4 = fvel(t+h,s+h*k3,b,aL,aR,wL,wR);
s = s + (h/6)*(k1+2*k2+2*k3+k4);
i=i+1;
end

plot(xplot,yplot);
grid on;axis equal;

