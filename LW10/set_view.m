% Скрипт создания сцены VRML 2.0 (PA_scene.wrl) из PA.STL
stlFile = 'PA.STL';
wrlFile = 'PA_scene.wrl';

if ~isfile(stlFile)
    error('Файл %s не найден в текущей папке!', stlFile);
end

TR = stlread(stlFile);
pts = TR.Points;
faces = TR.ConnectivityList;

% Центрирование геометрии относительно начала координат
centerOffset = (max(pts) + min(pts)) / 2;
pts = pts - centerOffset;

fid = fopen(wrlFile, 'w');

fprintf(fid, '#VRML V2.0 utf8\n\n');

% 1. Точка обзора (слайд 17)
fprintf(fid, 'Viewpoint {\n');
fprintf(fid, '  position 0 2 8\n');
fprintf(fid, '  orientation 0 1 0 0\n');
fprintf(fid, '  fieldOfView 0.7854\n');
fprintf(fid, '  description "Main View"\n');
fprintf(fid, '}\n\n');

% 2. Фоновые цвета воды (слайды 5, 6)
fprintf(fid, 'Background {\n');
fprintf(fid, '  skyAngle [ 1.57, 3.14 ]\n');
fprintf(fid, '  skyColor [ 0.1 0.4 0.7, 0.05 0.2 0.5, 0.01 0.05 0.2 ]\n');
fprintf(fid, '  groundAngle [ 1.57 ]\n');
fprintf(fid, '  groundColor [ 0.0 0.1 0.2, 0.0 0.05 0.1 ]\n');
fprintf(fid, '}\n\n');

% 3. Корневой узел подводного аппарата (слайд 10)
fprintf(fid, 'DEF PA Transform {\n');
fprintf(fid, '  translation 0 0 0\n');
fprintf(fid, '  rotation 0 0 1 0\n');
fprintf(fid, '  children [\n');
fprintf(fid, '    Shape {\n');
fprintf(fid, '      appearance Appearance {\n');
fprintf(fid, '        material Material {\n');
fprintf(fid, '          diffuseColor 0.9 0.6 0.1\n');
fprintf(fid, '          specularColor 0.3 0.3 0.3\n');
fprintf(fid, '          shininess 0.3\n');
fprintf(fid, '        }\n');
fprintf(fid, '      }\n');
fprintf(fid, '      geometry IndexedFaceSet {\n');
fprintf(fid, '        coord Coordinate {\n');
fprintf(fid, '          point [\n');
for i = 1:size(pts, 1)
    fprintf(fid, '            %.4f %.4f %.4f,\n', pts(i, 1), pts(i, 2), pts(i, 3));
end
fprintf(fid, '          ]\n');
fprintf(fid, '        }\n');
fprintf(fid, '        coordIndex [\n');
for i = 1:size(faces, 1)
    fprintf(fid, '            %d, %d, %d, -1,\n', faces(i, 1)-1, faces(i, 2)-1, faces(i, 3)-1);
end
fprintf(fid, '        ]\n');
fprintf(fid, '        solid FALSE\n');
fprintf(fid, '      }\n');
fprintf(fid, '    }\n');
fprintf(fid, '  ]\n');
fprintf(fid, '}\n');

fclose(fid);
disp('Сцена PA_scene.wrl успешно сгенерирована!');