#!/bin/bash

module load bioinformatics/20260224

#cat FD_LAI.bed unmappable_Shuhui.bed | sortBed | mergeBed > admix_mask.bed

bedtools maskfasta -fi R498.fasta \
-bed admix_mask.bed -fo R498_masked.fasta

sed -i 's/[ATGCatgc]/P/g' R498_masked.fasta

awk '/^>/ {out = "chr" substr($1, 2) "_admixmask.fasta"; print > out} !/^>/ {print >> out}' R498_masked.fasta
