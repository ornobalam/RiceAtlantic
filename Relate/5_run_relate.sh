#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=20
#SBATCH --time=6:00:00
#SBATCH --mem=50GB
#SBATCH --job-name=relate
#SBATCH --array=1-12


popsize=`grep ALL Ne_ALL.txt | awk '{print $2}'`
mutrate=5.44e-9
mutsource=GAUT
recomb=UNIFORM

echo $popsize

i=${SLURM_ARRAY_TASK_ID}

Relate \
        --mode All \
        --haps HAPLOID_HAPS/chr${i}_haploidized.haps \
        --sample HAPLOID_HAPS/chr${i}_haploidized.sample   \
        --map UNIFORM/chr${i}.map \
        --dist HAPLOID_HAPS/chr${i}_haploidized.dist \
        -m ${mutrate} \
        -N ${popsize} \
        --sample_ages ALL_haploidized_sample_ages.txt \
        -o Westward_${mutsource}_${recomb}_haploidized_chr${i} \
        --memory 20

mv Westward_${mutsource}_${recomb}_haploidized_chr${i}.* STEP1
