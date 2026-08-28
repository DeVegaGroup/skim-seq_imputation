#!/bin/bash
#SBATCH --mem 30G -c 1 -p ei-medium

myvcf=$1

source bcftools-1.15.1_CBG

export TMPDIR=$PWD



cat ${myvcf} | bcftools view -m2 -M2 -v snps | bcftools view --min-ac 2:minor -Oz -o ${myvcf}.biallelicSNPS_mac2.vcf.gz 



