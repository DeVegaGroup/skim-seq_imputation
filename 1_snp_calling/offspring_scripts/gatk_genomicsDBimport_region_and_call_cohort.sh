#!/bin/bash
#SBATCH -p ei-long #medium # partition (queue)
#SBATCH -J br19gatk
#SBATCH -c 4
#SBATCH --mem 200G # memory pool for all cores

myregion=$1
#echo ${myregion}
REF=../lpUroDecu1.fasta 

if [ ! -f gatkdb/${myregion}.db.done ]; then
if [ ! -f gatkcalls/${myregion}.vcf.done ]; then
myinput=$(find */*_${myregion}.diploid.g.vcf.gz -printf "-V %p ")
#echo ${myinput}
fi
fi

mkdir -p gatkdb

if [ ! -f gatkdb/${myregion}.db.done ]; then
		source gatk-4.4.0.0
gatk --java-options "-Xmx190G" GenomicsDBImport --genomicsdb-workspace-path gatkdb/${myregion}.db --intervals ${myregion} -R ${REF} ${myinput} && touch gatkdb/${myregion}.db.done;
fi;

mkdir -p gatkcalls

if [ ! -f gatkcalls/${myregion}.vcf.done ]; then
                source gatk-4.4.0.0
gatk --java-options "-Xmx190G" GenotypeGVCFs -V gendb://gatkdb/${myregion}.db --intervals ${myregion} -R ${REF} -O gatkcalls/${myregion}.diploid.vcf.gz && touch gatkcalls/${myregion}.vcf.done;
fi;




