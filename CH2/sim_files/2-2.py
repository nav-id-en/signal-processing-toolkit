import sympy as sp
import numpy as np
import matplotlib.pyplot as plt

s = sp.symbols('s')

den1 = s**5 + 125*s**4 + 100*s**3 + 100*s**2 + 20*s + 10
den2 = s**6 + 5*s**5 + 125*s**4 + 100*s**3 + 100*s**2 + 20*s + 10
den3 = s * (s**2 + 7*s + 21)

poles1 = sp.solve(den1, s)
poles2 = sp.solve(den2, s)
poles3 = sp.solve(den3, s)

poles1 = [complex(p.evalf()) for p in poles1]
poles2 = [complex(p.evalf()) for p in poles2]
poles3 = [complex(p.evalf()) for p in poles3]

print(poles1)
print(poles2)
print(poles3)

plt.figure(figsize=(6,6))
plt.scatter([p.real for p in poles1], [p.imag for p in poles1], marker='x', color='red', label='H1(s) Poles')
plt.scatter([p.real for p in poles2], [p.imag for p in poles2], marker='x', color='blue', label='H2(s) Poles')
plt.scatter([p.real for p in poles3], [p.imag for p in poles3], marker='x', color='green', label='H3(s) Poles')

plt.axhline(0, color='black', linewidth=1, linestyle='--')
plt.axvline(0, color='black', linewidth=1, linestyle='--')

plt.xlabel('Real Part')
plt.ylabel('Imaginary Part')
plt.title('Pole-Zero Plot')
plt.legend()
plt.grid(True)

plt.show()
