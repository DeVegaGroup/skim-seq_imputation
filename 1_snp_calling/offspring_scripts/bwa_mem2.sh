#!/bin/bash
#SBATCH -c4 --mem 25G -J bwa
#SBATCH --array=0-58 #364  #365

mapfile -t intervals < to_repeat.txt #list.txt
SAMPLE=${intervals[${SLURM_ARRAY_TASK_ID}]}
#SAMPLE=147BR19X2777
REF=../lpUroDecu1.fasta
R1=../raw_br19/${SAMPLE}_R1_val_1.fq.gz
R2=../raw_br19/${SAMPLE}_R2_val_2.fq.gz
CPUS=4

#source bwa-0.7.17
source bwa-2.2.1
source samtools-1.11_CBG #samtools-1.7
source gcc-6.2.0
if [ ! -f ${SAMPLE}.sort.bam.done ]; then
bwa-mem2.sse42 mem -t ${CPUS} -M -R "@RG\tID:${SAMPLE}\tSM:${SAMPLE}" ${REF} ${R1} ${R2} | samblaster -M | samtools view -@ ${CPUS} -b -S -h - | samtools sort -@ ${CPUS} -T ${SAMPLE}.tmp -o ${SAMPLE}.sort.bam && touch ${SAMPLE}.sort.bam.done
fi


