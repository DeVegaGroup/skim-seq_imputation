#!/bin/bash
#SBATCH --mem 30G -c 1 -p ei-medium

myvcf=$1

source bcftools-1.15.1_CBG

export TMPDIR=$PWD


bcftools index ${myvcf}

#cat ${myvcf} | bcftools view -m2 -M2 -v snps | bcftools view -i 'F_MISSING<0.01' | bcftools view --min-ac 1 -Oz -o ${myvcf}.biallelicSNPS_nomissing.vcf.gz 
#bcftools index ${myvcf}.biallelicSNPS_nomissing.vcf.gz

#bcftools filter -e "FORMAT/DP<2" -S "."

bcftools view -m2 -M2 -v snps ${myvcf} | bcftools view -i 'F_MISSING=0' | bcftools view --min-ac 1 -Oz -o ${myvcf}.biallelicSNPS_notuncall_nomissing.vcf.gz
bcftools index ${myvcf}.biallelicSNPS_notuncall_nomissing.vcf.gz


