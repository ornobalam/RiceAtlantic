#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=3:00:00
#SBATCH --mem=2GB
#SBATCH --job-name=PROC
#SBATCH --array=13

scenario=${SLURM_ARRAY_TASK_ID}

module load bioinformatics/20260224

for chrom in {1..12}
do

while IFS= read -r line
do

props=`awk '{print $0"\t"$3-$2}' LAI/${line}_s${scenario}_c${chrom}.bed | sort -k4,4n |\
bedtools groupby  -g 4 -c 5 -o sum |  cat - s${scenario}_fill.txt |\
awk '{ sum[$1] += $2 } END { for (item in sum) { print item, sum[item] } }' |\
sort -k1,1n | rs -T | tail -n 1`

echo ${line} ${props} >>  PROPORTIONS/s${scenario}_c${chrom}.txt

done < query_haplotypes_s${scenario}.txt


done
