clc;
clear all;
close all;

fc = input('enter the cutoff frequency: ');
fs = input('enter the sampling frequency: ');
N = input('enter the length of fir filter: ');
wc = 2 * fc / fs;
L = N + 1;

WR = rectwin(L);
h1 = fir1(N, wc, 'high', WR);
disp('impulse response from the rectangular window h1 = ');
disp(h1);
figure(1);
freqz(h1);
title('fir filter using rectangular window');

WT = bartlett(L);
h2 = fir1(N, wc, 'high', WT);
disp('impulse response from the bartlett or triangular window h2 = ');
disp(h2);
figure(2);
freqz(h2);
title('fir filter using bartlett or triangular window');

WH = hamming(L);
h3 = fir1(N, wc, 'high', WH);
disp('impulse response from the hamming window h3 = ');
disp(h3);
figure(3);
freqz(h3);
title('fir filter using hamming window');

WHn = hanning(L);
h4 = fir1(N, wc, 'high', WHn);
disp('impulse response from the hanning window h4 = ');
disp(h4);
figure(4);
freqz(h4);
title('fir filter using hanning window');
