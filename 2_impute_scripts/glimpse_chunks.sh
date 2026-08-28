#!/bin/bash
#SBATCH -c1 --mem 10G

founders=founders.vcf.gz
test=br19.vcf.gz


source glimpse-1.1.1
for i in $(cat chromosomes.txt); do 
GLIMPSE_chunk --input ${test} --region ${i} --window-size 2000000 --buffer-size 200000 --output ${i}_chunks.txt
done

