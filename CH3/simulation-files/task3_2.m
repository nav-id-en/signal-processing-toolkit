clc;
clear;

img = imread(['pic1.png']);
img_double = double(img);

F = fft2(img_double);
F_shifted = fftshift(F);

mag = abs(F_shifted);
phase = angle(F_shifted);

% 1. Only Magnitude (phase = 0)
F_only_mag = mag .* exp(1i * 0);
img_only_mag = real(ifft2(ifftshift(F_only_mag)));

% 2. Only DC Component
dc_val = mean(img_double(:));
img_dc_only = dc_val * ones(size(img_double));

% 3. Only Phase (magnitude = dc)
F_only_phase =dc_val* exp(1i * phase);
img_only_phase = 1500*real(ifft2(ifftshift(F_only_phase)));


%%
R = 100;
[M, N] = size(img_double);
[U, V] = meshgrid(1:N, 1:M);
center_u = ceil(N/2);
center_v = ceil(M/2);
distance = sqrt((U - center_u).^2 + (V - center_v).^2);
mask = double(distance <= R);
low_mag = mag .* mask;

F_combined = low_mag .* exp(1i * phase);
img_reconstructed = real(ifft2(ifftshift(F_combined)));


%%

% 4. Full Reconstruction (magnitude + phase)
F_full = mag .* exp(1i * phase);
img_full_reconstructed = real(ifft2(ifftshift(F_full)));


figure;
subplot(2,3,1); imshow(uint8(img)); title('Original Image');
subplot(2,3,2); imshow(uint8(img_only_mag)); title('Only Magnitude');
subplot(2,3,3); imshow(uint8(img_only_phase)); title('Only Phase');
subplot(2,3,4); imshow(uint8(img_dc_only)); title('Only DC Component');
subplot(2,3,5); imshow(uint8(img_full_reconstructed)); title('Full Reconstruction');

figure;
imshow(uint8(img_only_phase)); title('Only Phase');

figure;
subplot(1,2,1); imshow(uint8(img)); title('Original Image');
subplot(1,2,2); imshow(uint8(img_reconstructed)); title(['Phase + Low-Freq Magnitude (R = ' num2str(R) ')']);
