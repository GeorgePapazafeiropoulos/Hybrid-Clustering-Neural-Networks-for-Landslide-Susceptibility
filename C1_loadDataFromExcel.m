clear all
clc
close all

set(0, 'DefaultFigureRenderer', 'painters');

%% Load data from excel file
A=xlsread('Factor_Values_grid_pixel2.xlsx','GRID100_100_WGS84','G2:R232157');
save('data.mat','A');

%% Load data from data.mat file
load data.mat
IDs={'LITHOLOGY1','LU_LC1','Road_net1','Streams1','Slope1','R_Relief1',...
    'Aspect1','Precipit30','X_EGSA87','Y_EGSA87','lamdaWGS84','fi_WGS84'};
LSI=[A(:,11),A(:,12),10*A(:,8)+6*A(:,5)+3*A(:,7)+8*A(:,1)+3*A(:,6)+5*A(:,4)+...
    4*A(:,2)+5*A(:,3)];

%% Divide data into query points and training points
% Pick 5 query points without replacement. n controls how distant are the
% selected points
n=65;
opts = statset('Display','iter');
[~, medoids,~,~,ind1] = kmedoids([LSI(:,1:2),10000*LSI(:,3)],...
    5+4*n,...
    'Distance', 'euclidean',...
    'Algorithm','large',...
    'Options',opts);
[~,id1]=sort(medoids(:,3));
medoids=medoids(id1,:);
ind1=ind1(id1);
ind_query=ind1((1:(1+n):(5+4*n)));
ind_train=setdiff((1:size(LSI,1))',ind_query);

%% Save results in mat file
save('allVar1.mat','LSI','A','IDs','ind_train','ind_query');

