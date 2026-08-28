#!/bin/bash
#SBATCH --mem 100G -c4 -p ei-medium

export TMPDIR=$PWD
source bcftools-1.15.1_CBG

bcftools concat Chromosome_*.imputed.vcf.gz |  bcftools view -i 'F_MISSING<0.01' | bcftools view -m2 -M2 -v snps | bcftools view -q 0.05:minor -Oz > all.fmissing00.bisnps.maf005.vcf.gz

bcftools index all.fmissing00.bisnps.maf005.vcf.gz


cat all.fmissing00.bisnps.maf005.vcf.gz | bcftools +prune -w 10 -n 1 -Oz -o all.fmissing00.bisnps.maf005.thin10bp.vcf.gz

bcftools index all.fmissing00.bisnps.maf005.thin10bp.vcf.gz


