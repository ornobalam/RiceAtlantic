#!/bin/bash

module load bioinformatics/20260224


for i in 0 9
do

awk '{print $2"\t"$2"\t"$1}' K16_subset_split/anno_K16_outgroup_subset_s${i}.txt |\
awk '$3!="NA"' > pop_clust_K16_s${i}.txt


plink --bfile Shuhui_JAP_BARTHII_LDpruned_filtered --mac 1  \
--geno 0.05 --allow-extra-chr  --keep pop_clust_K16_s${i}.txt \
--make-bed --out K16_JAP_BARTHII_LDpruned_s${i}

plink --bfile K16_JAP_BARTHII_LDpruned_s${i} --freq  \
--allow-extra-chr  --within pop_clust_K16_s${i}.txt \
--out K16_JAP_BARTHII_LDpruned_s${i}

gzip K16_JAP_BARTHII_LDpruned_s${i}.frq.strat

# conversion script from https://bitbucket.org/nygcresearch/treemix/downloads/
./plink2treemix.py K16_JAP_BARTHII_LDpruned_s${i}.frq.strat.gz K16_JAP_BARTHII_LDpruned_s${i}.frq.trm.gz

zcat K16_JAP_BARTHII_LDpruned_s${i}.frq.trm.gz | sed "s/['b]//g" | sed "s/Boma/Bomba/g" | gzip -c >  temp_K16_s${i}.gz

mv temp_K16_s${i}.gz K16_JAP_BARTHII_LDpruned_s${i}.frq.trm.gz
done
