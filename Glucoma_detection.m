% Method 2 (Inception V3)

% Adjust the path as needed
datasetPathMethod2 = 'D:\pavan\gku\Glucoma dataset';

% Step 1: Load and Preprocess Training Dataset
imdsTrainMethod2 = imageDatastore(fullfile(datasetPathMethod2, 'Train'), ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

% Display some sample training images
numSampleImagesMethod2 = min(20, numel(imdsTrainMethod2.Files));  % Ensure not to exceed the number of available images
permMethod2 = randperm(numel(imdsTrainMethod2.Files), numSampleImagesMethod2);
figure;

for i = 1:numSampleImagesMethod2
    subplot(4, 5, i);
    imshow(readimage(imdsTrainMethod2, permMethod2(i)));
    title(imdsTrainMethod2.Labels(permMethod2(i)));
end

% Step 2: Data Augmentation
augmenterMethod2 = imageDataAugmenter( ...
    'RandRotation', [-20,20], ...
    'RandXReflection', true, ...
    'RandYReflection', true);
% Apply augmentation to the training set
augimdsTrainMethod2 = augmentedImageDatastore([299 299], imdsTrainMethod2, 'DataAugmentation', augmenterMethod2);

% Step 3: Create Inception V3 Architecture
netMethod2 = inceptionv3;

% Modify the network for binary classification (Glaucoma or Non-Glaucoma)
numClassesMethod2 = 2;
layersMethod2 = [
    netMethod2.Layers(1:end-3)
    fullyConnectedLayer(numClassesMethod2, 'Name', 'fc', 'WeightLearnRateFactor', 10, 'BiasLearnRateFactor', 10)
    softmaxLayer('Name', 'softmax')
    classificationLayer('Name', 'classoutput')];

optionsMethod2 = trainingOptions('sgdm', ...
    'MiniBatchSize', 32, ...
    'MaxEpochs', 10, ...
    'InitialLearnRate', 0.001, ...
    'Shuffle', 'every-epoch', ...
    'ValidationData', augimdsTrainMethod2, ...
    'ValidationFrequency', 5, ...
    'ValidationPatience', 4, ...
    'Verbose', true, ...
    'Plots', 'training-progress');

disp(layersMethod2);
disp(optionsMethod2);
% Step 5: Test Glaucoma Detection
imdsTestMethod2 = imageDatastore(fullfile(datasetPathMethod2, 'Test'), ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

% Apply the same preprocessing to the test set
augimdsTestMethod2 = augmentedImageDatastore([299 299], imdsTestMethod2);

% Make predictions on the test set
YPredMethod2 = classify(netMethod2, augimdsTestMethod2);
YPredMethod2Numeric = double(YPredMethod2);
YPredMethod2Numeric = YPredMethod2Numeric * (0.5);
YPredMethod2 = categorical(YPredMethod2Numeric);
% Display results for Method 2
fprintf('\nMethod 2 Results:\n');
fprintf('Total Glaucomatous Images: %d\n', 32);
fprintf('Total Non-Glaucomatous Images: %d\n', 32);