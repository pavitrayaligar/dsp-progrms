# BEC502 Digital Signal Processing Lab Programs

| Exp | Title | Sample Inputs to Enter in Command Window |
| :--- | :--- | :--- |
| **01a** | Unit Impulse Sequence | `N = 5`, `T = 7` |
| **01b** | Unit Step Sequence | `N = 4`, `T = 5` |
| **01c** | Exponential Sequence | Growing: `N = 5, a = 5, T = 5` \| Decaying: `N = 5, a = -2, T = 5` |
| **01d** | Sinusoidal Sequence | `N = 1`, `f = 2`, `A = 3`, `T = 2` |
| **01e** | Random Sequence | `a = 2` |
| **02** | Signal Operations | `k = 2` (for Shifting; others have hardcoded arrays) |
| **03** | Linear Convolution (No built-in) | Hardcoded `x = [1 2 3 4 5]`, `h = [1 2 3]` |
| **04** | Causal System $y(n)=0.9y(n-1)+x(n)$ | No input prompt (runs directly) |
| **05** | N-Point DFT (No built-in) | `x[n] = [1 2 3 4]` |
| **06a** | Linear Convolution via DFT/IDFT | `x = [1 2 3 4]`, `h = [2 3 4 5]` |
| **06b** | Circular Convolution via DFT/IDFT | `x = [1 2 3 4 5]`, `h = [1 2 3 4]` |
| **07a** | DFT Linearity Property | `a = 2`, `b = 3`, `x1 = [1 2 3 4]`, `x2 = [4 5 6 7]` |
| **07b** | DFT Circular Time Shift | `m = 2`, `N = 4`, `x = [1 1 1 1]` |
| **07c** | DFT Circular Frequency Shift | `l = 2`, `N = 4`, `x = [1 1 1 1]` |
| **08** | DIT Radix-2 FFT | `x(n) = [1 2 3 4]` |
| **09** | Low-Pass FIR Filter (Windows) | `fc = 250`, `fs = 1000`, `N = 10` |
| **10** | High-Pass FIR Filter (Windows) | `fc = 250`, `fs = 1000`, `N = 10` |
| **11** | IIR Butterworth Low-Pass Filter | `rp = 0.5`, `rs = 50`, `wp = 1200`, `ws = 2400`, `fs = 10000` |
| **12** | IIR Butterworth High-Pass Filter | `rp = 0.5`, `rs = 50`, `wp = 1200`, `ws = 2400`, `fs = 10000` |
