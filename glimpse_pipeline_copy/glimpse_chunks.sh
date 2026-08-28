#!/bin/bash
#SBATCH -c1 --mem 10G -p ei-short

founders=ref.vcf.gz
test=test.vcf.gz

source bcftools-1.15.1_CBG
bcftools index -f ${founders}
bcftools index -f ${test}

source glimpse-1.1.1
for i in $(zcat ${test} | grep -v '#' | cut -f1 | sort | uniq); do 
GLIMPSE_chunk --input ${test} --region ${i} --output ${i}_chunks.txt
done


