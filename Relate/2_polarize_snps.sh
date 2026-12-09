#!/bin/bash

module load bioinformatics/20260224

# plink loads the major allele as the A2 allele, and vcf export makes the A2 allele the reference allele

OUTG=Shuhui_BAR_19_geno.vcf.gz
TARG=Asian_Western_SNP_biallel_HT_VQSR90_het_mac_geno_imputed_header.vcf.gz
TARG_DIR=../2_SNP_PROCESSING


bcftools view -i 'MAF==0 && F_MISSING < 0.5' -o ${OUTG::-7}_filtered.vcf.gz -Oz \
${OUTG}

plink --vcf ${OUTG::-7}_filtered.vcf.gz --allow-extra-chr --make-bed --out ${OUTG::-7}_fixed

sh rename_to_numeric.sh ${OUTG::-7}_fixed.bim

awk '{print $1"\t"$4}' ${OUTG::-7}_fixed.bim > ${OUTG::-7}_fixed.regions

bcftools view -R ${OUTG::-7}_fixed.regions -Oz -o ${TARG::-7}_outgroup.vcf.gz ${TARG_DIR}/${TARG}

awk '{print $1":"$4"\t"$6}' ${OUTG::-7}_fixed.bim > ${OUTG::-7}_fixed_ancestral.txt

plink2 --vcf ${TARG::-7}_outgroup.vcf.gz --ref-allele 'force' ${OUTG::-7}_fixed_ancestral.txt 2 1 \
--allow-extra-chr --export vcf --out ${TARG::-7}_prepolarized


grep "ref-allele mismatch" ${TARG::-7}_prepolarized.log | awk '{print $7}' |\
 sed "s/[']//g" | cut -d'.' -f1,2 > ${TARG::-7}_triallelic.snps

plink2 --vcf ${TARG::-7}_prepolarized.vcf --allow-extra-chr --exclude ${TARG::-7}_triallelic.snps \
--export vcf bgz --out ${TARG::-7}_polarized

tabix -p vcf ${TARG::-7}_polarized.vcf.gz
