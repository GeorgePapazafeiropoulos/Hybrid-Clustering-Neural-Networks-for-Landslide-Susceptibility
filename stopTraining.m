function stop = stopTraining(info,lossThreshold,iterthreshold)
trainingLoss = info.TrainingLoss;
trainingRMSE = info.TrainingRMSE;
if isempty(trainingRMSE)
    trainingRMSE=Inf;
end
iter = info.Iteration;
stop = (trainingRMSE < lossThreshold) || (iter > iterthreshold);
end