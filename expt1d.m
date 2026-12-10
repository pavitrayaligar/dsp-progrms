clc;
clear all;
close all;

disp('DT sinusoidal signal generation');
N = input('to get the range enter the value of N: ');
f = input('enter the frequency: ');
A = input('enter the amplitude of the sine wave: ');
n = 0:0.01:N;
x = A * sin(2 * pi * f * n);
subplot(2,1,1);
stem(n, x);
xlabel('time --- > n');
ylabel('amplitude ---> x(n)');
title('DT sinusoidal signal');

disp('ct sinusoidal signal generation');
T = input('enter the value of T: ');
t = 0:0.01:T;
x = A * sin(2 * pi * f * t);
subplot(2,1,2);
plot(t, x);
xlabel('time--->t');
ylabel('amplitude-->x(t)');
title('CT sinusoidal signal');
