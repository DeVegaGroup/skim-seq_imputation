#!/bin/bash
#SBATCH -c1 --mem 30G

mychr=$1
find ${mychr}/*.vcf.gz > ${mychr}.list_ligate.txt

source glimpse-1.1.1
GLIMPSE_ligate --input ${mychr}.list_ligate.txt --output ${mychr}.imputed.vcf.gz --log ${mychr}.ligate.log && ${mychr}.imputed.done

