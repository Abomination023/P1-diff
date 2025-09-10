clear,clf

%% Initialvärden
resolution0 = 100;
i=1;
RKfel = zeros(1,3);
EFfel = zeros(1,3);

hvarden = zeros(1,3);

for resolution = [resolution0, resolution0*2, resolution0*4]

t0=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
theta0 = 0;
x0=(((wR+wL)/2)/((wR-wL)/b))*sin(theta0);
y0=(((wR+wL)/2)/((wR-wL)/b))*cos(theta0)*(-1);
sRK = [x0,y0,theta0];
sEF=sRK;
[xbar,ybar,R,Tlap] = robotcircle(b,wL,wR,x0,y0,theta0);
tstop = (7*pi)/8;
h=(tstop-t0)/resolution;
hvarden(i) = h;
N = round((tstop-t0)/h);
%% euler oc hrk4

for n = 0:N-1
    t = t0+n*h;

k1 = fvel(t,sRK,b,aL,aR,wL,wR);
k2 = fvel(t+(h/2),sRK+(h*k1/2),b,aL,aR,wL,wR);
k3 = fvel(t+(h/2),sRK+(h*k2/2),b,aL,aR,wL,wR);
k4 = fvel(t+h,sRK+h*k3,b,aL,aR,wL,wR);
sRK = sRK + (h/6)*(k1+2*k2+2*k3+k4);

sEF = sEF + h*fvel(t,sEF,b,aL,aR,wL,wR);

end
%% fel
xreal = (((wR+wL)/2)/((wR-wL)/b))*sin(((((wR-wL)/b))*tstop));
yreal = y0-(((wR+wL)/2)/((wR-wL)/b))*(cos(((((wR-wL)/b))*tstop))-1);
thetareal = ((wR-wL)/b)*tstop;
analytiskavarden = [xreal, yreal, thetareal];
EFfel(i) = norm(sEF-analytiskavarden,2);
RKfel(i) = norm(sRK-analytiskavarden,2);
i = i+1;
end

disp("Uppmätta fel för Euler med deltaT, deltaT/2, deltaT/4:")
disp(EFfel)
disp("Uppmätta fel för RK4 med deltaT, deltaT/2, deltaT/4:")
disp(RKfel)

%% noggrannhetsordning;

pEF = polyfit(log(hvarden),log(EFfel),1);
pRK = polyfit(log(hvarden),log(RKfel),1);

disp("Uppmätt noggranhetsordning för Euler")
disp(pEF(1))
disp("Uppmätt noggranhetsordning för RK4")
disp(pRK(1))

disp("Ja, den stämmer med teorin")