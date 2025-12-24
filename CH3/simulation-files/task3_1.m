clc; clear; close all;

img1 = im2double((imread('pic1.png')));
img2 = im2double((imread('pic2.png')));

min_size = min(size(img1), size(img2));
img1 = imresize(img1, min_size);
img2 = imresize(img2, min_size);

F1 = fft2(img1);
F2 = fft2(img2);

mag1 = abs(F1);       
phase1 = angle(F1);   
mag2 = abs(F2);      
phase2 = angle(F2);  

F_recon = mag2 .* exp(1i * phase1);
img_reconstructed = real(ifft2(F_recon));

figure;
subplot(2,2,1); imshow(img1); title('Image 1 (Phase Source)');
subplot(2,2,2); imshow(img2); title('Image 2 (Magnitude Source)');
subplot(2,2,3); imshow(log(1 + abs(F_recon)), []); title('Magnitude + Phase Mix (Freq Domain)');
subplot(2,2,4); imshow(img_reconstructed, []); title('Reconstructed Image');

imwrite(img_reconstructed, 'reconstructed.png');
