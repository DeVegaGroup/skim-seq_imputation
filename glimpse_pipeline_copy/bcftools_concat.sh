#!/bin/bash
#SBATCH --mem 100G -c4 -p ei-medium

export TMPDIR=$PWD
source bcftools-1.15.1_CBG

bcftools concat *.out/*_test.vcf.gz.vcf.gz | \
bcftools sort -m 70G -Oz -o all.snpsandindels_filtered.vcf.gz.biallelic_MAF05_MAXMISS050_thin50bp.vcf.gz


#bcftools concat all.indels_filtered.vcf.gz.biallelic_MAF01_MAXMISS050.vcf.gz all.snps_filtered.vcf.gz.biallelic_MAF01_MAXMISS050.vcf.gz | \
#bcftools sort -m 70G | \
#bcftools +prune -w 10 -n 1 -Oz -o all.snpsandindels_filtered.vcf.gz.biallelic_MAF01_MAXMISS050_thin10bp.vcf.gz

#bcftools concat all.indels_filtered.vcf.gz.biallelic_MAF01_MAXMISS050.vcf.gz all.snps_filtered.vcf.gz.biallelic_MAF01_MAXMISS050.vcf.gz | \
#bcftools sort -m 70G | \
#bcftools +prune -w 50 -n 1 -Oz -o all.snpsandindels_filtered.vcf.gz.biallelic_MAF01_MAXMISS050_thin50bp.vcf.gz





