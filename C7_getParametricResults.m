clear all
clc
close all
S = mfilename('fullpath');
f = filesep;
ind=strfind(S,f);
S1=S(1:ind(end)-1);
addpath(genpath(S1))
cd(S1)
%dbclear if error
%warning off
format long g
%dbclear if naninf
fclose all;



% Assemble performance and regression of all runs into arrays P and R

P=zeros(12,10);
R=zeros(12,10);
k=1;
for i1=2:13
    m=1;
    for i2=linspace(20,1000,10)
        load(['Terrain','_',num2str(i1),'_',num2str(i2),'.mat']);

        % Performance
        nn=numel(info_CBANN);
        info_CBANN_ValRMSE=1/nn*info_CBANN{1}.ValidationRMSE;
        info_CBANN_TrRMSE=1/nn*info_CBANN{1}.TrainingRMSE;
        info_ANN_ValRMSE=1/nn*info_ANN{1}.ValidationRMSE;
        info_ANN_TrRMSE=1/nn*info_ANN{1}.TrainingRMSE;
        for i=2:nn
            info_CBANN_ValRMSE=info_CBANN_ValRMSE+1/nn*info_CBANN{i}.ValidationRMSE;
            info_CBANN_TrRMSE=info_CBANN_TrRMSE+1/nn*info_CBANN{i}.TrainingRMSE;
            info_ANN_ValRMSE=info_ANN_ValRMSE+1/nn*info_ANN{i}.ValidationRMSE;
            info_ANN_TrRMSE=info_ANN_TrRMSE+1/nn*info_ANN{i}.TrainingRMSE;
        end
        % CBANN
        ind=find(isnan(info_CBANN_ValRMSE));
        x_CBANN=1:numel(info_CBANN_ValRMSE);
        x_CBANN(ind)=[];
        info_CBANN_ValRMSE(ind)=[];
        % ANN
        ind=find(isnan(info_ANN_ValRMSE));
        x_ANN=1:numel(info_ANN_ValRMSE);
        x_ANN(ind)=[];
        info_ANN_ValRMSE(ind)=[];
        % Test
        P(i1-1,m)=info_CBANN_ValRMSE(end);


        % Regression
        pTrue = 1/scF_CBANN{1}*y_V_CBANN{1}; % ideally equal to pVal
        pVal = 1/scF_CBANN{1}*predict(net_CBANN{1}, X_V_CBANN{1});
        R(i1-1,m) = 1/nn*corr(pTrue, pVal);
        for i=2:nn
            pVal = 1/scF_CBANN{i}*predict(net_CBANN{i}, X_V_CBANN{i});
            R(i1-1,m) = R(i1-1,m) + 1/nn*corr(pTrue, pVal);
        end

        disp(['Processed results ',num2str(k),' of 120'])
        k=k+1;

        m=m+1;

    end
end
save('results_P_R.mat','P','R')

