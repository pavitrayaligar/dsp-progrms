clc;
clear all;
close all;

% Input signal sequence
x = input('Enter the value of signal sequence x[n]: ');
N = length(x);      % Length of the sequence
X = zeros(1, N);    % Initialize the DFT result

% Compute the N-point DFT
for k = 0:N-1
    sum_val = 0;
    for n = 0:N-1
        sum_val = sum_val + x(n+1) * exp(-1j * 2 * pi * k * n / N);
    end
    X(k+1) = sum_val;
end

% Compute magnitude and phase spectra
magnitude_X = abs(X);
phase_X = angle(X);

% Plot Magnitude Spectrum
figure;
subplot(2, 1, 1);
stem(0:N-1, magnitude_X, 'filled');
title('Magnitude Spectrum');
xlabel('Frequency Index');
ylabel('|X[k]|');
grid on;

% Plot Phase Spectrum
subplot(2, 1, 2);
stem(0:N-1, unwrap(phase_X), 'filled');
title('Phase Spectrum');
xlabel('Frequency Index');
ylabel('Phase X[k]');
grid on;
