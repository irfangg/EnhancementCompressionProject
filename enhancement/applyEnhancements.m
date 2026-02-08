function out = applyEnhancements(I,cfg)

out.Original = I;

if cfg.doHistEq
    out.HistEq = histeq(I);
end

if cfg.doCLAHE
    out.CLAHE = adapthisteq(I);
end

if cfg.doGaussian
    for s = cfg.gaussianSigma
        name = sprintf('Gaussian_%.1f',s);
        out.(name) = imgaussfilt(I,s);
    end
end

if cfg.doMedian
    for k = cfg.medianSizes
        name = sprintf('Median_%dx%d',k,k);
        out.(name) = medfilt2(I,[k k]);
    end
end

if cfg.doLaplacian
    h = fspecial('laplacian',0.2);
    out.Laplacian = imsubtract(I,imfilter(I,h,'replicate'));
end
