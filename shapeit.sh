#!/bin/bash
#SBATCH -p ei-medium -J shapeit --mem 20G -c 4
CPUS=4

myvcf=$1

ref=/hpc-home/devegaj/_rice_scratch_area/br19/bwa_founders/all_concat.diploid.all.snps_filtered.vcf.gz.reformated.vcf.gz.biallelicSNPS_notuncall_nomissing.vcf.gz

export TMPDIR=$PWD
source bcftools-1.15.1_CBG
bcftools index -f ${myvcf}
bcftools index -f $ref


for region in $(zcat ${myvcf} | fgrep -v '#' | cut -f1 | sort | uniq); do
~/bin/phase_common_static --region ${region} -I ${myvcf} -O _shapeit5.${myvcf}.${region}.bcf 
done

export TMPDIR=$PWD
source bcftools-1.15.1_CBG
bcftools concat _shapeit5.*.${myvcf}.bcf | bcftools sort -Oz -o ${myvcf}.phased_shapeit5.vcf.gz && touch ${myvcf}.phased_shapeit5.done && rm _shapeit5.${myvcf}.*.bcf



