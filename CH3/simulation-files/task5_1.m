clc; clear;
img = imread("pic3.png");
img_gray = im2double(rgb2gray(img)); 

F = fft2(img_gray);
F_shifted = fftshift(F); 

[m, n] = size(F_shifted);
mask = zeros(m, n);
r = 100; 
center_x = floor(m/2);
center_y = floor(n/2);
mask(center_x-r:center_x+r, center_y-r:center_y+r) = 1;
F_filtered = F_shifted .* mask;
F_inv = ifftshift(F_filtered); 
img_compressed = real(ifft2(F_inv)); 

mse = mean((img_gray(:) - img_compressed(:)).^2);
disp(['MSE = ', num2str(mse)]);

total_coeffs = numel(F);
nonzero_after_mask = nnz(F_filtered); % nnz = number of non-zero elements
compression_ratio = total_coeffs / nonzero_after_mask;
fprintf('Compression Ratio = %.2f\n', compression_ratio);

disp(['efficiency = ', num2str(20 *log10((compression_ratio / mse) +1 ))]);


figure;
subplot(1,3,1); imshow(img_gray); title('Original Image');
subplot(1,3,2); imshow(log(abs(F_shifted)+1), []); title('Fourier Spectrum');
subplot(1,3,3); imshow(img_compressed, []); title('Compressed Image');

figure;
subplot(1,3,1); imshow(mask); title('mask region');
subplot(1,3,2); imshow(log(abs(F_shifted)+1), []); title('Fourier Spectrum');
subplot(1,3,3); imshow(log(abs(F_filtered)+1), []); title('Fourier Spectrum(after filterarization)');







