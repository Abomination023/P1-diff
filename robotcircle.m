
function [ xbar , ybar ,R , Tlap ] = robotcircle (b , wL , wR , x0 , y0, theta0)

B = (wR+wL)/2;
D=(wR-wL)/b;

xbar = x0-((B/D)*sin(theta0));
ybar = y0+((B/D)*cos(theta0));
R=abs(B/D); %gör absad för riktning spelar ej roll.
Tlap = abs((2*pi)/D); %absar för negativ tid är skumt
end
