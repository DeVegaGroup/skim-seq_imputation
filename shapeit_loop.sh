#!/bin/bash
#SBATCH -p ei-medium -J shapeit --mem 20G -c 4
CPUS=4

myvcf=$1

export TMPDIR=$PWD
source bcftools-1.15.1_CBG
bcftools index -f ${myvcf}

for region in $(zcat ${myvcf} | fgrep -v '#' | cut -f1 | sort | uniq); do
sbatch -p ei-medium -J shapeit --mem 20G -c 1 --wrap "~/bin/phase_common_static --region ${region} -I ${myvcf} -O _shapeit5.${region}.${myvcf}.bcf" 
done

#export TMPDIR=$PWD
#source bcftools-1.15.1_CBG
#bcftools concat _shapeit5.*.${myvcf}.bcf | bcftools sort -Oz -o ${myvcf}.phased_shapeit5.vcf.gz && touch ${myvcf}.phased_shapeit5.done



