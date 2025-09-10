clear,clf
%% Initialvärden

t0=0;
b=1;
aL=0;
aR=0;
wL=4;
wR=2;
x0=0;
y0 =1.5;
theta0 = 0;
s0 = [x0,y0,theta0];
tstop = pi;
B=(wR+wL)/2;
D=(wR-wL)/b;

%% ODE45
f = @(t,s) fvel(t,s,b,aL,aR,wL,wR)';
options =  odeset("RelTol", 1e-8, "AbsTol", 1e-8);
[t,s] = ode45(f,[t0 ,tstop], s0,options);

%%
disp("Antal tidssteg:")
disp(length(t))


%% felanalys

xyvarden = zeros(length(t),2);

for i = 1:length(t)

xyvarden(i,1) = x0 + (B/D)*sin(D*t(i));
xyvarden(i,2) = y0 - (B/D)*(cos(D*t(i))-1);

end

xfel = abs(s(:,1)-xyvarden(:,1));
yfel = abs(s(:,2)-xyvarden(:,2));

%% plot

plot(t,xfel,"r");hold on;plot(t,yfel,"b"),hold off;grid on;
