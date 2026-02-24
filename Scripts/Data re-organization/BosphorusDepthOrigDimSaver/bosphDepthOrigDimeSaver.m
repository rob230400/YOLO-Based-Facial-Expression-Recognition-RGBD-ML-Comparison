clear all, close all, clc

% Define initial and final folder paths
initialFolder = 'D:\Database Grafica\Bosphorus_RGBDAligned\Surface Z\';
finalFolder = 'D:\Database Grafica\Bosphorus_RGBDAligned\Surface Z - OrigDim\';

% Check if the final folder exists, if not, create it
if ~exist(finalFolder, 'dir')
    mkdir(finalFolder);
end

% Define file type and get list of files in the initial folder
fileType = '.mat';
folderContent = dir([initialFolder,'bs*',fileType]);

% Get the number of faces (files)
nface = size(folderContent, 1);

% Loop through each file
for k = 1:nface
    % Change directory to the initial folder
    cd(initialFolder)
    
    % Load the .mat file
    string = folderContent(k, 1).name;
    load(string)
    newStr = split(string, '.');
    
    % Convert Z matrix to grayscale and rotate the image 180 degrees
    im = mat2gray(Z);
    im = imrotate(im, 180);
    
    % Get the dimensions of the image
    [m, n] = size(im);
    
    % Replace values of 1 in the image with 0
    im(im == 1) = 0;
   
    % Binarize the image
    BWImage = imbinarize(im);

    % Fill holes in the binary image
    BWImageFilled = imfill(BWImage, 'holes');
    mask = BWImageFilled - BWImage;
    
    % Replace values in the image where mask is 1
    im(mask == 1) = 1;
    
    % Flip the image horizontally (create mirror image)
    im = flip(im, 2);

    % Change directory to the final folder
    cd(finalFolder)

    % Define the filename and save the image with 16-bit depth
    filename = char(strcat(newStr(1), '_PNG', '.png'));
    imwrite(im, filename, 'BitDepth', 16)
end
