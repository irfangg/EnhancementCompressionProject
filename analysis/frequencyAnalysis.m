function freq = frequencyAnalysis(I)
% Compute DCT and approximate wavelet energy
I = double(I);

% DCT energy
D = dct2(I);
freq.dctEnergy = sum(D(:).^2);

% Approximate Haar wavelet energy (no toolbox)
hA = [1 1; 1 1]/2;
hH = [1 1; -1 -1]/2;
hV = [1 -1; 1 -1]/2;
hD = [1 -1; -1 1]/2;

cA = imfilter(I,hA,'replicate');
cH = imfilter(I,hH,'replicate');
cV = imfilter(I,hV,'replicate');
cD = imfilter(I,hD,'replicate');

freq.waveletEnergy = sum(cA(:).^2) + sum(cH(:).^2) + sum(cV(:).^2) + sum(cD(:).^2);
end
