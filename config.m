function cfg = config()

% Enhancement toggles
cfg.doHistEq     = true;
cfg.doCLAHE      = true;
cfg.doGaussian   = true;
cfg.doMedian     = true;
cfg.doLaplacian  = true;

% Parameters
cfg.gaussianSigma = [0.5 1.0 2.0];
cfg.medianSizes   = [3 5];

% Domains
cfg.domains = {'medical','satellite','scientific','natural'};

% Paths
cfg.dataPath    = 'data';
cfg.resultsPath = 'results';

end
