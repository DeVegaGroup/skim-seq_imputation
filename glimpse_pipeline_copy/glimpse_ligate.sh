#!/bin/bash
#SBATCH -c1 --mem 30G -p ei-medium -J glimpseL

# $ for i in $(cat chromosomes.txt); do sbatch glimpse_ligate.sh ${i}; done

#mychr=$1
for i in *_chunks.txt; do
mychr=${i/_chunks.txt}

find ${mychr}.out/*.vcf.gz > ${mychr}.list_ligate.txt

source glimpse-1.1.1
GLIMPSE_ligate --input ${mychr}.list_ligate.txt --output ${mychr}.imputed.vcf.gz --log ${mychr}.ligate.log && touch ${mychr}.imputed.done

done

