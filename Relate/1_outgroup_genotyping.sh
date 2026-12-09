#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=20:00:00
#SBATCH --mem=20GB
#SBATCH --job-name=geno

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate popgen

gatk GenotypeGVCFs \
        -V ../Shuhui_BAR_19.g.vcf.gz \
	-R ../../SHUHUI_2/GCA_002151415.1_R498.Genome.version1_genomic.fa \
        -O Shuhui_BAR_19_geno.vcf.gz \
	-L geno_contig.bed \
	-all-sites
