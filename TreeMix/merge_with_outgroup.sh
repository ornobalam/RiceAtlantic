#!/bin/bash

module load bioinformatics/20260224

# this is performed for snps after minor allele frequency and linkage disequilibrium filtering

plink --vcf Shuhui_BAR_19_subset.vcf.gz --set-missing-var-ids @:# --allow-extra-chr --biallelic-only strict \
--keep-allele-order --double-id --make-bed --out Shuhui_BAR_19_subset

sh rename_to_numeric.sh Shuhui_BAR_19_subset.bim

plink --bfile Shuhui_BAR_19_subset --geno 0.5 --allow-extra-chr --make-bed \
--keep-allele-order --out Shuhui_BAR_19_geno0.5




plink --bfile ../2_SNP_PROCESSING/Asian_Western_SNP_biallel_HT_VQSR90_het_mac_geno_maf_10kb_50 \
--bmerge Shuhui_BAR_19_geno0.5.bed Shuhui_BAR_19_geno0.5.bim Shuhui_BAR_19_geno0.5.fam \
--allow-extra-chr --keep-allele-order --make-bed --out Shuhui_JAP_BARTHII_LDpruned

# there will be mismatches on first attempt above

awk '{print $2}' Shuhui_BAR_19_geno0.5.bim > JAP_BAR_LDpruned_snps.txt

plink --bfile ../2_SNP_PROCESSING/Asian_Western_SNP_biallel_HT_VQSR90_het_mac_geno_maf_10kb_50 \
--extract JAP_BAR_LDpruned_snps.txt \
--exclude Shuhui_JAP_BARTHII_LDpruned-merge.missnp --allow-extra-chr --keep-allele-order \
--make-bed --out JAP_merge

plink --bfile Shuhui_BAR_19_geno0.5 \
--exclude Shuhui_JAP_BARTHII_LDpruned-merge.missnp --allow-extra-chr --keep-allele-order \
--make-bed --out BARTHII_merge


# create final matched set
plink --bfile JAP_merge --bmerge BARTHII_merge.bed \
BARTHII_merge.bim BARTHII_merge.fam --allow-extra-chr --keep-allele-order \
--make-bed --out Shuhui_JAP_BARTHII_LDpruned_filtered
