#!/bin/bash -e
#SBATCH -p ei-medium
#SBATCH -c 1 --mem 50G -J picard 

mySAMN=$1
source jre-8u144
source picardtools-2.1.1

export TMPDIR=$PWD

if [ ! -f ${mySAMN}.mdup.bam ]; then
java -jar /ei/software/testing/picardtools/2.1.1/x86_64/bin/picard.jar \
MarkDuplicates INPUT=${mySAMN} \
VALIDATION_STRINGENCY=LENIENT \
OUTPUT=${mySAMN}.mdup.bam \
M=${mySAMN}.mdup.txt
fi

