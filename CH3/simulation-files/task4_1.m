img = imread('pic1.png');
img_gray = im2double(img); 

% 1. Salt and Pepper Noise
sp_noise = imnoise(img_gray, 'salt & pepper', 0.05);  % 5% noise density

% 2. Gaussian Noise
gaussian_noise = imnoise(img_gray, 'gaussian', 0, 0.02);  % mean = 0, var = 0.01

% 3. Poisson Noise
lambda = img_gray; 
noisyImage = poissrnd(lambda); 

% 4. Speckle Noise (multiplicative)
speckle_noise = imnoise(img_gray, 'speckle', 0.04);  % var = 0.04

figure;

subplot(2,3,1); imshow(img_gray); title('Original Image');
subplot(2,3,2); imshow(sp_noise); title('Salt & Pepper Noise');
subplot(2,3,3); imshow(gaussian_noise); title('Gaussian Noise');
subplot(2,3,4); imshow(noisyImage); title('Poisson Noise');
subplot(2,3,5); imshow(speckle_noise); title('Speckle Noise');
