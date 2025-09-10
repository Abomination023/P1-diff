%Initialvärden

t=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
resolution = 100; %cirkeln har inte rätt radie om upplösningen är för låg
tstop=pi;
h=(tstop-t)/resolution;
theta = 0;
x =(((wR+wL)/2)/((wR-wL)/b))*sin(theta);
y=(((wR+wL)/2)/((wR-wL)/b))*cos(theta)*(-1);
s = [x,y,theta];
[ xbar , ybar ,R , Tlap ] = robotcircle(b,wL,wR,x,y,theta);
i=1;

%plot
xplot =zeros(1,resolution);
yplot = zeros(1,resolution);

%euler

for t = t:h:tstop
xplot(i) = s(1);
yplot(i)=s(2);
dsdt = fvel(t,s,b,aL,aR,wL,wR);
s = s + h*dsdt;
i=i+1;
end

plot(xplot,yplot);
grid on;
axis equal;

