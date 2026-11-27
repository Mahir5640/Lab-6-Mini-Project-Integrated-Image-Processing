%% Lab 6: Integrated Image Processing
close all; clear; clc;

lab6Folder = fileparts(mfilename('fullpath'));

%% 1) Load a photo and convert it to grayscale
[imageName, imageFolder] = uigetfile( ...
    {'*.jpg;*.jpeg;*.png', 'JPEG or PNG images'}, ...
    'Select your Lab 6 photo', lab6Folder);

if isequal(imageName, 0)
    disp('No image selected. Click Run again to choose a photo.');
    return;
end

original = imread(fullfile(imageFolder, imageName));

if size(original, 3) == 3
    I = im2double(rgb2gray(original));
else
    I = im2double(original);
end

outputDir = fullfile(lab6Folder, 'screenshots');
if ~isfolder(outputDir)
    mkdir(outputDir);
end

%% 2) Reduce isolated noise with a 3-by-3 median filter
I_filt = medfilt2(I, [3 3], 'symmetric');

%% 3) Enhance contrast
I_enh = imadjust(I_filt, [0.2 0.8], [0 1]);

%% 4) Compare Canny edges before and after preprocessing
thresholds = [0.1 0.25];
edges_original = edge(I, 'Canny', thresholds);
edges_enhanced = edge(I_enh, 'Canny', thresholds);

%% 5) Apply a circular low-pass mask in the frequency domain
Fshift = fftshift(fft2(I_enh));
[M, N] = size(I_enh);

[u, v] = meshgrid(-floor(N/2):ceil(N/2)-1, ...
    -floor(M/2):ceil(M/2)-1);

cutoff = 60;
H = double(hypot(u, v) < cutoff);
F_low = Fshift .* H;
I_lp = real(ifft2(ifftshift(F_low)));

%% 6) Display and save the results
fig = figure('Position', [100 100 1200 440]);
subplot(1,3,1); imshow(I, [0 1]); title('Original grayscale');
subplot(1,3,2); imshow(I_filt, [0 1]); title('Median filtered');
subplot(1,3,3); imshow(I_enh, [0 1]); title('Contrast enhanced');
exportgraphics(fig, fullfile(outputDir, '01-preprocessing.png'));

fig = figure('Position', [100 100 950 450]);
subplot(1,2,1); imshow(edges_original); title('Canny on original');
subplot(1,2,2); imshow(edges_enhanced); title('Canny after preprocessing');
exportgraphics(fig, fullfile(outputDir, '02-edge-comparison.png'));

fig = figure('Position', [100 100 1200 440]);
subplot(1,3,1); imshow(log(1 + abs(Fshift)), []); title('Centered FFT spectrum');
subplot(1,3,2); imshow(H, [0 1]); title('Ideal low-pass mask, radius 60');
subplot(1,3,3); imshow(I_lp, [0 1]); title('Low-pass result');
exportgraphics(fig, fullfile(outputDir, '03-frequency-filtering.png'));

%% 7) The report is in README.md
fprintf('Photo used: %s\n', imageName);
fprintf('Figures saved to %s\n', outputDir);