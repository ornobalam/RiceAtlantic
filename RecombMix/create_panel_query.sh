#!/bin/bash
#
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=12:00:00
#SBATCH --mem=2GB
#SBATCH --job-name=LAIP2


source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate simulation-tools

input=Asian_Western_SNP_biallel_HT_VQSR90_het_mac_geno_imputed_header_masked.vcf.gz

for i in {1..12};
do

bcftools view -S NEAsia_Eur_EA-SA_WAfr-2.txt -O z -t $i -o PANELS/trop_temp_13_${i}.vcf.gz ${input}



for s in 13;
do
bcftools view -S query_s${s}.txt -O z -t $i -o PANELS/query_s${s}_${i}.vcf.gz ${input}
done

done
