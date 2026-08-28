sbatch --mem 10G --wrap="bcftools +prune -w 10 -n 1 -Oz -o all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.thin10.vcf.gz all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.vcf.gz"

