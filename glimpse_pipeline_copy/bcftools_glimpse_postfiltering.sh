#!/bin/bash
#SBATCH --mem 30G -c 1 -p ei-medium

myvcf=$1

source bcftools-1.15.1_CBG

export TMPDIR=$PWD


bcftools index ${myvcf}

bcftools stats -s - ${myvcf} > ${myvcf}.stats

#cat ${myvcf} | bcftools filter -e "SMPL_MAX(FORMAT/GP)<0.6" -S "." | bcftools view -Oz -o ${myvcf}.minFMTGP06.vcf.gz
#bcftools index ${myvcf}.minFMTGP06.vcf.gz
#bcftools stats ${myvcf}.minFMTGP06.vcf.gz > ${myvcf}.minFMTGP06.vcf.gz.stats


bcftools filter -e "SMPL_MAX(FORMAT/GP)<0.5" -S "." ${myvcf} | bcftools view -m2 -M2 -v snps | bcftools view -q 0.05:minor -Oz > ${myvcf}.minFMTGP05.bisnps.maf005.vcf.gz
bcftools index ${myvcf}.minFMTGP05.fmissing0.bisnps.maf005.vcf.gz
#bcftools stats -s - ${myvcf}.minFMTGP05.fmissing0.bisnps.maf005.vcf.gz >  ${myvcf}.minFMTGP05.fmissing0.bisnps.maf005.vcf.stats
 


#cat ${myvcf} | bcftools filter -e "SMPL_MAX(FORMAT/GP)<0.6" -S "." | bcftools view -i 'F_MISSING<0.2' | bcftools view -m2 -M2 -v snps | bcftools view -q 0.05:minor -Oz > ${myvcf}.minFMTGP06.fmissing020.bisnps.maf005.vcf.gz
#bcftools index ${myvcf}.minFMTGP06.fmissing020.bisnps.maf005.vcf.gz
#bcftools stats -s - ${myvcf}.minFMTGP06.fmissing020.bisnps.maf005.vcf.gz >  ${myvcf}.minFMTGP06.fmissing020.bisnps.maf005.vcf.stats 

#cat ${myvcf} | bcftools view -m2 -M2 -v snps | bcftools view -i 'F_MISSING<0.01' | bcftools view --min-ac 1 -Oz -o ${myvcf}.biallelicSNPS_nomissing.vcf.gz 
#bcftools index ${myvcf}.biallelicSNPS_nomissing.vcf.gz

#bcftools filter -e "FORMAT/DP<2" -S "."

#cat ${myvcf} | bcftools view -m2 -M2 -v snps | bcftools filter -e "FORMAT/DP<2" -S "." | bcftools view -i 'F_MISSING<0.01' | bcftools view --min-ac 1 -Oz -o ${myvcf}.biallelicSNPS_notuncall_nomissing.vcf.gz
#bcftools index ${myvcf}.biallelicSNPS_notuncall_nomissing.vcf.gz


