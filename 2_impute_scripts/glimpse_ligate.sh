#!/bin/bash
#SBATCH -c1 --mem 30G

# $ for i in $(cat chromosomes.txt); do sbatch glimpse_ligate.sh ${i}; done

mychr=$1
find ${mychr}/*.vcf.gz > ${mychr}.list_ligate.txt

source glimpse-1.1.1
GLIMPSE_ligate --input ${mychr}.list_ligate.txt --output ${mychr}.imputed.vcf.gz --log ${mychr}.ligate.log && ${mychr}.imputed.done

