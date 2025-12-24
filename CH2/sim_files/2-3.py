import sympy as sp
import numpy as np
import matplotlib.pyplot as plt

s, t = sp.symbols('s t')

G_s = (1 - s) / ((s + 1) * (2*s + 1))

x1_t = sp.Heaviside(t)  # u(t)
X1_s = sp.laplace_transform(x1_t, t, s)[0]

x2_t = sp.sin(8*t) * sp.Heaviside(t)  # sin(8t)u(t)
X2_s = sp.laplace_transform(x2_t, t, s)[0]

x3_t = sp.exp(-0.8*t) * sp.Heaviside(t)  # e^(-0.8t)u(t)
X3_s = sp.laplace_transform(x3_t, t, s)[0]

Y1_s = G_s * X1_s
Y2_s = G_s * X2_s
Y3_s = G_s * X3_s

y1_t = sp.inverse_laplace_transform(Y1_s, s, t)
y2_t = sp.inverse_laplace_transform(Y2_s, s, t)
y3_t = sp.inverse_laplace_transform(Y3_s, s, t)

print("y1(t) =", y1_t.simplify())
print("y2(t) =", y2_t.simplify())
print("y3(t) =", y3_t.simplify())

y1_func = sp.lambdify(t, y1_t, 'numpy')
y2_func = sp.lambdify(t, y2_t, 'numpy')
y3_func = sp.lambdify(t, y3_t, 'numpy')

t_vals = np.linspace(0, 10, 500)

y1_vals = y1_func(t_vals)
y2_vals = y2_func(t_vals)
y3_vals = y3_func(t_vals)

plt.figure(figsize=(10, 6))
plt.plot(t_vals, y1_vals, label=r'$y_1(t)$ for $x_1(t) = u(t)$', color='red')
plt.plot(t_vals, y2_vals, label=r'$y_2(t)$ for $x_2(t) = \sin(8t) u(t)$', color='blue')
plt.plot(t_vals, y3_vals, label=r'$y_3(t)$ for $x_3(t) = e^{-0.8t} u(t)$', color='green')

plt.xlabel('Time (t)')
plt.ylabel('Response y(t)')
plt.title('System Response to Different Inputs')
plt.axhline(0, color='black', linestyle='--', linewidth=0.8)
plt.axvline(0, color='black', linestyle='--', linewidth=0.8)
plt.legend()
plt.grid(True)
plt.show()
