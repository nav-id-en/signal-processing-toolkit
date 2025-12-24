clc; clear; close all;

[file_path, Fs] = audioread('Neshan.wav');
left_channel = file_path(:, 1); 
right_channel = file_path(:, 2); 


mono_signal = mean(file_path, 2);


mono_signal = mono_signal / max(abs(mono_signal));


alpha = 0.8;
nd = round(0.1 * Fs); 


echo_signal = echo(mono_signal, alpha, nd);

echo_signal = echo_signal / max(abs(echo_signal));

non_echo_signal = inverse_echo(echo_signal, alpha, nd);
non_echo_signal = non_echo_signal / max(abs(non_echo_signal));

low_pass_signal = lowpass(mono_signal, 500, Fs, 'Steepness', 0.99);

duration = (1/Fs)*size(mono_signal);       
t = 0:1/Fs:duration-1/Fs; 
f0 = 100;         
f1 = 250;          

chirpSignal = chirp(t, f0, t(end), f1);  
wobble_signal = chirpSignal .* low_pass_signal' ;
wobble_signal = wobble_signal / max(abs(wobble_signal));

fm = 500000
sawtooth_signal = sawtooth(2*pi*fm*t/Fs);
helicopter_signal = mono_signal' .* sawtooth_signal;
disp(Fs)

figure;
N = length(low_pass_signal);
X = abs(fft(low_pass_signal));
f = (0:N-1)*(Fs/N); % Frequency axis

plot(f, low_pass_signal);
xlabel('Frequency (Hz)'); ylabel('Magnitude');
title('FFT of Original Signal');

figure;
subplot(2,1,1);
plot(mono_signal, 'b');
title('Original Mono Signal');
xlabel('Sample Index');
ylabel('Amplitude');

subplot(2,1,2);
plot(helicopter_signal, 'r');
title('helicopter_signal');
xlabel('Sample Index');
ylabel('Amplitude');


disp('Playing signal...');
sound(helicopter_signal, Fs);
pause(length(non_echo_signal)/Fs);
disp('Playback finished.');
audiowrite('helicopter_signal.wav', helicopter_signal, Fs);



function y = echo(x, alpha, nd)
    a = 1; 
    b = [1, zeros(1, nd-1), alpha, zeros(1, nd-1), alpha^2, zeros(1, nd-1), alpha^3]; 
    y = filter(b, a, x); 
end

% Inverse echo function
function x = inverse_echo(y, alpha, nd)
    b = 1;
    a = [1, zeros(1, nd-1), alpha, zeros(1, nd-1), alpha^2, zeros(1, nd-1), alpha^3];
    x = filter(b, a, y); 
end
