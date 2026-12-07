clc;

% 1. Открываем окно проводника для выбора любой картинки
[file, path] = uigetfile({'*.jpg;*.jpeg;*.png;*.bmp', 'Изображения (*.jpg, *.png, *.bmp)'}, 'Выберите картинку со зверьем');

% Если пользователь не закрыл окно, а выбрал файл
if ~isequal(file, 0)
    % Читаем картинку
    img = imread(fullfile(path, file));
    
    % Узнаем размер, который требует ваша нейросеть
    inputSize = trainedNetwork_1.Layers(1).InputSize(1:2);
    
    % Изменяем размер картинки под вход сети
    imgResized = imresize(img, inputSize);
    
    % Если картинка черно-белая, а сеть ждет цветную (RGB) — дублируем каналы
    if size(imgResized, 3) == 1 && trainedNetwork_1.Layers(1).InputSize(3) == 3
        imgResized = cat(3, imgResized, imgResized, imgResized);
    end
    
    % Распознаем объект и получаем вероятности по всем классам
    [label, scores] = classify(trainedNetwork_1, imgResized);
    
    % Выводим исходную картинку и результат в заголовок
    figure;
    imshow(img);
    title(sprintf('Это: %s (уверенность: %.1f%%)', string(label), max(scores) * 100), 'FontSize', 14);
end
