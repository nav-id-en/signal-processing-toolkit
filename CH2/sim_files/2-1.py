import sympy as sp
# Define symbols
t, s = sp.symbols('t s')
u_t = sp.Heaviside(t)

x1_t = sp.DiracDelta(t - 4)  # δ(t - 4)
x2_t = t**2 * sp.exp(-5*t) * u_t  # t^2 * e^(-5t) * u(t)
x3_t = sp.cos(2*t) * u_t  # cos(2t) * u(t)
x4_t = t**2 * sp.sinh(2*t) * u_t  # t^2 * sinh(2t) * u(t)


X1_s = sp.simplify(sp.laplace_transform(x1_t, t, s)[0])
X2_s = sp.simplify(sp.laplace_transform(x2_t, t, s)[0])
X3_s = sp.simplify(sp.laplace_transform(x3_t, t, s)[0])
X4_s = sp.simplify(sp.laplace_transform(x4_t, t, s)[0])

print("Laplace Transform of x1(t):", X1_s)
print("Laplace Transform of x2(t):", X2_s)
print("Laplace Transform of x3(t):", X3_s)
print("Laplace Transform of x4(t):", X4_s)

F1_s = 1 / (s * (s + 2) * (s + 3))
F2_s = (2 * s**2) / ((s**2 + 1) * (s - 1)**2)

f1_t = sp.inverse_laplace_transform(F1_s, s, t)
f2_t = sp.inverse_laplace_transform(F2_s, s, t)

print("Inverse Laplace Transform of F1(s):", f1_t)
print("Inverse Laplace Transform of F2(s):", f2_t)







