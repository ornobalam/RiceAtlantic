#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=10
#SBATCH --time=20:00:00
#SBATCH --mem=10GB
#SBATCH --job-name=LAI
#SBATCH --array=13

scenario=${SLURM_ARRAY_TASK_ID}

panel=`head -n ${scenario} scenarios.txt | tail -n 1`

for chrom in {1..12}
do
RecombMix_v0.7 \
-p ./PANELS/trop_temp_${scenario}_${chrom}.vcf.gz \
-q ./PANELS/query_s${scenario}_${chrom}.vcf.gz \
-a ./${panel} \
-g ./UNIFORM/chr${chrom}.hapmap \
-i ./RAW/trop_temp_s${scenario}_c${chrom}.out \
-t 10
done
