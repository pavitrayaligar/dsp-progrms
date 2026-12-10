clc;
clear all;
close all;

x = input('enter the input sequence x(n) = ');
p = nextpow2(length(x));
x = [x, zeros(1, (2^p) - length(x))];
N = length(x);
S = log2(N);
x = bitrevorder(x);

for stage = 1:S
    p = 1;
    q = 1 + 2^(stage - 1);
    n = 0;
    while (n <= (2^(stage - 1) - 1) && q <= N)
        w = exp((-1i) * 2 * pi * n / (2^stage));
        y = x(p) + w * x(q);
        z = x(p) - w * x(q);
        x(p) = y;
        x(q) = z;
        p = p + 1;
        q = q + 1;
        n = n + 1;
        if (rem(q, 2^stage) == 1)
            p = p + 2^(stage - 1);
            q = q + 2^(stage - 1);
            n = 0;
        end
    end
end

a = x;
disp(a);
