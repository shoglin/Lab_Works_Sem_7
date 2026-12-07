% 1. Путь к папке со зверьем
dataFolder = 'C:\Users\user\Desktop\Lab_Work_Sem_7\LW12\Lab_Neural\Images';

% 2. Загружаем все картинки и берем названия папок как метки классов
imds = imageDatastore(dataFolder, ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

% 3. Подгоняем размер картинок под входной слой вашей сети
inputSize = trainedNetwork_1.Layers(1).InputSize(1:2);
augImds = augmentedImageDatastore(inputSize, imds);

% 4. Прогоняем картинки через обученную сеть
YPred = classify(trainedNetwork_1, augImds);
YTrue = imds.Labels;

% 5. Считаем итоговую точность
accuracy = sum(YPred == YTrue) / numel(YTrue);
fprintf('Точность сети: %.2f%%\n', accuracy * 100);

% 6. Строим матрицу ошибок (Confusion Matrix)
figure;
confusionchart(YTrue, YPred);
title('Матрица ошибок классификации');

