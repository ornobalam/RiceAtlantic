#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=10:00:00
#SBATCH --mem=16GB
#SBATCH --job-name=convert
#SBATCH --array=1-12

i=${SLURM_ARRAY_TASK_ID}


./RELATE_SOFTWARE/bin/RelateFileFormats \
  --mode ConvertToTreeSequence \
  -i STEP2/Westward_popsize_GAUT_UNIFORM_iter10_thresh0_hap_haploidized_chr${i} \
  -o TS/chr${i}_relate
