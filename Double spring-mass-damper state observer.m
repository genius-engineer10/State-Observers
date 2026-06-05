clear all;clc;close all;
% parameters
m1=5; m2=10; 
k1=10; k2=20;
d1=5; d2=10;
% state space 

A=[0 1 0 0;
    -(k1+k2)/m1 -(d1+d2)/m1 k2/m1 d2/m1;
    0  0 0 1;
    k2/m2 d2/m2 -k2/m2 -d2/m2];
B=[0; 0; 0; 1/(m2)];
C=[0 0 1 0];
D=[];

sys = ss(A,B,C,D);
x0true = [3;1;-3;-2];
t = 0:0.1:10;
ip = 10*ones(size(t));
[y,tOut,x] = lsim(sys,ip,t,x0true);


% desired pole locations
poleLocation=[-4; -6; -2+2i; -2-2i];

L = place(A',C',poleLocation);

% observer matrix
Acl=A-L'*C;
Ahat = Acl;
Bhat = [B L'];
Chat = eye(4,4);
Dhat = [];
ipUY = [ip;y'];
sysobs = ss(Ahat,Bhat,Chat,Dhat);
x0hat = [0;0;0;0];
[Yhat,tout,xhat] = lsim(sysobs,ipUY,t,x0hat);

%plots
subplot(2,2,1)
hold on
plot(t,x(:,1),'y')
plot(t,xhat(:,1),'r')
legend('x_1','xhat_1')
title('State 1')
xlabel('Time')
ylabel('d1')

subplot(2,2,2)
hold on
plot(t,x(:,2),'y')
plot(t,xhat(:,2),'r')
legend('x_2','xhat_2')
title('State 2')
xlabel('Time')
ylabel('d1_dot')

subplot(2,2,3)
hold on
plot(t,x(:,3),'y')
plot(t,xhat(:,3),'r')
legend('x_3','xhat_3')
title('State 3')
xlabel('Time')
ylabel('d2')

subplot(2,2,4)
hold on
plot(t,x(:,4),'y')
plot(t,xhat(:,4),'r')
legend('x_4','xhat_4')
title('State 4')
xlabel('Time')
ylabel('d2_dot')