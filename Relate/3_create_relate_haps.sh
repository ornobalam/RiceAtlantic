#!/bin/bash


module load bioinformatics/20260224

# create haps files via vcf files

dir=../4_OUTGROUP/ALLSNPS
input=Asian_Western_SNP_biallel_HT_VQSR90_het_mac_geno_imputed_header_polarized.vcf.gz

for i in {1..12}
do 
bcftools view -t $i ${dir}/${input} > VCFS/chr${i}.vcf
bgzip VCFS/chr${i}.vcf

RelateFileFormats \
                 --mode ConvertFromVcf \
                 --haps HAPS/chr${i}.haps \
                 --sample HAPS/chr${i}.sample \
                 -i VCFS/chr${i}

done

echo "completed VCF to HAPs conversion"


# create a poplabels file
# mainly cosmetic, treating everything as japonica
# split times are generated posthoc from the eventual RELATE-inferred tree sequences

sed '1,2d' HAPS/chr1.sample > ALL.poplabels

echo 'sample population group sex' > tmpALL

awk '{print $1" japonica japonica NA"}' ALL.poplabels >> tmpALL

mv tmpALL ALL.poplabels


echo "created poplabels file"

# apply genomic mask (generated with Heng Li's snpable approach), and
# generate SNP annotations
for i in {1..12}
do

RelateFileFormats \
                 --mode FilterHapsUsingMask\
                 --haps HAPS/chr${i}.haps \
                 --sample HAPS/chr${i}.sample \
                 --mask MASKS/chr${i}_mask.fa \
                 -o HAPS/chr${i}_masked

RelateFileFormats \
                 --mode GenerateSNPAnnotations \
                 --haps HAPS/chr${i}_masked.haps \
                 --sample HAPS/chr${i}.sample \
                 --poplabels ALL.poplabels \
                 -o HAPS/chr${i}_masked
done

