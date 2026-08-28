#!/bin/bash
#SBATCH -p ei-long # partition (queue)
#SBATCH -J brgatk
#SBATCH -c 1
#SBATCH --mem 100G # memory pool for all cores
#SBATCH --array=0-58 #1-56 #372 #365+8 downsampled founders 

CPUS=1
#mybam=$1
REF=../lpUroDecu1.fasta 
REGIONS=../lpUroDecu1.fasta.10Mbwindows.picard.intervals 

mapfile -t sample < to_repeat.txt #sammplenames.txt
mysample=${sample[${SLURM_ARRAY_TASK_ID}]}

###mysample=147BR19X2777

echo ${mysample}
#105BR19X1768.sort.bam.mdup.bam
#myinput=$(find ${mysample}.sort.bam.mdup.bam -printf "-I %p ")
#echo ${myinput}


mkdir -p ${mysample}_vcfs

for region in $(shuf ${REGIONS}); do
if [ ! -f ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.done ]; then
source gatk-4.4.0.0 && gatk --java-options "-Xmx85G" HaplotypeCaller --native-pair-hmm-threads ${CPUS} -I ${mysample}.sort.bam -L "${region}" -R ${REF} -ERC GVCF -ploidy 2 -O ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.gz && touch ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.done
fi
done



