#!/bin/bash
#SBATCH -p ei-medium # partition (queue)
#SBATCH -J hardfilter
#SBATCH -c 4
#SBATCH --mem 10G

#gatk runs with four cpus by default

source jdk-9.0.4.11_CBG
source gatk4-4.2.6.0_CBG

myvcf=$1

gatk IndexFeatureFile -I ${myvcf}

if [ ! -f ${myvcf}.snps.vcf.gz.tbi ]; then
gatk SelectVariants -V ${myvcf} -select-type SNP -O ${myvcf}.snps.vcf.gz;
fi;

if [ ! -f ${myvcf}.snps_filter_annot.vcf.gz.tbi ]; then
gatk VariantFiltration -V ${myvcf}.snps.vcf.gz \
-filter "QD < 2.0" --filter-name "QD2" -filter "QUAL < 30.0" --filter-name "QUAL30" -filter "SOR > 3.0" --filter-name "SOR3" -filter "FS > 60.0" --filter-name "FS60" -filter "MQ < 40.0" --filter-name "MQ40" -filter "MQRankSum < -12.5" --filter-name "MQRankSum-12.5" -filter "ReadPosRankSum < -8.0" --filter-name "ReadPosRankSum-8" \
    -O ${myvcf}.snps_filter_annot.vcf.gz
fi;


if [ ! -f ${myvcf}.snps_filtered.vcf.gz.tbi ]; then
gatk SelectVariants -V ${myvcf}.snps_filter_annot.vcf.gz --exclude-filtered  -O ${myvcf}.snps_filtered.vcf.gz
fi;

if [ ! -f ${myvcf}.indels.vcf.gz.tbi ]; then
gatk SelectVariants -V ${myvcf} \
    -select-type INDEL \
    -O ${myvcf}.indels.vcf.gz
fi;


if [ ! -f ${myvcf}.indels_filter_annot.vcf.gz.tbi ]; then
gatk VariantFiltration -V ${myvcf}.indels.vcf.gz -filter "QD < 2.0" --filter-name "QD2" \
    -filter "QUAL < 30.0" --filter-name "QUAL30" \
    -filter "FS > 200.0" --filter-name "FS200" \
    -O ${myvcf}.indels_filter_annot.vcf.gz
fi;

if [ ! -f ${myvcf}.indels_filtered.vcf.gz.tbi ]; then
gatk SelectVariants \
        -V ${myvcf}.indels_filter_annot.vcf.gz --exclude-filtered \
        -O ${myvcf}.indels_filtered.vcf.gz
fi;



