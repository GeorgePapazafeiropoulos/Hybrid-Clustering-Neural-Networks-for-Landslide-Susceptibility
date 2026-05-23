clear all
close all
clc

%
load allVar1.mat

set(0, 'DefaultFigureRenderer', 'painters');

%
y=plotLSIDistr(LSI,'LSI',150,377);
FigH = gcf;
AxH=gca;
xLabel='X-axis';
yLabel='Y-axis';
[FigH,AxH,hLegend] = figConfig(FigH,AxH,xLabel,yLabel);
savefig('figure2.fig')
saveas(gcf,'figure2','png')
saveas(gcf,'figure2','meta')

