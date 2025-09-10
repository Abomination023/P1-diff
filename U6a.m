clear,clf
%% PARAMETRAR
T = 1;
t=T;
aL = 0.4;
wR = 3;
wL = 1;
b = 1;
%vR = aR*t + wR;
vL = aL*t + wL;
aR0 = 1;
aR = aR0;
N = 10;
aRvarden = zeros(1,N);

%% Anteckningar
% T = 1 -> R =1 
% vill lösa f(aR) = R(aR)-1 = 0
%R = ((b)+(vR*vL))/((2)*(vR-vL)) <=>  ((b)+((aR*t + wR)*vL))/((2)*((aR*t + wR)-vL)) 
%R(aR) under funktionen momentanradie_aR
%R'(aR) under funktionen dRaRdaR


%% Newton


for i = 1:1:N
aRvarden(i) = aR;
aR = aR - (momentanradie_aR(b,aR,wR,vL,t)-1)/(dRaRdaR(b,aR,wR,vL,t));
end


%% PLot
plot([1:1:N],aRvarden);


%% Konvergens

%antar att slutvärdet är exakt rätt
aRexakt = aRvarden(N)*ones(1,N);
aRfel = abs(aRvarden - aRexakt); 
felkvoter = zeros(1,length(aRfel)-2);

for i = 2:1:length(aRfel)-1

felkvoter(i-1) = log((aRfel(i+1))/(aRfel(i)))/log(aRfel(i)/aRfel(i-1));

end