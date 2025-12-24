clc;
clear;

img = imread('pic1.png'); 
img = double(img);              

Gx = [-1 0 1; -2 0 2; -1 0 1];
Gy = [-1 -2 -1; 0 0 0; 1 2 1];

grad_x = conv2(img, Gx, 'same');
grad_y = conv2(img, Gy, 'same');
G = sqrt(grad_x.^2 + grad_y.^2);
k=10;
G = k*G / max(G(:));
grad_x = k*grad_x / max(grad_x(:));
grad_y = k*grad_y / max(grad_y(:));

figure;
imshow(G);
title('Sobel output');

figure;
imshow(grad_x);
title('grad_x output');

figure;
imshow(grad_y);
title('grad_y output');
