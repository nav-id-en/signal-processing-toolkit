clc;
clear;


img = imread('pic1.png');
if size(img, 3) == 3
    img = rgb2gray(img);
end
img = double(img);

K0 = [5 5 5;
     -3 0 -3;
     -3 -3 -3];

kernels = cell(1, 8);
for k = 0:7
    kernels{k+1} = rot90(K0, -k);
end
k = 10;
responses = zeros([size(img), 8]);
for i = 1:8
    responses(:, :, i) = conv2(img, kernels{i}, 'same');
end

%% First figure: directions 1 to 4
figure('Name', 'Kirsch Filter Responses - Directions 1 to 4');
for i = 1:4
    subplot(2, 2, i);
    img_norm = responses(:, :, i);
    img_norm = img_norm / max(img_norm(:));  % Normalize
    imshow(10 * img_norm);                  % Brighten
    
    colormap gray;
    title(['Direction ' num2str(i)]);
end

%% Second figure: directions 5 to 8
figure('Name', 'Kirsch Filter Responses - Directions 5 to 8');
for i = 5:8
    subplot(2, 2, i-4);
      img_norm = responses(:, :, i);
    img_norm = img_norm / max(img_norm(:));  
    imshow(10 * img_norm);                  
    colormap gray;
    title(['Direction ' num2str(i)]);
end

%% Third figure: final edge map (max response)
G = max(responses, [], 3);

G = k * G / max(G(:));

figure('Name', 'Final Edge Detection Result');
imshow(G);
title('Final Edge Map using Kirsch Filter');
