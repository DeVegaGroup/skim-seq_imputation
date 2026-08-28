#!/bin/bash
#SBATCH -p ei-long  # partition (queue)
#SBATCH -J brgatk
#SBATCH -c 8
#SBATCH --mem 100G # memory pool for all cores
#SBATCH --array=0-7 #364 #365 

CPUS=8
#mybam=$1
REF=../lpUroDecu1.fasta 
REGIONS=../lpUroDecu1.fasta.10Mbwindows.picard.intervals #gatk recognises the extension and assumes base-0 

mapfile -t sample < list.txt #sammplenames.txt 

mysample=${sample[${SLURM_ARRAY_TASK_ID}]}


#echo ${mysample}
#105BR19X1768.sort.bam.mdup.bam
#myinput=$(find ${mysample}.sort.bam.mdup.bam -printf "-I %p ")
#echo ${myinput}


mkdir -p ${mysample}_vcfs

for region in $(shuf ${REGIONS}); do
if [ ! -f ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.blocker ]; then
if [ ! -f ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.done ]; then
touch ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.blocker
source gatk-4.4.0.0 && gatk --java-options "-Xmx85G" HaplotypeCaller --native-pair-hmm-threads ${CPUS} -I ${mysample}.sort.BIS.bam -L "${region}" -R ${REF} -ERC GVCF -ploidy 2 -O ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.gz && touch ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.done
rm ${mysample}_vcfs/${mysample}_${region}.diploid.g.vcf.blocker
fi
fi
done



