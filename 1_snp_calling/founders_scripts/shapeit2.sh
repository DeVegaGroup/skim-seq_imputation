#!/bin/bash
#SBATCH -p ei-short -J phase2 -c 1 --mem 1G
myvcf=$1

/ei/software/testing/shapeit/2.20/x86_64/bin/shapeit --aligned -V ${myvcf} -O ${myvcf/.vcf.gz}.shapeit2.vcf.gz;


