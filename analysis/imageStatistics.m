function stats = imageStatistics(I)
% Compute basic image statistics

I = double(I);

% Entropy
stats.entropy = entropy(uint8(I));

% Spatial autocorrelation (simplified)
Ishift = circshift(I,[0 1]);
stats.autocorr = corr2(I,Ishift);
end
