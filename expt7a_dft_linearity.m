clc;
close all;
clear all;

disp('Verification of DFT linearity property: DFT{ax1(n)+bx2(n)} = aX1(k)+bX2(k)');
a = input('Enter the value of a = ');
b = input('Enter the value of b = ');
xn1 = input('Enter the input sequence x1(n) = ');
xn2 = input('Enter the input sequence x2(n) = ');

LHS = fft(a * xn1 + b * xn2);
disp('LHS = DFT{ax1(n)+bx2(n)}');
disp(LHS);

RHS = a * fft(xn1) + b * fft(xn2);
disp('RHS = aX1(k)+bX2(k)');
disp(RHS);

if (round(LHS, 4) == round(RHS, 4))
    disp('LHS=RHS. Hence DFT linearity property is proved');
else
    disp('LHS!=RHS. Hence DFT linearity property is not proved');
end
