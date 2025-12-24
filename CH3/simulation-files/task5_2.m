


clc; clear;
img = imread("pic3.png");
img_gray = im2double(rgb2gray(img)); 

F = fft2(img_gray);
F_shifted = fftshift(F); 

[m, n] = size(F_shifted);
mask = triangle_mask(m, n, 300, 300);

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







function mask = triangle_mask(M, N, base_width, height)
    mask = zeros(M, N);
    center_x = floor(N / 2);
    center_y = floor(M / 2);
    
    for y = 0:height
        current_width = base_width * (1 - y / height);  % linearly decreasing width
        half_width = floor(current_width / 2);
        row = center_y - height + y;
        if row > 0 && row <= M
            left = max(center_x - half_width, 1);
            right = min(center_x + half_width, N);
            mask(row, left:right) = 1;
        end
    end
end
function mask = circle_mask(M, N, R)
    [X, Y] = meshgrid(1:N, 1:M);
    centerX = ceil(N/2);
    centerY = ceil(M/2);
    mask = sqrt((X - centerX).^2 + (Y - centerY).^2) <= R;
end
function mask = rectangle_mask(M, N, width, height)
    mask = zeros(M, N);
    x_start = floor(N/2 - width/2);
    x_end = floor(N/2 + width/2);
    y_start = floor(M/2 - height/2);
    y_end = floor(M/2 + height/2);
    mask(y_start:y_end, x_start:x_end) = 1;
end
