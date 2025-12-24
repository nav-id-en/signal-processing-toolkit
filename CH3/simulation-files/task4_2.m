% --- Read and prepare grayscale image
img = imread('pic1.png');
img_gray = im2double(img);

% --- Add different types of noise
sp_noise = imnoise(img_gray, 'salt & pepper', 0.5);
gauss_noise = imnoise(img_gray, 'gaussian', 0, 0.1);

lambda = img_gray; 
poisson_noise = poissrnd(lambda);

speckle_noise = imnoise(img_gray, 'speckle', 0.4);


kernel_size = 5;
sigma = 6;



% Salt & Pepper
sp_gauss = gaussian_filter(sp_noise, kernel_size, sigma);
sp_median = custom_median_filter(sp_noise, kernel_size);

% Gaussian
gs_gauss = gaussian_filter(gauss_noise, kernel_size, sigma);
gs_median = custom_median_filter(gauss_noise, kernel_size);

% Poisson
ps_gauss = gaussian_filter(poisson_noise, kernel_size, sigma);
ps_median = custom_median_filter(poisson_noise, kernel_size);

% Speckle
spk_gauss = gaussian_filter(speckle_noise, kernel_size, sigma);
spk_median = custom_median_filter(speckle_noise, kernel_size);

figure;
subplot(1,3,1); imshow(sp_noise); title('Salt & Pepper');
subplot(1,3,2); imshow(sp_gauss); title('Gaussian Filter');
subplot(1,3,3); imshow(sp_median); title('Median Filter');

figure;
subplot(1,3,1); imshow(gauss_noise); title('Gaussian Noise');
subplot(1,3,2); imshow(gs_gauss); title('Gaussian Filter');
subplot(1,3,3); imshow(gs_median); title('Median Filter');

figure;
subplot(1,3,1); imshow(poisson_noise); title('Poisson Noise');
subplot(1,3,2); imshow(ps_gauss); title('Gaussian Filter');
subplot(1,3,3); imshow(ps_median); title('Median Filter');

figure;
subplot(1,3,1); imshow(speckle_noise); title('Speckle Noise');
subplot(1,3,2); imshow(spk_gauss); title('Gaussian Filter');
subplot(1,3,3); imshow(spk_median); title('Median Filter');


function h = custom_gaussian_kernel(sz, sigma)
    center = floor(sz/2);
    [x, y] = meshgrid(-center:center, -center:center);
    h = exp(-(x.^2 + y.^2) / (2*sigma^2));
    h = h / sum(h(:));
end
function output = custom_conv2(image, kernel)
    [m, n] = size(image);
    [k1, k2] = size(kernel);
    pad1 = floor(k1/2);
    pad2 = floor(k2/2);
    padded_img = padarray(image, [pad1, pad2], 'symmetric');
    output = zeros(m, n);
    for i = 1:m
        for j = 1:n
            region = padded_img(i:i+k1-1, j:j+k2-1);
            output(i,j) = sum(sum(region .* kernel));
        end
    end
end
function output = gaussian_filter(image, size, sigma)
    kernel = custom_gaussian_kernel(size, sigma);
    output = custom_conv2(image, kernel);

end

function output = custom_median_filter(image, k)
    [m, n] = size(image);
    pad = floor(k/2);
    padded_img = padarray(image, [pad, pad], 'symmetric');
    output = zeros(m, n);
    for i = 1:m
        for j = 1:n
            region = padded_img(i:i+k-1, j:j+k-1);
            output(i,j) = median(region(:));
        end
    end
end



