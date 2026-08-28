#!/bin/bash
#SBATCH -c1 --mem 1G

CPUS=1

founders=founders.vcf.gz
input=br19.vcf.gz

for chr in $(cat chromosomes.txt); do

 mkdir -p ${chr}


 while IFS="" read -r LINE || [ -n "$LINE" ]; do
  inputregion=$(echo $LINE | cut -d" " -f3)
  outputregion=$(echo $LINE | cut -d" " -f4)
  echo ${inputregion}
  echo ${outputregion}

  if [ ! -f ${chr}/${outputregion}_${input}.done ]; then
   sbatch --mem 20G -c1 -p ei-medium --wrap="source glimpse-1.1.1 && GLIMPSE_phase --thread ${CPUS} --input ${input} --reference ${founders} --input-region ${inputregion} --output-region ${outputregion} --output ${chr}/${outputregion}_${input}.vcf.gz && touch ${chr}/${outputregion}_${input}.done"
  fi

 done < ${chr}_chunks.txt

done



