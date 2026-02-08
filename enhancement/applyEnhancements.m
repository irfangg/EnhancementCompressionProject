function out = applyEnhancements(I,cfg)
% Apply image enhancement techniques

% Original
out.Original = I;

% Histogram Equalization
if cfg.doHistEq
    out.HistEq = histeq(I);
end

% CLAHE
if cfg.doCLAHE
    out.CLAHE = adapthisteq(I);
end

% Gaussian smoothing
if cfg.doGaussian
    for s = cfg.gaussianSigma
        sigmaStr = strrep(num2str(s),'.','_'); % Fix field name
        name = ['Gaussian_' sigmaStr];
        out.(name) = imgaussfilt(I,s);
    end
end

% Median filtering
if cfg.doMedian
    for k = cfg.medianSizes
        name = sprintf('Median_%dx%d',k,k);
        out.(name) = medfilt2(I,[k k]);
    end
end

% Laplacian sharpening
if cfg.doLaplacian
    h = fspecial('laplacian',0.2);
    out.Laplacian = imsubtract(I, imfilter(I,h,'replicate'));
end
end
