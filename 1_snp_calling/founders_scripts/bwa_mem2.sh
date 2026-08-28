#!/bin/bash
#SBATCH -c 16 --mem 400G -p ei-long -J bwa
#SBATCH --array=0-7 #8 founders + genome = 9

mapfile -t intervals < list.txt
SAMPLE=${intervals[${SLURM_ARRAY_TASK_ID}]}
REF=../lpUroDecu1.fasta
R1=${SAMPLE}_R1_val_1.fq.gz
R2=${SAMPLE}_R2_val_2.fq.gz
CPUS=16

source bwa-2.2.1 #bwa-0.7.17
source samtools-1.11_CBG #samtools-1.7
source gcc-6.2.0 #needed by samblaster

cat ../raw_founders/${SAMPLE}_L*_R1_val_1.fq.gz > ${R1}
cat ../raw_founders/${SAMPLE}_L*_R2_val_2.fq.gz > ${R2}

bwa-mem2.sse42 mem -t ${CPUS} -M -R "@RG\tID:${SAMPLE}\tSM:${SAMPLE}" ${REF} ${R1} ${R2} | samblaster -M | samtools view -@ ${CPUS} -b -S -h - | samtools sort -@ ${CPUS} -T ${SAMPLE}.ttmpp -o ${SAMPLE}.sort.BIS.bam


