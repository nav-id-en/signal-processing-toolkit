import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import sawtooth
from scipy.signal import square

# Time and theta samples
tc = np.linspace(-10, 10, 1000)
n = np.arange(-10, 10, 1)
theta = np.linspace(0, 2 * np.pi, 100)

# Compute signals
y_sinc = np.sinc(tc)
y_sawtooth = 2 * sawtooth(np.pi * tc/(2))
y_square = square(np.pi * tc/4)
h = np.power(0.5, n) * np.heaviside(n, 1) + np.power((2/3), n) * np.heaviside(n + 1, 1)
y_poly = np.power(tc, 3) - 4 * np.power(tc, 2) + 4 * tc + 1


# Circle coordinates
x_circle = 4 * np.cos(theta)
y_circle = 4 * np.sin(theta)

x_ellipse1 = 2 + 2 * np.cos(theta)
y_ellipse1 = 1 * np.sin(theta)

x_ellipse2 = np.cos(theta)
y_ellipse2 = 2 + 2 * np.sin(theta)

x_ellipse3 = -2 + 2 * np.cos(theta)
y_ellipse3 = 1 * np.sin(theta)

x_ellipse4 = np.cos(theta)
y_ellipse4 = -2 + 2 * np.sin(theta)

plt.figure(figsize=(10, 8))


plt.subplot(2, 2, 1)
plt.plot(tc, y_sinc, label='sinc(t)', color='g', linestyle = 'dashed')
plt.plot(tc, y_sawtooth, color='b')
plt.plot(tc, y_square, color='r', linestyle = ':')
plt.grid(True, linestyle='--', alpha=0.6)
plt.xlabel('t')
plt.legend()


plt.subplot(2, 2, 2)
plt.stem(n, h, linefmt='b-', markerfmt='bo', basefmt='black', label='Step Function')
plt.grid(True, linestyle='--', alpha=0.6)
plt.xlabel('n')
plt.ylabel('h[n]')
plt.title('h[n] = (1/2)^n u[n] + (2/3)^n u[n+1] ')
plt.legend()


plt.subplot(2, 2, 3)
plt.plot(tc, y_poly, label='Polynomial', color='b')
plt.axhline(0, color='black', linewidth=0.5)
plt.axvline(0, color='black', linewidth=0.5)
plt.xlim([-1, 3])
plt.ylim([-8, 4])
plt.grid(True, linestyle='--', alpha=0.6)
plt.xlabel('t')
plt.ylabel('y(t)')
plt.legend()


plt.subplot(2, 2, 4)
plt.plot(x_circle, y_circle, label='Circle', color='b')
plt.plot(x_ellipse1, y_ellipse1, label='Circle', color='r')
plt.plot(x_ellipse2, y_ellipse2, label='Circle', color='g')
plt.plot(x_ellipse3, y_ellipse3, label='Circle', color='r')
plt.plot(x_ellipse4, y_ellipse4, label='Circle', color='g')
plt.xlim(-5, 5)  # Set x limits
plt.ylim(-5, 5)  # Set y limits
plt.gca().set_aspect('equal')
plt.grid(True, linestyle='--', alpha=0.6)
plt.legend()

plt.tight_layout()
plt.show()