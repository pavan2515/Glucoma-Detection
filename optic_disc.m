% Glaucoma Detection using Cup-to-Disc Ratio (CDR)

% This code calculates the CDR from fundus images and detects glaucoma based on a threshold value.

% Load the fundus image

fundusImage = imread("Replace with your image file name or path"); % Replace with your image file name or path

% Preprocessing

grayImage = rgb2gray(fundusImage);

filteredImage = medfilt2(grayImage, [3 3]);

binarizedImage = imbinarize(filteredImage);

 

% Optic Disc Detection

discRegion = imclose(binarizedImage, strel('disk', 20)); % Adjust the disk size as per your requirement

discProperties = regionprops(discRegion, 'BoundingBox');

discBoundingBox = discProperties.BoundingBox;