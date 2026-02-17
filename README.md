# Content-Based Medical Image Retrieval (CBMIR) – MATLAB (Lung CT)

MATLAB implementation accompanying the paper:

- **Sneha Kugunavar, Prabhakar C. J.** “Content-Based Medical Image Retrieval Using Delaunay Triangulation Segmentation Technique”, *Journal of Information Technology Research*, 14(2), 2021.  
  DOI: https://doi.org/10.4018/JITR.2021040103

## What this repository does
Given a lung CT image, the pipeline:
1. **Pre-processes** the image (contrast enhancement + noise/artifact removal + histogram equalization).
2. **Extracts ROI (lung region)** using a Delaunay-triangulation–based segmentation module (as per the paper).
3. **Extracts features** from the segmented ROI:
   - Edge features: **EHD** (Edge Histogram Descriptor)
   - Shape features: **Geometric / invariant moments**
   - Texture features: **GLCM** (gray-level co-occurrence matrix) properties
4. Performs **content-based image retrieval** by comparing the query feature vector to a database using **Euclidean distance**.

## Code map (key files)
- `maingui.m` – GUI entry point (load query image, run pipeline, retrieve similar images).
- `traindb.m` – Offline indexing: build feature database from a folder of CT images.
- `FDSROI.m` – ROI extraction wrapper.
- `DSNew.m` – DT-based segmentation module.
- `ehd.m` – Edge Histogram Descriptor (EHD) features.
- `geo_moments.m`, `centerOfMass.m`, `central_moments.m` – Shape moments features + helpers.
- `texturefr.m` – Texture features from GLCM (+ basic intensity stats).

## Pre-processing steps (from the paper)
The pre-processing stage is designed to improve contrast and suppress noise/artifacts before segmentation:

1. **Contrast enhancement** by adjusting intensity values so that information is saturated in high/low intensity ranges (highlights core structures).
2. **Noise/artifact removal** using **2-D median filtering** with a **[3×3] neighborhood** mask.
3. **Histogram equalization** on the grayscale image to highlight borders and improve visibility for subsequent processing.

## Datasets used in the paper (benchmarks)
The experiments in the paper report results on two benchmark lung CT datasets:

### 1) Emphysema-CT database (Sørensen et al.)
- Contains CT images labeled into emphysema patterns: **PLE/PSE/CLE** and **Normal tissue (NT)**.
- In the paper’s evaluation: **20 samples per class** for training and **5 samples per class** as query images.

Dataset page (public host):
- https://lauge-soerensen.github.io/emphysema-database/

Related dataset record:
- https://researchprofiles.ku.dk/en/datasets/computed-tomography-emphysema-database/

### 2) LISS database of CISLs (Han et al.)
- “LISS” = *Lung CT Imaging Signs* database.
- Publicly available database containing CT imaging signs of lung diseases (“CISLs”).
- The paper uses **9 CISL classes** and follows the configuration in Table 2 (NoS/NoP/NoQ).

Primary publication (PubMed):
- https://pubmed.ncbi.nlm.nih.gov/25330480/

Common download link referenced by derivative sources:
- http://isc.cs.bit.edu.cn/MLMR/LISS.html 

## How to run
### Option A — GUI (recommended)
1. Open MATLAB and set the current folder to the repo root.
2. Run:
   ```matlab
   maingui
   ```
3. Use the GUI to select a `.dcm` file and run ROI/feature extraction/retrieval.

### Option B — Build the feature database
To index a dataset folder into a feature database:
```matlab
traindb
```
This will generate a `.mat` file (feature database) that the GUI can load for retrieval.

## Notes for reproducibility
- Requires MATLAB + Image Processing Toolbox (for typical DICOM/image ops).
- If you publish results derived from restricted medical data, ensure you have redistribution rights for any data or derived feature files you upload.

## Citation
If you use this code, cite the paper:

```bibtex
@article{Kugunavar2021CBMIR,
  title   = {Content-Based Medical Image Retrieval Using Delaunay Triangulation Segmentation Technique},
  author  = {Kugunavar, Sneha and Prabhakar, C. J.},
  journal = {Journal of Information Technology Research},
  year    = {2021},
  doi     = {10.4018/JITR.2021040103}
}
```
