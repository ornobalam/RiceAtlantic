#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=20:00:00
#SBATCH --mem=2GB
#SBATCH --job-name=PROC
#SBATCH --array=13

scenario=${SLURM_ARRAY_TASK_ID}


for chrom in {1..12}
do

file=./RAW/trop_temp_s${scenario}_c${chrom}.out

grep -v "Population label" ${file} | awk 'NF' > tmp_${scenario} && mv tmp_${scenario} ${file}


while IFS= read -r line
do
IND=`echo ${line} | awk '{print $1}'`
COORDS=`echo ${line} | cut -d' ' -f2-`
echo ${COORDS} | awk -v var=${chrom} '{for (i=1; i<=NF; i=i+3) print var,$i, $(i+1), $(i+2)}' |\
sed 's/ /\t/g' > LAI/${IND}_s${scenario}_c${chrom}.bed
echo ${IND}
done < ${file}

done
