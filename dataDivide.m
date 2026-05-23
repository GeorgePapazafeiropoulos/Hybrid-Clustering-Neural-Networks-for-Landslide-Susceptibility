function [dataT,dataV] = dataDivide(data,varIdx,k,numBins)
%
% Example:
% rng(0)
% % Load your data (assuming your data is in a matrix 'data' where each row is an observation)
% data = randn(20000, 3);  % Example data (1000 observations of 3 variables)
% % Set the percentage of observations to select
% k = 0.10;
% % Define the number of bins for each variable
% numBins = 20;
% % Variable ID
% varIdx=3;
% [dataT,dataV] = dataDivide(data,varIdx,k,numBins);
% % Plot histograms to compare
% figure;
% subplot(2, 1, 1);
% histogram(data(:, 1), numBins);
% title('Original Data Variable 1');
% subplot(2, 1, 2);
% histogram(dataV(:, 1), numBins);
% title('Selected Data Variable 1');
%

numTotalObservations = size(data, 1);
numSelectedObservations = floor(numTotalObservations * k);
% Preallocate indices for selected samples
indV = [];
% Perform stratified sampling
% Get the data for the current variable
varData = data(:, varIdx);
% Create histogram bins
[counts, edges] = histcounts(varData, numBins);
% Get bin indices for each data point
[~, ~, binIndices] = histcounts(varData, edges);
% Select samples proportionally from each bin
for binIdx = 1:numBins
    % Find indices of observations in the current bin
    binDataIndices = find(binIndices == binIdx);
    % Determine number of samples to select from this bin
    numSamplesInBin = ceil(length(binDataIndices) * k);
    % Randomly select samples from the current bin
    selectedBinIndices = randsample(binDataIndices, numSamplesInBin);
    % Collect the selected indices
    indV = [indV; selectedBinIndices];
end
% Ensure we only select the required number of samples (in case of rounding issues)
indV = indV(1:numSelectedObservations);
% Get the selected data
dataV = data(indV, :);
indT=setdiff((1:numTotalObservations)',indV);
dataT = data(indT, :);
end