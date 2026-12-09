#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=10
#SBATCH --time=47:00:00
#SBATCH --mem=6GB
#SBATCH --job-name=treemix
#SBATCH --array=2-6

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate popgen

module load parallel/20250822

i=0
# run this for i=9 for scenario 9
# Step scripts from https://github.com/carolindahms/TreeMix

m=${SLURM_ARRAY_TASK_ID}

sh Step3_TreeMix.sh \
../../K16_JAP_BARTHII_LDpruned_s${i}.frq.trm.gz \
10 \
10 \
Barthii \
100 \
${m} \
s${i}_m${m} \
30 \
K16_JAP_BARTHII_LDpruned_s${i}_constree.newick \
consense
