clear; clc; close all;
cfg = config();

allResults = table();

for d = 1:length(cfg.domains)
    domain = cfg.domains{d};
    fprintf('\nProcessing domain: %s\n', domain);

    imgFiles = dir(fullfile(cfg.dataPath,domain,'*.png'));

    for i = 1:length(imgFiles)

        imgPath = fullfile(imgFiles(i).folder,imgFiles(i).name);
        I = imread(imgPath);

        % Ensure uint8 grayscale
        if ~isa(I,'uint8')
            I = im2uint8(mat2gray(I));
        end

        enhancedSet = applyEnhancements(I,cfg);
        enhNames = fieldnames(enhancedSet);

        for e = 1:length(enhNames)

            enhName = enhNames{e};
            Iproc   = enhancedSet.(enhName);

            % --- Statistics ---
            stats = imageStatistics(Iproc);
            if isnan(stats.autocorr)
                stats.autocorr = 0;
            end

            % --- Frequency analysis ---
            freq = frequencyAnalysis(Iproc);

            % --- Compression benchmarking ---
            try
                comp = compressImage(Iproc);
            catch
                warning('JP2 not supported. Setting JP2 values to NaN.');
                comp.pngCR = NaN; comp.tiffCR = NaN; comp.jp2CR = NaN;
                comp.pngTime = NaN; comp.tiffTime = NaN; comp.jp2Time = NaN;
            end

            % --- Store ---
            newRow = table( ...
                string(domain), string(imgFiles(i).name), string(enhName), ...
                stats.entropy, stats.autocorr, ...
                freq.dctEnergy, freq.waveletEnergy, ...
                comp.pngCR, comp.tiffCR, comp.jp2CR, ...
                comp.pngTime, comp.tiffTime, comp.jp2Time, ...
                'VariableNames', ...
                {'Domain','Image','Enhancement','Entropy','Autocorr', ...
                 'DCTEnergy','WaveletEnergy', ...
                 'PNG_CR','TIFF_CR','JP2_CR', ...
                 'PNG_Time','TIFF_Time','JP2_Time'});

            allResults = [allResults; newRow];
        end
    end
end

% Ensure results folder exists
if ~exist(cfg.resultsPath, 'dir')
    mkdir(cfg.resultsPath);
end

% Now save results
save(fullfile(cfg.resultsPath,'allResults.mat'),'allResults');

disp(allResults(1:min(5,height(allResults)),:))
plotComparisons(allResults);

%% Statistical Analysis

% ANOVA
data = [allResults.PNG_CR; allResults.TIFF_CR; allResults.JP2_CR];
group = [repmat({'PNG'},height(allResults),1);
         repmat({'TIFF'},height(allResults),1);
         repmat({'JP2'},height(allResults),1)];

[p,~,~] = anova1(data,group,'off');
fprintf('ANOVA p-value: %.4f\n',p);

% Correlation: entropy vs compression
[r,p] = corr(allResults.Entropy,allResults.PNG_CR,'Rows','complete');
fprintf('Entropy vs PNG CR: r = %.2f, p = %.4f\n',r,p);
