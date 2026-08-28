#!/bin/bash
#SBATCH --mem 100G -c4 -p ei-medium

export TMPDIR=$PWD
source bcftools-1.15.1_CBG

#bcftools concat Chromosome_*.diploid.vcf.gz.snps_filtered.vcf.gz.biallelicSNPS_notuncall_nomissing.vcf.gz | \
#bcftools sort -m 70G -Oz -o all_Chromosomes.diploid.vcf.gz.snps_filtered.vcf.gz.biallelicSNPS_notuncall_nomissing.vcf.gz

bcftools concat Chromosome_*.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.vcf.gz |\
bcftools sort -m 70G -Oz -o all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.vcf.gz





