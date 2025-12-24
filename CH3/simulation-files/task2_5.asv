clc; clear;

% Read the uploaded image and preprocess
img = imread('pic1.png');
if size(img, 3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end
img_double = double(img_gray);

% Parameters for Gaussian filter
kernel_size = 6;
sigma = 5;
[X, Y] = meshgrid(-floor(kernel_size/2):floor(kernel_size/2));
gauss_kernel = exp(-(X.^2 + Y.^2) / (2*sigma^2)) / (2*pi*sigma^2);
gauss_kernel = gauss_kernel / sum(gauss_kernel(:));  % Normalize

% Sobel kernels
sobel_Gx = [-1 0 1; -2 0 2; -1 0 1];
sobel_Gy = [-1 -2 -1; 0 0 0; 1 2 1];

% Kirsch base kernel
K0 = [5 5 5; -3 0 -3; -3 -3 -3];
kirsch_kernels = cell(1, 8);
for k = 0:7
    kirsch_kernels{k+1} = rot90(K0, -k);
end

% Roberts kernels
roberts_Gx = [1 0; 0 -1];
roberts_Gy = [0 1; -1 0];

% Initialize timing arrays
runs = 500;
t_gauss = zeros(1, runs);
t_sobel = zeros(1, runs);
t_kirsch = zeros(1, runs);
t_roberts = zeros(1, runs);

for i = 1:runs
    %% Gaussian
    tic
    img_smoothed = conv2(img_double, gauss_kernel, 'same');
    t_gauss(i) = toc;

    %% Sobel
    tic
    grad_x = conv2(img_smoothed, sobel_Gx, 'same');
    grad_y = conv2(img_smoothed, sobel_Gy, 'same');
    G = sqrt(grad_x.^2 + grad_y.^2);
    t_sobel(i) = toc;

    %% Kirsch
    tic
    responses = zeros([size(img_smoothed), 8]);
    for j = 1:8
        responses(:, :, j) = conv2(img_smoothed, kirsch_kernels{j}, 'same');
    end
    G = max(responses, [], 3);
    t_kirsch(i) = toc;

    %% Roberts
    tic
    Ix = conv2(img_smoothed, roberts_Gx, 'same');
    Iy = conv2(img_smoothed, roberts_Gy, 'same');
    G = sqrt(Ix.^2 + Iy.^2);
    t_roberts(i) = toc;
end

% Calculate average durations
avg_gauss = mean(t_gauss);
avg_sobel = mean(t_sobel);
avg_kirsch = mean(t_kirsch);
avg_roberts = mean(t_roberts);

fprintf('\nAverage Time (over %d runs):\n', runs);
fprintf('Gaussian: %.6f s\n', avg_gauss);
fprintf('Sobel:    %.6f s\n', avg_sobel);
fprintf('Kirsch:   %.6f s\n', avg_kirsch);
fprintf('Roberts:  %.6f s\n', avg_roberts);

% Plotting durations
figure;
plot(t_gauss, 'b');
title('Gaussian Filter Time Duration over 500 runs');
xlabel('Run'); ylabel('Time (s)');

figure;
plot(t_sobel, 'r');
title('Sobel Filter Time Duration over 500 runs');
xlabel('Run'); ylabel('Time (s)');

figure;
plot(t_kirsch, 'g');
title('Kirsch Filter Time Duration over 500 runs');
xlabel('Run'); ylabel('Time (s)');

figure;
plot(t_roberts, 'm');
title('Roberts Filter Time Duration over 500 runs');
xlabel('Run'); ylabel('Time (s)');

