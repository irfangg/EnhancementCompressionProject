function stats = imageStatistics(I)

stats.entropy = entropy(I);

% Spatial autocorrelation (neighbor correlation)
I = double(I);
stats.autocorr = corr2(I(:,1:end-1),I(:,2:end));
