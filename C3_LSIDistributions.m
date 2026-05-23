clear all
close all
clc

%
load allVar1.mat

set(0, 'DefaultFigureRenderer', 'painters');


x=LSI(:,3);

mean(x)
std(x)


%% histfit
nbins=120;
xLabel='LSI';
yLabel='Frequency';
figure()
h = histfit(x,nbins,'normal');
legend({'LSI values','Normal distribution fit'})
FigH = gcf;
AxH=gca;
[FigH,AxH,hLegend] = figConfig(FigH,AxH,xLabel,yLabel);
savefig('figure3.fig')
saveas(gcf,'figure3','png')
saveas(gcf,'figure3','meta')

%% fitdist
% Fit a normal distribution to sample data
pd2 = fitdist(x,'normal');
% 99% confidence intervals for the parameters.
ci99 = paramci(pd2,'Alpha',.01);
% 95% confidence intervals for the parameters.
ci95 = paramci(pd2,'Alpha',.05);
%
pd2.ParameterNames{1}
pd2.ParameterDescription{1}
pd2.ParameterValues(1)
ci95(:,1);
%
pd2.ParameterNames{2}
pd2.ParameterDescription{2}
pd2.ParameterValues(2)
ci95(:,2);
% Evaluate and plot the pdf values of the distribution.
x2 = 150:377;
y2 = pdf(pd2,x2);
scF=max(h(2).YData)/max(y2);

%% qqplot
% Use qqplot to create a quantile-quantile plot of the quantiles of the
% sample data x versus the theoretical quantile values of the fitted
% distribution.
% qqplot plots each data point in x using plus sign ('+') markers and draws
% two reference lines that represent the theoretical distribution. A solid
% reference line connects the first and third quartiles of the data, and a
% dashed reference line extends the solid line to the ends of the data.
figure()
h2=qqplot(x,pd2);
h2(2).LineWidth=2;
h2(3).LineWidth=2;
xLabel='Standard Normal Quantiles';
yLabel='LSI Quantiles';
legend('Extended','1st-3rd Quantiles','LSI points')
title('QQ plot of LSI data versus normal distribution')
FigH = gcf;
AxH=gca;
[FigH,AxH,hLegend] = figConfig(FigH,AxH,xLabel,yLabel);
hLegend.Location='northwest';
savefig('figure4.fig')
saveas(gcf,'figure4','png')
saveas(gcf,'figure4','meta')


