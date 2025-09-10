clear,clf

%Initialvärden
resolution0 = 100;
i=1;
RKfel = zeros(1,3);
EFfel = zeros(1,3);


for resolution = [resolution0, resolution0*2, resolution0*4]

t0=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
theta = 0;
x=(((wR+wL)/2)/((wR-wL)/b))*sin(theta);
y=(((wR+wL)/2)/((wR-wL)/b))*cos(theta)*(-1);
sRK = [x,y,theta];
sEF=sRK;
[xbar,ybar,R,Tlap] = robotcircle(b,wL,wR,x,y,theta);
tstop = (7*pi)/8;
h=(tstop-t0)/resolution;
N = round((tstop-t0)/h);


for n = 0:N-1

k1 = fvel(t,sRK,b,aL,aR,wL,wR);
k2 = fvel(t+(h/2),sRK+(h*k1/2),b,aL,aR,wL,wR);
k3 = fvel(t+(h/2),sRK+(h*k2/2),b,aL,aR,wL,wR);
k4 = fvel(t+h,sRK+h*k3,b,aL,aR,wL,wR);
sRK = sRK + (h/6)*(k1+2*k2+2*k3+k4);

sEF = sEF + h*fvel(t,sEF,b,aL,aR,wL,wR);

end
xreal = (((wR+wL)/2)/((wR-wL)/b))*sin(((((wR-wL)/b))*t));
EFfel(i) = abs(sEF(1)-xreal);
RKfel(i) = abs(sRK(1)-xreal);

i = i+1;
end


