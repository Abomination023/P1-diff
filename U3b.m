%Initialvärden
x =0;
y=0;
theta=0;
s = [x,y,theta];
t=0;
b=0;
aL=0;
aR=0;
wL=0;
wR=0;
resolution = 1000;
tstop=1000;
h=(tstop+t)/resolution;

%euler
dsdt = fvel(t,s,b,aL,aR,wL,wR);

while t<=tstop
s = s + h*dsdt;
t=t+h;
end