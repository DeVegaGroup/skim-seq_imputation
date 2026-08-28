#!/bin/bash
#SBATCH -c1 --mem 1G -p ei-short
input=$1
source bcftools-1.15.1_CBG
bcftools query -f '%CHROM\t%POS[\t%DS]\n' ${input} | sed 's/\t/_/1' > ${input}.dosages.txt
