clc; clear; close all;

[file_path, Fs] = audioread('Neshan.wav');
left_channel = file_path(:, 1); 
right_channel = file_path(:, 2); 


mono_signal = mean(file_path, 2);


mono_signal = mono_signal / max(abs(mono_signal));


alpha = 0.8;
nd = round(0.2 * Fs); 


echo_signal = echo(mono_signal, alpha, nd);

echo_signal = echo_signal / max(abs(echo_signal));

non_echo_signal = inverse_echo(echo_signal, alpha, nd);
non_echo_signal = non_echo_signal / max(abs(non_echo_signal));

figure;
subplot(2,1,1);
plot(mono_signal, 'b');
title('Original Mono Signal');
xlabel('Sample Index');
ylabel('Amplitude');

subplot(2,1,2);
plot(echo_signal, 'r');
title('Echo-added signal');
xlabel('Sample Index');
ylabel('Amplitude');


disp('Playing echo signal...');
sound(echo_signal, Fs);
pause(length(non_echo_signal)/Fs);
disp('Playback finished.');

function y = echo(x, alpha, nd)
    a = 1; 
    b = [1, zeros(1, nd-1), alpha]; 
    y = filter(b, a, x); 
end

% Inverse echo function
function x = inverse_echo(y, alpha, nd)
    b = 1;
    a = [1, zeros(1, nd-1), alpha]; 
    x = filter(b, a, y); 
end
