#!/bin/bash
#SBATCH --mem 30G -c 1 -p ei-medium

myvcf=$1


export TMPDIR=$PWD

#remove calls with less than two reads if they are homozygous
#source bcftools-1.3.1 #only works with this version
#bcftools filter -e "FMT/DP<1" -S "." ${myvcf} | bcftools filter -e 'GT="0/0/0/0" && FMT/DP<3' -S "." - | bcftools filter -e 'GT="1/1/1/1" && FMT/DP<3' -S "." -Oz - > ${myvcf}.minFMTDP.vcf.gz 
#bcftools index ${myvcf}.minFMTDP.vcf.gz


source bcftools-1.15.1_CBG
#bcftools view ${myvcf} | bcftools filter -e "FORMAT/DP<2" -S "." | bcftools view -i 'F_MISSING<0.5' | bcftools view -i 'INFO/DP>234' | bcftools view -i 'INFO/AC>46' | bcftools view -m2 -M2 -v snps -Oz > ${myvcf}.minFMTDP2.minDP234.minAC46.biallelicSNPS.vcf.gz

bcftools view ${myvcf} | bcftools filter -e "FORMAT/DP<2" -S "." | bcftools view -v snps -M2 -m2 -Oz > ${myvcf}.minFMTDP2.SNPS.vcf.gz

bcftools index ${myvcf}.minFMTDP2.SNPS.vcf.gz


