
clear;
clc;
close all;


dataFolder = fullfile(pwd, 'Images');

imds = imageDatastore(dataFolder, ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

disp('Number of images in each class:');
countEachLabel(imds)


[imdsTrain, imdsRest] = splitEachLabel( ...
    imds, 0.70, 'randomized');

[imdsValidation, imdsTest] = splitEachLabel( ...
    imdsRest, 0.50, 'randomized');

numClasses = numel(categories(imdsTrain.Labels));

fprintf('Number of classes: %d\n', numClasses);

net = squeezenet;

inputSize = net.Layers(1).InputSize;

analyzeNetwork(net);


lgraph = layerGraph(net);

newConvLayer = convolution2dLayer( ...
    [1 1], numClasses, ...
    'Name', 'new_conv', ...
    'WeightLearnRateFactor', 10, ...
    'BiasLearnRateFactor', 10);

lgraph = replaceLayer(lgraph, ...
    'conv10', newConvLayer);

newClassLayer = classificationLayer( ...
    'Name', 'new_classoutput');

lgraph = replaceLayer(lgraph, ...
    'ClassificationLayer_predictions', newClassLayer);


augmenter = imageDataAugmenter( ...
    'RandXReflection', true, ...
    'RandRotation', [-10 10]);

augimdsTrain = augmentedImageDatastore( ...
    inputSize(1:2), imdsTrain, ...
    'DataAugmentation', augmenter);

augimdsValidation = augmentedImageDatastore( ...
    inputSize(1:2), imdsValidation);

augimdsTest = augmentedImageDatastore( ...
    inputSize(1:2), imdsTest);

options = trainingOptions('sgdm', ...
    'MiniBatchSize', 32, ...
    'MaxEpochs', 5, ...
    'InitialLearnRate', 0.0001, ...
    'Shuffle', 'every-epoch', ...
    'ValidationData', augimdsValidation, ...
    'ValidationFrequency', max(1, ...
    floor(numel(imdsTrain.Files)/32)), ...
    'Verbose', false, ...
    'Plots', 'training-progress');


disp('Training started...');

netTransfer = trainNetwork( ...
    augimdsTrain, lgraph, options);

disp('Training completed!');


[YPred, scores] = classify( ...
    netTransfer, augimdsTest);

YTest = imdsTest.Labels;

accuracy = mean(YPred == YTest) * 100;

fprintf('Test accuracy: %.2f%%\n', accuracy);


figure;
confusionchart(YTest, YPred);
title('Confusion Matrix');


save('marine_image_classifier.mat', ...
    'netTransfer', 'accuracy');

disp('Model saved successfully!');


[file, path] = uigetfile( ...
    {'*.jpg;*.jpeg;*.png;*.bmp', ...
    'Image files (*.jpg, *.jpeg, *.png, *.bmp)'}, ...
    'Select an image');

if isequal(file, 0)
    disp('Image selection cancelled.');
else
    I = imread(fullfile(path, file));

    if ndims(I) == 2
        I = repmat(I, [1 1 3]);
    end

    if size(I, 3) == 4
        I = I(:, :, 1:3);
    end

    I = imresize(I, inputSize(1:2));

    [label, predictionScores] = classify(netTransfer, I);

    figure;
    imshow(I);
    title(sprintf('Prediction: %s (%.2f%%)', ...
        char(label), max(predictionScores)*100));

    disp('Predicted class:');
    disp(label);
end
