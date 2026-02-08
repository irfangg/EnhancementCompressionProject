function cfg = config()
% CONFIG - Project configuration parameters

cfg.dataPath = fullfile(pwd,'data');
cfg.resultsPath = fullfile(pwd,'results');

% Domains
cfg.domains = {'medical','satellite','scientific','natural'};

% Enhancement toggles
cfg.doHistEq = true;
cfg.doCLAHE = true;
cfg.doGaussian = true;
cfg.gaussianSigma = [0.5 1 2];
cfg.doMedian = true;
cfg.medianSizes = [3 5];
cfg.doLaplacian = true;
end
