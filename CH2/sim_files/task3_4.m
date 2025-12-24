clc; clear; close all;

[file_path, Fs] = audioread('Neshan.wav');
left_channel = file_path(:, 1); 
right_channel = file_path(:, 2); 

mono_signal = mean(file_path, 2);
mono_signal = mono_signal / max(abs(mono_signal));

duration = (1/Fs)*size(mono_signal);       
t = 0:1/Fs:duration-1/Fs; 

white_noise = randn(size(mono_signal));
uniform_noise = rand(size(mono_signal));
pink_noise_gen = dsp.ColoredNoise('Color', 'pink', 'SamplesPerFrame', length(mono_signal));
brown_noise_gen = dsp.ColoredNoise('Color', 'brown', 'SamplesPerFrame', length(mono_signal));
pink_noise = step(pink_noise_gen);
brown_noise = step(brown_noise_gen);

brown_noise = brown_noise / max(abs(brown_noise));
pink_noise = pink_noise / max(abs(pink_noise));
white_noise = white_noise / max(abs(white_noise));
uniform_noise = uniform_noise / max(abs(uniform_noise));


fn = 50;
sinusoidal_noise = sin(2*pi*fn*t);
%adding noises
alpha = 5;
noise_added_signal = alpha * sinusoidal_noise' + mono_signal;
noise_added_signal = noise_added_signal / max(abs(noise_added_signal));


figure;
subplot(3,1,1);
N = length(mono_signal);
X1 = abs(fft(mono_signal));
max_freq = max(abs(X1));
f = (0:N-1)*(Fs/N); % Frequency axis
plot(f, X1);
ylim([0, 2*10^4]);
xlim([0, 4.5*10^4]);
xlabel('Frequency (Hz)'); ylabel('Magnitude');
title('FFT of original signal');

subplot(3,1,2);
X2 = abs(fft(noise_added_signal));
plot(f, X2);
xlabel('Frequency (Hz)'); ylabel('Magnitude');
title('FFT of noise-added signal');

subplot(3,1,3);
X3 = abs(fft(sinusoidal_noise));
X3(1) = 0;
plot(f, X3);
xlabel('Frequency (Hz)'); ylabel('Magnitude');
title('FFT of sinusoidal noise');


figure;
subplot(2,1,1);
plot(mono_signal, 'b');
title('Original Mono Signal');
xlabel('Sample Index');
ylabel('Amplitude');

subplot(2,1,2);
plot(noise_added_signal , 'r');
title('noise added signal');
xlabel('Sample Index');
ylabel('Amplitude');


disp('Playing signal...');
sound(noise_added_signal, Fs);
pause(length(noise_added_signal)/Fs);
disp('Playback finished.');
audiowrite('sinusoidalnoise_added_signal.wav', noise_added_signal, Fs);



