% Exponentially Growing Signal
clc;
clear all;
close all;

disp('DT exponential growing signal generation');
N = input('to get the range enter the value of N: ');
a = input('enter positive value for exponentially growing signal: ');
n = 0:0.1:N;
x = exp(a * n);
subplot(2,1,1);
stem(n, x);
xlabel('time');
ylabel('amplitude');
title('DT exponentially growing signal');

disp('ct exponentially growing signal generation');
T = input('enter the value of T: ');
t = 0:0.1:T;
x = exp(a * t);
subplot(2,1,2);
plot(t, x);
xlabel('time--->t');
ylabel('amplitude ---> x(t)');
title('CT exponentially growing signal');
