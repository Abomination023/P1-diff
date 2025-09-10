function dsdt = fvel(t,s,b,aL,aR,wL,wR)

vR = aR*t + wR;
vL = aL*t + wL;
v = (vR+vL)/2;
dxdt = v*cos(s(3));
dydt = v*sin(s(3));
dthetadt = (vR-vL)/b;

dsdt = [dxdt,dydt,dthetadt];

end

