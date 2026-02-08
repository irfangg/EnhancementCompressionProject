function comp = compressImage(I)
% Benchmark lossless compression algorithms
I = uint8(I);

comp = struct();

% PNG
tic;
imwrite(I,'temp.png','png');
comp.PNG_Time = toc;
info = imfinfo('temp.png');
comp.PNG_CR = numel(I)*8 / info.FileSize; % Compression ratio
delete('temp.png');

% TIFF LZW
tic;
imwrite(I,'temp.tif','tif','Compression','lzw');
comp.TIFF_Time = toc;
info = imfinfo('temp.tif');
comp.TIFF_CR = numel(I)*8 / info.FileSize;
delete('temp.tif');

% JPEG2000 lossless
tic;
imwrite(I,'temp.jp2','jp2','CompressionRatio',1,'Mode','lossless');
comp.JP2_Time = toc;
info = imfinfo('temp.jp2');
comp.JP2_CR = numel(I)*8 / info.FileSize;
delete('temp.jp2');
end
