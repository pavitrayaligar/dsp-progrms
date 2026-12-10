clc;
clear all;
close all;

disp('DT unit step signal generation');
N = input('to get the range enter the value of N: ');
n = -N:1:N;
DTunitstep = (n >= 0);
subplot(2,1,1);
stem(n, DTunitstep);
xlabel('time--->n');
ylabel('amplitude ---> u(n)');
title('DT unit step signal');

disp('ct unit step signal generation');
T = input('enter the value of T: ');
t = -T:1:T;
CTunitstep = (t >= 0);
subplot(2,1,2);
plot(t, CTunitstep);
xlabel('time--->t');
ylabel('amplitude ---> x(t)');
title('CT unit step signal');
