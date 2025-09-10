clear,clf
%% Initialvärden

t0=0;
b=1;
aL=3;
aR=3;
wL=5;
wR=1;
theta0 = 0;
x0=0;
y0=0;
s0 = [x0,y0,theta0];
tstop = 10;

%% ODE45
f = @(t,s) fvel(t,s,b,aL,aR,wL,wR)';
options =  odeset("RelTol", 1e-6);
[t,s] = ode45(f,[t0 ,tstop], s0,options);

%% PLOT

plot(s(:,1),s(:,2));grid on;axis equal;