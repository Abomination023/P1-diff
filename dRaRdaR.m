function R = dRaRdaR(b,aR,wR,vL,t)

R = -t * (b + vL^2) / (2 * (aR*t - vL + wR)^2);

end
