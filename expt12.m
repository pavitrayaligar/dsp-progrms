clc;
clear all;
close all;
format long;

rp = input('enter the pass band ripple = ');      % 0.5
rs = input('enter the stop band ripple = ');      % 50
wp = input('enter the pass band frequency = ');   % 1200
ws = input('enter the stop band frequency = ');   % 2400
fs = input('enter the sampling frequency = ');    % 10000

w1 = 2 * wp / fs;
w2 = 2 * ws / fs;

% Find the order and critical frequency
[n, wn] = buttord(w1, w2, rp, rs, 's');
disp('n');
disp(n);

% Getting coefficients of b and a
[b, a] = butter(n, wn, 'high');

% Finding magnitude and phase
w = 0:0.01:pi;
[m, ph] = freqz(b, a, w);
mag = 20 * log10(abs(m));
pha = angle(m);

subplot(2,2,1);
plot(ph/pi, mag);
grid on;
title('Butterworth magnitude');

subplot(2,2,2);
plot(ph/pi, pha);
grid on;
title('Butterworth phase');
