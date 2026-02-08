Enhancement Effects and Lossless Compression Algorithm Benchmarking

1. Project Overview

This MATLAB project analyzes how different image enhancement techniques affect lossless image compression performance across four image domains:

Medical

Satellite

Scientific

Natural

The project applies multiple enhancement methods, computes spatial and frequency-domain statistics, benchmarks lossless compression algorithms, and performs statistical analysis with automated visualization.

1. Requirements
```
MATLAB R2018a or newer

Image Processing Toolbox

Check toolbox installation
```
Run in MATLAB:
```
ver
```
Ensure Image Processing Toolbox appears in the list.
```
1. Project Folder Structure
EnhancementCompressionProject/
│
├── main.m
├── config.m
│
├── data/
│   ├── medical/
│   ├── satellite/
│   ├── scientific/
│   └── natural/
│
├── enhancement/
│   └── applyEnhancements.m
│
├── analysis/
│   ├── imageStatistics.m
│   └── frequencyAnalysis.m
│
├── compression/
│   └── compressImage.m
│
├── visualization/
│   └── plotComparisons.m
│
└── results/
```
2. Input Images

Images must be grayscale

Recommended format: PNG

### Place images into the correct domain folder inside data/
```
Example
data/medical/brain1.png
data/satellite/landsat1.png
data/scientific/microscope1.png
data/natural/forest1.png
```

1. Adding Sample Images (Quick Test)
```
You can generate valid sample images using MATLAB built-in files:

imwrite(im2uint8(mat2gray(imread('cameraman.tif'))), 'data/natural/cameraman.png');
imwrite(im2uint8(mat2gray(imread('coins.png'))), 'data/scientific/coins.png');
imwrite(im2uint8(mat2gray(imread('pout.tif'))), 'data/medical/pout.png');
imwrite(im2uint8(mat2gray(imread('saturn.png'))), 'data/satellite/saturn.png');
```
1. MATLAB Path Setup (IMPORTANT)
```
MATLAB must know all subfolders.

Option 1 (Recommended)

Open MATLAB

Set Current Folder to EnhancementCompressionProject

Right-click the folder

Select Add to Path → Selected Folders and Subfolders

Click Save
```
Option 2 (Command Line)
addpath(genpath(pwd))
savepath

## 1. How to Run the Project
```
Open MATLAB

Set Current Folder to EnhancementCompressionProject

Ensure images exist in all data/* folders

Run:

main
```
## 1. Output Files and Results
Numerical Results
```
Saved as:

results/allResults.mat

Contains:

Entropy

Autocorrelation

DCT energy

Wavelet energy

Compression ratios

Encoding times

Figures (Auto-generated)

Compression ratio boxplots

Mean compression bar charts

Pareto plots (compression vs time)
```
## 1. Statistical Analysis
```
One-way ANOVA compares compression algorithms

Correlation analysis evaluates entropy vs compression ratio

Results printed in MATLAB Command Window
```
## 1. Notes and Limitations
```
JPEG2000 lossless compression is attempted using MATLAB native support

If JPEG2000 is unavailable, results are safely set to NaN

Only lossless compression is evaluated
```
## 1. Expected Observations
```
Histogram equalization increases entropy and degrades compression

Gaussian smoothing often improves compression efficiency

JPEG2000 performs best for medical and scientific images

Natural images compress better with PNG or TIFF
```
## Author Notes

This project is designed for educational and benchmarking purposes and follows modular MATLAB coding practices suitable for beginners.


