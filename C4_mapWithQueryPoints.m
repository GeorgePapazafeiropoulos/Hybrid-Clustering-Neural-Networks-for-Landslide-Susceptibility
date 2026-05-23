clear all
close all
clc

set(0, 'DefaultFigureRenderer', 'painters');

%
load allVar1.mat
LSI_query=LSI(ind_query,:);
openfig figure2.fig
%x=LSI(:,3);

hold on
for i=1:5
    scatter(LSI_query(i,1),LSI_query(i,2), 100, 'k',...
        'LineWidth', 2, 'Marker', '+')
end
hold off
savefig('figure5.fig')
saveas(gcf,'figure5','png')
saveas(gcf,'figure5','meta')


