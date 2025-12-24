import numpy as np
import matplotlib.pyplot as plt
import sounddevice as sd
from scipy.io import wavfile
from scipy.signal import hilbert


file_path = "Neshan.wav"
Fs, data = wavfile.read(file_path)
left_channel = data[:, 0]  # Left channel
right_channel = data[:, 1]  # Right channel


mono_signal = np.mean(data, axis=1)


mono_signal = mono_signal / np.max(np.abs(mono_signal))

analytic_signal = hilbert(mono_signal)
hilbert_transformed_signal = np.imag(analytic_signal)

print("Playing normalized audio...")

sd.play(hilbert_transformed_signal, samplerate=Fs)
sd.wait()
print("Playback finished.")


plt.figure(figsize=(10, 5))
plt.subplot(2, 1, 1)
plt.plot(left_channel, color='blue')
plt.title("Left Channel")
plt.xlabel("Sample Index")
plt.ylabel("Amplitude")

plt.subplot(2, 1, 2)
plt.plot(right_channel, color='red')
plt.title("Right Channel")
plt.xlabel("Sample Index")
plt.ylabel("Amplitude")

plt.tight_layout()
plt.show()


