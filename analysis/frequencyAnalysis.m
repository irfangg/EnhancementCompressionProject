function freq = frequencyAnalysis(I)

I = double(I);

% DCT energy
D = dct2(I);
freq.dctEnergy = sum(D(:).^2);

% Wavelet (Haar, 1-level)
[cA,cH,cV,cD] = dwt2(I,'haar');
freq.waveletEnergy = sum(cA(:).^2) + sum(cH(:).^2) + ...
                      sum(cV(:).^2) + sum(cD(:).^2);
