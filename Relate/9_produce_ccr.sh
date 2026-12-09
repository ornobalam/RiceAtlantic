#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=32:00:00
#SBATCH --mem=30GB
#SBATCH --job-name=extract
#SBATCH --array=1-12

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate simulation-tools

chr=${SLURM_ARRAY_TASK_ID}

for i in {1..7}
do
python3 produce_ccr.py ${chr} ${i}
done
