clc;
clear all;
close all;

disp('DT random signal generation');
n = 0:0.01:1;
x1 = (n >= 0);
x2 = sin(((3 * pi) / 4) * n);
x3 = 3 * x1 + x2;
subplot(2,1,1);
stem(n, x3);
xlabel('time --- > n');
ylabel('amplitude ---> x(n)');
title('DT random signal');

disp('ct random signal generation');
a = input('enter the value of a: ');
t = 0:0.01:1;
x = 3 * exp(-4 * a * t) .* sin(((3 * pi) / 4) * t + (8 * pi) / 7);
subplot(2,1,2);
plot(t, x);
xlabel('time--->t');
ylabel('amplitude-->x(t)');
title('CT random signal');
