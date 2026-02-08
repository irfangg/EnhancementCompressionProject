%% MAIN SCRIPT - Enhancement & Compression Benchmark
clear; clc; close all;

% Load configuration
cfg = config();

% Ensure results folder exists
if ~exist(cfg.resultsPath,'dir')
    mkdir(cfg.resultsPath);
end

% Add all subfolders to path
addpath(genpath(pwd));

allResults = table();

for d = 1:length(cfg.domains)
    domain = cfg.domains{d};
    fprintf('\nProcessing domain: %s\n', domain);

    imgFiles = dir(fullfile(cfg.dataPath,domain,'*.png'));
    if isempty(imgFiles)
        warning('No images found in %s folder', domain);
        continue;
    end

    for i = 1:length(imgFiles)
        imgPath = fullfile(imgFiles(i).folder,imgFiles(i).name);
        I = imread(imgPath);

        % Convert to grayscale if needed
        if ndims(I) == 3
            I = rgb2gray(I);
        end
        I = im2uint8(I);

        % Apply enhancements
        enhancedSet = applyEnhancements(I,cfg);

        enhNames = fieldnames(enhancedSet);
        for e = 1:length(enhNames)
            enhName = enhNames{e};
            Iproc = enhancedSet.(enhName);

            % --- Statistics ---
            stats = imageStatistics(Iproc);

            % --- Frequency analysis ---
            freq = frequencyAnalysis(Iproc);

            % --- Compression benchmarking ---
            comp = compressImage(Iproc);

            % --- Store results in table ---
            newRow = table( ...
                string(domain), string(imgFiles(i).name), string(enhName), ...
                stats.entropy, stats.autocorr, ...
                freq.dctEnergy, freq.waveletEnergy, ...
                comp.PNG_CR, comp.TIFF_CR, comp.JP2_CR, ...
                comp.PNG_Time, comp.TIFF_Time, comp.JP2_Time, ...
                'VariableNames', ...
                {'Domain','Image','Enhancement','Entropy','Autocorr', ...
                 'DCTEnergy','WaveletEnergy', ...
                 'PNG_CR','TIFF_CR','JP2_CR', ...
                 'PNG_Time','TIFF_Time','JP2_Time'});

            allResults = [allResults; newRow];
        end
    end
end

% Save results
save(fullfile(cfg.resultsPath,'allResults.mat'),'allResults');

% Display top rows
disp(head(allResults));

% Generate plots
plotComparisons(allResults);

% ANOVA
data = [allResults.PNG_CR; allResults.TIFF_CR; allResults.JP2_CR];
group = [repmat({'PNG'},height(allResults),1);
         repmat({'TIFF'},height(allResults),1);
         repmat({'JP2'},height(allResults),1)];
[p,~,~] = anova1(data,group,'off');
fprintf('ANOVA p-value: %.4f\n',p);

% Correlation: Entropy vs PNG CR
[r,p] = corr(allResults.Entropy,allResults.PNG_CR);
fprintf('Entropy vs PNG CR: r=%.2f, p=%.4f\n',r,p);
