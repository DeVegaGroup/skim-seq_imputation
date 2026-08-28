#!/bin/bash
#SBATCH -c1 --mem 30G

myfile=$1

source glimpse-1.1.1
GLIMPSE_sample --input ${myfile} --solve --output ${myfile}.phased.vcf.gz


