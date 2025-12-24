import numpy as np
from scipy import signal
import matplotlib.pyplot as plt



# Define system
num = [1, 0]  # Numerator coefficients
den = [1, -2, 2]  # Denominator coefficients

system = signal.dlti(num, den)
t, h = signal.dimpulse(system)

# Convert to numpy array for easier manipulation
t = np.squeeze(t)
h = np.squeeze(h)



plt.figure(figsize=(10, 6))
plt.subplot(2, 1, 1)
plt.stem(t, h)
plt.xlim(-2,100)

plt.title('impulse Response (Inverse Z-Transform)')
plt.xlabel('n')
plt.ylabel('h[n]')
plt.grid()

zeros, poles, gain = signal.tf2zpk(num, den)

# Plot the poles and zeros on the z-plane
plt.subplot(2, 1, 2)
plt.scatter(np.real(zeros), np.imag(zeros), color='blue', label='Zeros')
plt.scatter(np.real(poles), np.imag(poles), color='red', label='Poles')
plt.title('Poles and Zeros in the z-plane')
plt.xlabel('Real')
plt.ylabel('Imaginary')
plt.axhline(0, color='black',linewidth=1)
plt.axvline(0, color='black',linewidth=1)
plt.grid(True)
plt.legend()

plt.tight_layout()
plt.show()