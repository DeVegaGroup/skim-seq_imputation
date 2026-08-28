#!/bin/bash
#SBATCH -c1 --mem 1G -p ei-short

CPUS=1

founders=ref.vcf.gz
input=test.vcf.gz

for chr in *_chunks.txt; do

 outfolder=${chr/_chunks.txt}.out
 mkdir -p ${outfolder}


 while IFS="" read -r LINE || [ -n "$LINE" ]; do
  inputregion=$(echo $LINE | cut -d" " -f3)
  outputregion=$(echo $LINE | cut -d" " -f4)
  echo ${inputregion}
  echo ${outputregion}

  if [ ! -f ${outfolder}/${outputregion}_${input}.done ]; then
   sbatch --mem 20G -c1 -p ei-medium -J glimpseP --wrap="source glimpse-1.1.1 && GLIMPSE_phase --thread ${CPUS} --input ${input} --reference ${founders} --input-region ${inputregion} --output-region ${outputregion} --output ${outfolder}/${outputregion}_${input}.vcf.gz && touch ${outfolder}/${outputregion}_${input}.done"
  fi

 done < ${chr}

done



