clc;
clear all;
close all;

disp('DT impulse signal generation');
N = input('to get the range enter the value of N: ');
n = -N:1:N;
DTimpulse = (n == 0);
subplot(2,2,1);
stem(n, DTimpulse);
xlabel('time--->n');
ylabel('amplitude ---> x(n)');
title('unit impulse signal');

disp('ct unit impulse signal generation');
T = input('enter the value of T: ');
t = -T:1:T;
CTimpulse = (t == 0);
subplot(2,2,2);
plot(t, CTimpulse);
xlabel('time--->t');
ylabel('amplitude ---> x(t)');
title('CT unit impulse signal');
