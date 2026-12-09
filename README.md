Code used for analysis in:
Alam O, Sabbir G, Ferrand S, Fuller DQ, Purugganan MD. **Genomic history of the globalization of japonica rice: movement into the Atlantic world.** 2026.

## 1. System Requirements

* **Operating System:** Linux (tested on HPC cluster running SLURM) or macOS for downstream R/Jupyter notebooks.
* **Hardware:** Standard desktop/laptop (8–16 GB RAM) for running R Markdown and Jupyter notebooks; HPC environment with SLURM scheduler for full-genome analyses.
* **Core Software & Versions:**
  * **R:** `v4.3.1`
    * **R Packages:** `cluster`, `BITE`, `admixtools` (v2), `PAMSil` (`discretize`), `tidyverse`, `ggplot2`
  * **Python:** `v3.x` with Jupyter (`tskit`, `numpy`, `pandas`, `matplotlib`, `scipy`)
  * **Population Genomics, Phasing & Demographic Inference Tools:**
    * `RELATE v1.2.2` (including `RelateFileFormats` and `EstimateEffectivePopulationSize.sh`)
    * `TreeMix v1.13`
    * `BEAGLE v5.0`
    * `vcftools v1.6`
    * `ADMIXTURE v1.4.0`
    * `Recomb-Mix v0.7`
    * `PLINKv1.9.0-b.8`
    * `seqbility` / `SNPable`

---

## 2. Installation Guide

1. Clone this repository:
   ```bash
   git clone https://github.com
   cd RiceAtlantic
   ```
2. Install required R packages in an R `v4.3.1` session:
   ```r
   install.packages(c("cluster", "tidyverse", "ggplot2", "devtools"))
   # Install BITE, admixtools (v2), and PAMSil per their documentation
   ```
3. Install Python dependencies (`tskit`, `numpy`, `pandas`, `matplotlib`, `scipy`, `jupyter`) via `pip` or `conda`.
4. Ensure external command-line tools (`RELATE v1.2.2`, `TreeMix v1.13`, `ADMIXTURE`, `Recomb-Mix`, `BEAGLE v5.0`, `vcftools v1.6`, `PLINK`) are available in your system `$PATH`.
5. **Typical install time:** ~5–10 minutes on a standard desktop computer (excluding HPC alignment/ARG dependencies).

---

## 3. Demo

A lightweight dataset is included for plotting relative cross-coalescence decay and estimating split time for a single pair of populations. Run using demo_cross_coalescence.ipynb

(Need to add)


---

## 4. Instructions for Use

### Full Pipeline Execution
**Cluster pipelines (`RecombMix/`, `Relate/`, `TreeMix/`):** All shell scripts are formatted for SLURM (`#SBATCH`) and assume clean output directories prior to execution. Update the file paths inside the scripts to point to your imputed/polarized VCFs, reference genome masks, and output directories before submitting jobs.


## Overview

Folders contain scripts for running and processing each respective tool. The notebooks are (presented roughly in the order in which they are executed):

1. **Population structure analyses** (`westwardExpansion_popStructure.Rmd`)
   Plots discretization, ADMIXTURE, and hierarchical clustering results.

2. **Sampling and summary** (`sampling_and_summary.ipynb`)
   Plots global sampling density and summary statistics (nucleotide diversity and $F_{ST}$) for $K_d = 16$ subpopulations.

3. **Local ancestry analysis** (`westwardExpansion_LAI_visualization.Rmd`)
   Filters admixed individuals in Eur subclades and plots local ancestry results in Eur and related populations.

4. **TreeMix and *f*-statistics** (`westwardExpansion_popHistories.Rmd`)
   Evaluates and plots TreeMix pipeline results; calculates and plots various *f*-statistics.

5. **Split time estimation** (`cross_coalescence_analyses.ipynb`)
   Calculates cross-coalescence-based split times and plots the rCCR decay curves in the paper.

6. **ARG validation** (`ARG_validation.ipynb`)
   Compares expected statistics from the Relate-inferred ARG to those calculated from empirical data to evaluate the fit of the reconstructed ARG.
   
---



