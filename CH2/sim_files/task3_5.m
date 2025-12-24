[arabic, fs] = audioread('Arabic_Ievan_Polkka.wav');
arabic = mean(arabic, 2);

[japanese, ~] = audioread('Japanese_Ievan_Polkka.wav');
japanese = mean(japanese, 2);

len = min(length(arabic), length(japanese));

fade_out_mask = linspace(1, 0, len)';
arabic_stereo = [arabic .* fade_out_mask, zeros(len, 1)];

fade_in_mask = linspace(0, 1, len);
japanese_stereo = [zeros(len, 1), japanese .* fade_in_mask'];
final_stereo = arabic_stereo + japanese_stereo;
final_stereo = final_stereo / max(abs(final_stereo), [], 'all');

figure;
subplot(2,1,1);
plot(fade_out_mask, 'b');
title('fade out mask');
xlabel('Sample Index');
ylabel('Amplitude');

subplot(2,1,2);
plot(arabic_stereo , 'r');
title('arabic left channel');
xlabel('Sample Index');
ylabel('Amplitude');

figure;
subplot(2,1,1);
plot(fade_in_mask, 'b');
title('fade in mask');
xlabel('Sample Index');
ylabel('Amplitude');

subplot(2,1,2);
plot(japanese_stereo , 'r');
title('japanese right channel');
xlabel('Sample Index');
ylabel('Amplitude');

disp('Playing signal...');
sound(final_stereo, fs);
pause(length(final_stereo)/fs);
disp('Playback finished.');


audiowrite('Stereo_Ievan_Polkka.wav', final_stereo, fs);
