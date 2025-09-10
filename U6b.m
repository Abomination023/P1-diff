clear,clf
%% PARAMETRAR
T = 2;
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


%% Newton

for i = 1:1:N
aRvarden(i) = aR;
aR = aR - (momentanradie_aR(b,aR,wR,vL,t)-1)/(dRaRdaR(b,aR,wR,vL,t));
end


%% PLot

figure(1);plot([1:1:N],aRvarden);


%% Konvergens

%antar att slutvärdet är exakt rätt
aRexakt = aRvarden(N)*ones(1,N);
aRfel = abs(aRvarden - aRexakt); 
felkvoter = zeros(1,length(aRfel)-2);

for i = 2:1:length(aRfel)-1

felkvoter(i-1) = log((aRfel(i+1))/(aRfel(i)))/log(aRfel(i)/aRfel(i-1));

end

%% KOD FRÅN U5
t0 = 0;
tstop = 10;
s0 = [0,0,0];

f = @(t,s) fvel(t,s,b,aL,aR,wL,wR)';
options =  odeset("RelTol", 1e-6);
[t,s] = ode45(f,[t0 ,tstop], s0,options);
figure(2);plot(s(:,1),s(:,2));grid on;axis equal;