clc; clear;
img = imread('pic1.png');

if size(img,3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end

img_double = double(img_gray);
img_uint8 = uint8(img_double);

%% Gaussian Filter
kernel_size = 6;
sigma = 5;
[X, Y] = meshgrid(-floor(kernel_size/2):floor(kernel_size/2));
G = exp(-(X.^2 + Y.^2) / (2*sigma^2)) / (2*pi*sigma^2);
G = G / sum(G(:));
img_smoothed = conv2(img_double, G, 'same');
img_gaussian = uint8(img_smoothed);

%% Sobel Filter
Gx = [-1 0 1; -2 0 2; -1 0 1];
Gy = [-1 -2 -1; 0 0 0; 1 2 1];
grad_x = conv2(img_smoothed, Gx, 'same');
grad_y = conv2(img_smoothed, Gy, 'same');
G_sobel = sqrt(grad_x.^2 + grad_y.^2);
G_sobel = uint8(255 * G_sobel / max(G_sobel(:)));

%% Kirsch Filter
K0 = [5 5 5; -3 0 -3; -3 -3 -3];
kernels = cell(1,8);
for k = 0:7
    kernels{k+1} = rot90(K0, -k);
end
responses = zeros([size(img_smoothed), 8]);
for i = 1:8
    responses(:,:,i) = conv2(img_smoothed, kernels{i}, 'same');
end
G_kirsch = max(responses, [], 3);
G_kirsch = uint8(255 * G_kirsch / max(G_kirsch(:)));

%% Roberts Filter
Gx = [1 0; 0 -1];
Gy = [0 1; -1 0];
Ix = conv2(img_smoothed, Gx, 'same');
Iy = conv2(img_smoothed, Gy, 'same');
G_roberts = sqrt(Ix.^2 + Iy.^2);
G_roberts = uint8(255 * G_roberts / max(G_roberts(:)));

%% SSIM Calculation
ssim_gaussian = ssim(img_gaussian, img_uint8);
ssim_sobel    = ssim(G_sobel, img_uint8);
ssim_kirsch   = ssim(G_kirsch, img_uint8);
ssim_roberts  = ssim(G_roberts, img_uint8);

%% Print SSIM Results
fprintf('SSIM Scores (compared to original image):\n');
fprintf('Gaussian: %.4f\n', ssim_gaussian);
fprintf('Sobel:    %.4f\n', ssim_sobel);
fprintf('Kirsch:   %.4f\n', ssim_kirsch);
fprintf('Roberts:  %.4f\n', ssim_roberts);

%% Plotting SSIM Scores
figure;
bar([ssim_gaussian, ssim_sobel, ssim_kirsch, ssim_roberts]);
set(gca, 'XTickLabel', {'Gaussian', 'Sobel', 'Kirsch', 'Roberts'});
ylabel('SSIM Value');
title('SSIM of Edge Detection Filters Compared to Original Image');
grid on;

% Canny edge detection as benchmark
canny_edges = edge(img_gray, 'Canny');

imshow(canny_edges);
% Convert to double for SSIM
canny_edges_double = double(canny_edges);

% SSIM comparisons
ssim_sobel = ssim(double(G_sobel), canny_edges_double);
ssim_kirsch = ssim(double(G_kirsch), canny_edges_double);
ssim_roberts = ssim(double(G_roberts), canny_edges_double);

% Display SSIM values
fprintf('SSIM (Sobel vs Canny): %.4f\n', ssim_sobel);
fprintf('SSIM (Kirsch vs Canny): %.4f\n', ssim_kirsch);
fprintf('SSIM (Roberts vs Canny): %.4f\n', ssim_roberts);

% Plot bar chart
figure;
bar([ssim_sobel, ssim_kirsch, ssim_roberts]);
set(gca, 'XTickLabel', {'Sobel', 'Kirsch', 'Roberts'});
ylabel('SSIM vs Canny');
title('Structural Similarity to Canny Edge Detection');

