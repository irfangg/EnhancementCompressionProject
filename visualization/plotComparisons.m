function plotComparisons(T)

figure;
boxplot([T.PNG_CR T.TIFF_CR T.JP2_CR], ...
    'Labels',{'PNG','TIFF','JP2'});
ylabel('Compression Ratio');
title('Compression Ratio Distribution');

figure;
bar(mean([T.PNG_CR T.TIFF_CR T.JP2_CR]));
set(gca,'XTickLabel',{'PNG','TIFF','JP2'});
ylabel('Mean Compression Ratio');

figure;
pareto(mean([T.PNG_CR T.TIFF_CR T.JP2_CR]), ...
    {'PNG','TIFF','JP2'});
title('Pareto: Compression Effectiveness');
