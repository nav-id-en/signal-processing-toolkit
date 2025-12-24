% --- Read and prepare grayscale image
img = imread('pic1.png');
img_gray = im2double(img);

sp_noise = imnoise(img_gray, 'salt & pepper', 0.5);
gauss_noise = imnoise(img_gray, 'gaussian', 0, 0.1);
lambda = img_gray;
poisson_noise = poissrnd(lambda);
speckle_noise = imnoise(img_gray, 'speckle', 0.4);

kernel_size = 5;
sigma = 6;
sigma_s = 4;  % Spatial sigma for bilateral
sigma_r = 4;  % Range sigma for bilateral


sp_gauss = gaussian_filter(sp_noise, kernel_size, sigma);
sp_median = custom_median_filter(sp_noise, kernel_size);
sp_bilat = custom_bilateral_filter(sp_noise, kernel_size, sigma_s, sigma_r);
sp_box = custom_box_filter(sp_noise, kernel_size);

gs_gauss = gaussian_filter(gauss_noise, kernel_size, sigma);
gs_median = custom_median_filter(gauss_noise, kernel_size);
gs_bilat = custom_bilateral_filter(gauss_noise, kernel_size, sigma_s, sigma_r);
gs_box = custom_box_filter(gauss_noise, kernel_size);

ps_gauss = gaussian_filter(poisson_noise, kernel_size, sigma);
ps_median = custom_median_filter(poisson_noise, kernel_size);
ps_bilat = custom_bilateral_filter(poisson_noise, kernel_size, sigma_s, sigma_r);
ps_box = custom_box_filter(poisson_noise, kernel_size);

spk_gauss = gaussian_filter(speckle_noise, kernel_size, sigma);
spk_median = custom_median_filter(speckle_noise, kernel_size);
spk_bilat = custom_bilateral_filter(speckle_noise, kernel_size, sigma_s, sigma_r);
spk_box = custom_box_filter(speckle_noise, kernel_size);

show_results(sp_noise, sp_gauss, sp_median, sp_bilat, sp_box, 'Salt & Pepper');
show_results(gauss_noise, gs_gauss, gs_median, gs_bilat, gs_box, 'Gaussian');
show_results(poisson_noise, ps_gauss, ps_median, ps_bilat, ps_box, 'Poisson');
show_results(speckle_noise, spk_gauss, spk_median, spk_bilat, spk_box, 'Speckle');

% ----------------- Function Definitions ------------------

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

function output = custom_box_filter(image, k)
    [m, n] = size(image);
    pad = floor(k/2);
    padded_img = padarray(image, [pad, pad], 'symmetric');
    output = zeros(m, n);
    for i = 1:m
        for j = 1:n
            region = padded_img(i:i+k-1, j:j+k-1);
            output(i,j) = mean(region(:));
        end
    end
end

function output = custom_bilateral_filter(image, k, sigma_s, sigma_r)
    [m, n] = size(image);
    pad = floor(k/2);
    padded_img = padarray(image, [pad, pad], 'symmetric');
    output = zeros(m, n);
    [X, Y] = meshgrid(-pad:pad, -pad:pad);
    spatial_weights = exp(-(X.^2 + Y.^2) / (2*sigma_s^2));
    for i = 1:m
        for j = 1:n
            region = padded_img(i:i+k-1, j:j+k-1);
            intensity_diff = region - image(i,j);
            range_weights = exp(-(intensity_diff.^2) / (2*sigma_r^2));
            total_weights = spatial_weights .* range_weights;
            total_weights = total_weights / sum(total_weights(:));
            output(i,j) = sum(sum(region .* total_weights));
        end
    end
end

function show_results(noisy, g, m, b, box, name)
    figure;
    subplot(2,3,1); imshow(noisy); title([name ' Noise']);
    subplot(2,3,2); imshow(g); title('Gaussian Filter');
    subplot(2,3,3); imshow(m); title('Median Filter');
    subplot(2,3,4); imshow(b); title('Bilateral Filter');
    subplot(2,3,5); imshow(box); title('Box Filter');
end
