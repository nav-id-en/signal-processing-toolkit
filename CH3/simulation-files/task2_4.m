
img = imread('pic1.png');

if size(img, 3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end

img_double = double(img_gray);

kernel_size = 6;  
sigma = 5;

[X, Y] = meshgrid(-floor(kernel_size/2):floor(kernel_size/2));
G = exp(-(X.^2 + Y.^2) / (2*sigma^2)) / (2*pi*sigma^2);
G = G / sum(G(:));  

img_smoothed = conv2(img_double, G, 'same');

%% sobel


Gx = [-1 0 1; -2 0 2; -1 0 1];
Gy = [-1 -2 -1; 0 0 0; 1 2 1];

grad_x = conv2(img_smoothed, Gx, 'same');
grad_y = conv2(img_smoothed, Gy, 'same');
G = sqrt(grad_x.^2 + grad_y.^2);
k=10;
G = k*G / max(G(:));
grad_x = k*grad_x / max(grad_x(:));
grad_y = k*grad_y / max(grad_y(:));

figure;
imshow(G);
title('Sobel output');


%% kirsch


K0 = [5 5 5;
     -3 0 -3;
     -3 -3 -3];

kernels = cell(1, 8);
for k = 0:7
    kernels{k+1} = rot90(K0, -k);
end
k = 10;
responses = zeros([size(img_smoothed), 8]);
for i = 1:8
    responses(:, :, i) = conv2(img_smoothed, kernels{i}, 'same');
end
G = max(responses, [], 3);

G = k * G / max(G(:));

figure('Name', 'Final Edge Detection Result');
imshow(G);
title('Final Edge Map using Kirsch Filter');

%%  Cross Roberts

Gx = [1 0; 0 -1];
Gy = [0 1; -1 0];

Ix = conv2(img_smoothed, Gx, 'same');
Iy = conv2(img_smoothed, Gy, 'same');

G = sqrt(Ix.^2 + Iy.^2);
k = 10;

Ix = k * Ix / max(Ix(:));
Iy = k * Iy / max(Iy(:));
G = k * G / max(G(:));


figure;
imshow(G);
title('Edge Detection using Roberts Cross Filter');



