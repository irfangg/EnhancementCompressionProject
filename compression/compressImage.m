function comp = compressImage(I)

tmp = tempname;

% PNG
tic;
imwrite(I,[tmp '.png'],'png');
comp.pngTime = toc;
info = dir([tmp '.png']);
comp.pngCR = numel(I) / info.bytes;

% TIFF (LZW)
tic;
imwrite(I,[tmp '.tif'],'tif','Compression','lzw');
comp.tiffTime = toc;
info = dir([tmp '.tif']);
comp.tiffCR = numel(I) / info.bytes;

% JPEG2000 (lossless)
tic;
imwrite(I,[tmp '.jp2'],'jp2','Mode','lossless');
comp.jp2Time = toc;
info = dir([tmp '.jp2']);
comp.jp2CR = numel(I) / info.bytes;

delete([tmp '.*'])
