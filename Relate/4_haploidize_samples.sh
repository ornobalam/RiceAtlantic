#!/bin/bash

module load r/4.5.1


# create haploidized hap/sample files
# by randomly sampling one phased haplotype per chromosome for each individual

for chr in {1..12}
do
Rscript haploidize.R HAPS/chr${chr}
mv HAPS/chr${chr}_haploidized* HAPLOID_HAPS
cp HAPS/chr${chr}_masked.dist HAPLOID_HAPS/chr${chr}_haploidized.dist
cp ALL.poplabels HAPLOID_HAPS/chr${chr}_haploidized.poplabels

RelateFileFormats \
                 --mode GenerateSNPAnnotations \
                 --haps HAPLOID_HAPS/chr${chr}_haploidized.haps \
                 --sample HAPLOID_HAPS/chr${chr}_haploidized.sample \
                 --poplabels HAPLOID_HAPS/chr${chr}_haploidized.poplabels \
                 -o HAPLOID_HAPS/chr${chr}_haploidized


done
