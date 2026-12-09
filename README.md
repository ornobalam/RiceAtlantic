Code used for analysis in:
Alam O, Sabbir G, Ferrand S, Fuller DQ, Purugganan MD. **Genomic history of the globalization of japonica rice: movement into the Atlantic world.** 2026.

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

Shell pipelines are formatted for SLURM (`#SBATCH`) and assume clean output directories prior to execution.
