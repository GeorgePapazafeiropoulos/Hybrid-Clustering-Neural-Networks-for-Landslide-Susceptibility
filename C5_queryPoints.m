clear all
close all
clc

set(0, 'DefaultFigureRenderer', 'painters');

%
load allVar1.mat
LSI_query=LSI(ind_query,:);
data=[(1:size(LSI_query,1))',LSI_query];


% Print Table 1 in the Matlab command window
fprintf('\n=============================================\n');
fprintf('| %-4s | %-8s | %-10s | %-4s |\n', 'ID', 'X coordinate', 'Y coordinate', 'LSI');
fprintf('=============================================\n');
for i = 1:size(data, 1)
    fprintf('| %-4d | %-12.4f | %-12.4f | %-4.0f |\n', ...
        data(i,1), data(i,2), data(i,3), data(i,4));
end




