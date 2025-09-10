function R = momentanradie_aR(b,aR,wR,vL,t)

R = ((b)+((aR*t + wR)*vL))/((2)*((aR*t + wR)-vL));

end