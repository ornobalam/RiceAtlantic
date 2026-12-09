#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=12:00:00
#SBATCH --mem=25GB
#SBATCH --job-name=extract
#SBATCH --array=1-14

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate simulation-tools

pair=`head -n ${SLURM_ARRAY_TASK_ID} all_pairs.txt | tail -n 1`

python3 generate_bootstraps.py ${pair}
