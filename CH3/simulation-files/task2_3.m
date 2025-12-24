
img = imread('pic1.png');

if size(img, 3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end

img_double = double(img_gray);

Gx = [1 0; 0 -1];
Gy = [0 1; -1 0];

Ix = conv2(img_double, Gx, 'same');
Iy = conv2(img_double, Gy, 'same');


G = sqrt(Ix.^2 + Iy.^2);
k = 10;

Ix = k * Ix / max(Ix(:));
Iy = k * Iy / max(Iy(:));
G = k * G / max(G(:));

figure;
imshow(Ix);
title('Gradient in X direction (Ix)');

figure;
imshow(Iy);
title('Gradient in Y direction (Iy)');

figure;
imshow(G);
title('Edge Detection using Roberts Cross Filter');
