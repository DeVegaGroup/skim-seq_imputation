#!/bin/bash
#SBATCH -c1 --mem 1G -p ei-medium

#~/_rice_scratch_area/br19/lpUroDecu1.fasta.10Mbwindows.picard.intervals

for i in $(cat ~/_rice_scratch_area/br19/lpUroDecu1.fasta.10Mbwindows.picard.intervals); do sbatch gatk_genomicsDBimport_region_and_call_cohort.sh ${i} && sleep 1; done

