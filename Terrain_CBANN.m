% Code for training an ANN boosted by clustering (CBANN)
% nCl and H definitions are deactivated since they are defined in the
% parent script Main_Terrain.m
% This script is called inside Main_Terrain.m

load allVar1.mat
data = LSI;
data(:,1:2)=data(:,1:2)+0.0001*rand(size(data(:,1:2)));

X1=data(:,1);
X2=data(:,2);
Z=data(:,3);

% Form the input data
x=[X1(:),X2(:)];
y=Z(:);

% Algorithmic settings
% (1) Related to training data:
% Random perturbation tolerance
pTol=0;
% Scaling factor
scF=10;
% Validation ratio
tr=0.1;
% (2) Related to CBANN:
% Number of additional clustering features
%nCl = linspace(2,200,10);
% Hidden layer size
%H=2^11;
% Maximum number of epochs
max_Epochs=1500;
% Loss threshold
lossThreshold=0.5;
% Iterations threshold
iterthreshold=5000;


% Step 1.1: Random perturbation of features
nVar=size(x,2);
C=x.*(1+pTol*rand(size(x)));
C0=C;
C1=[C,scF*y];

% Step 1.2: Cluster Boosting (CB)
cInd=cell(numel(nCl),1);
for i=1:numel(nCl)
    num_clusters=nCl(i);
    opts = statset('Display','iter');
    cInd{i} = kmedoids(C1, num_clusters,...
        'Distance', 'euclidean',...
        'Algorithm','large',...
        'Options',opts);
    C=[C,cInd{i}];
end
C=[C,scF*y];

% Step 2.1: Divide dataset into training and validation
varIdx=3;
numBins=20;
[dataT,dataV] = dataDivide(C,varIdx,tr,numBins); %%%

% % Plot histograms to compare
% figure;
% subplot(2, 1, 1);
% histogram(data(:, 1), numBins);
% title('Original Data Variable 1');
% subplot(2, 1, 2);
% histogram(dataV(:, 1), numBins);
% title('Selected Data Variable 1');

% Extract features and target variable
X_T = dataT(:,1:end-1); % training features
y_T = dataT(:,end); % training labels
X_V = dataV(:,1:end-1); % validation features
y_V = dataV(:,end); % validation labels

% Step 2.2: Train the neural network
layers = [
    featureInputLayer(size(X_T, 2),...
    'Name', 'input',...
    'Normalization','zscore')
    ... % Adjust the hidden layer size
    fullyConnectedLayer(H, 'Name', 'fc1')
    sigmoidLayer('sig1') %%%
    ... % Adjust the output size to 1:
    fullyConnectedLayer(1, 'Name', 'fc2')
    regressionLayer('Name', 'regress1')
    ];
options = trainingOptions('adam' ...
    ,'MaxEpochs', max_Epochs ...
    ,'MiniBatchSize', 128 ...
    ,'Verbose', true ...
    ,'InitialLearnRate', 0.01 ...
    ,'Shuffle', 'every-epoch' ...
    ,'ValidationData', {X_V, y_V} ...
    ,'ResetInputNormalization',0 ...
    ... % Enable the training-progress plots:
    ... ,'Plots', 'training-progress' ...
    ,'Plots', 'none' ...
    ,OutputFcn=@(info)stopTraining(info,lossThreshold,iterthreshold) ... %%%
    );
% Train the ANN
[net,info] = trainNetwork(X_T, y_T, layers, options);
%disp('Training complete')



% %%
% % Query point
% k=1;
% xq=X_V(k,1:2);
% pTrue=1/scF*y_V(k,1);
%
% % Step 3: Input vector needed for the ANN for prediction at xq
% ind_d=zeros(1,numel(nCl));
% for i=1:numel(nCl)
%     num_clusters=nCl(i);
%     min_d=zeros(num_clusters,1);
%     for j=1:num_clusters
%         cp=C0(cInd{i}==j,:);
%         d=sum((cp-repmat(xq,size(cp,1),1)).^2,2);
%         min_d(j)=min(d);
%     end
%     [~,ind_d(i)]=min(min_d);
% end
% % Formatting of input feature for prediction
% pFeat=[xq,ind_d];
%
% % Step 4: Make prediction on xq
% pVal = 1/scF*predict(net, pFeat);
% % Display output
% disp(['Input value: ', num2str(pFeat)])
% disp(['Prediction: ', num2str(pVal)])
% disp(['True value: ', num2str(pTrue)])
