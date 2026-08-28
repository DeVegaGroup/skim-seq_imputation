#!/bin/bash
#SBATCH --mem 10G -c1 -p ei-medium

mychr=$1
export TMPDIR=$PWD
source bcftools-1.15.1_CBG

#bcftools concat ${mychr}:*diploid.vcf.gz.snps_filtered.vcf.gz.minFMTDP2.SNPS.vcf.gz | \
#bcftools sort -m 70G -Oz -o ../${mychr}.diploid.vcf.gz.snps_filtered.vcf.gz.minFMTDP2.SNPS.vcf.gz

bcftools concat Chromosome_*.diploid.vcf.gz.snps_filtered.vcf.gz.minFMTDP2.SNPS.vcf.gz | \
bcftools sort -m 7G -Oz -o all.diploid.vcf.gz.snps_filtered.vcf.gz.minFMTDP2.SNPS.vcf.gz



