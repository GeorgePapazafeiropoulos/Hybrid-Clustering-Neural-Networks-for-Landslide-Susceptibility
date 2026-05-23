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





for i1=2:13
    % Hidden layer size
    H=2^i1;
    for i2=linspace(20,1000,10)
        % Number of additional clustering features
        nCl = ceil(linspace(2,i2,10));
        nTr=5;
        res_CBANN=zeros(nTr,1);
        for ii=1:nTr
            Terrain_CBANN
            net_CBANN{ii}=net;
            info_CBANN{ii}=info;
            scF_CBANN{ii}=scF;
            X_V_CBANN{ii}=X_V;
            y_V_CBANN{ii}=y_V;
            C_CBANN{ii}=C;
        end
        % Number of additional clustering features
        nCl = [];
        res_ANN=zeros(nTr,1);
        for ii=1:nTr
            Terrain_CBANN
            net_ANN{ii}=net;
            info_ANN{ii}=info;
            scF_ANN{ii}=scF;
            X_V_ANN{ii}=X_V;
            y_V_ANN{ii}=y_V;
            C_ANN{ii}=C;
        end
        save(['Terrain','_',num2str(i1),'_',num2str(i2),'.mat'],...
            'net_CBANN','net_ANN',...
            'info_CBANN','info_ANN',...
            'scF_CBANN','scF_ANN',...
            'X_V_CBANN','X_V_ANN',...
            'y_V_CBANN','y_V_ANN',...   
            'C_CBANN','C_ANN');
    end
end

