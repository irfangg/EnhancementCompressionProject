function plotComparisons(allResults)
% Generate comparison plots

domains = unique(allResults.Domain);
algorithms = {'PNG_CR','TIFF_CR','JP2_CR'};

figure('Name','Compression Ratio by Domain','NumberTitle','off');

for d = 1:length(domains)
    subplot(2,2,d);
    domain = domains{d};
    idx = strcmp(allResults.Domain,domain);

    % Extract data dynamically
    data = [];
    for a = 1:length(algorithms)
        varName = algorithms{a};
        data(:,a) = allResults{idx,varName};
    end

    boxplot(data, 'Labels', {'PNG','TIFF','JP2'});
    title(domain);
    ylabel('Compression Ratio');
end
sgtitle('Compression Ratio Across Domains');
end
