#!/bin/bash
#SBATCH --mem 30G
source trim_galore-0.6.10_CBG
for i in $(cat list.txt); do trim_galore --paired ${i}_L001_R1.fastq.gz ${i}_L001_R2.fastq.gz ${i}_L002_R1.fastq.gz ${i}_L002_R2.fastq.gz ${i}_L004_R1.fastq.gz ${i}_L004_R2.fastq.gz; done;
