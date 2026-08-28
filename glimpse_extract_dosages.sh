

 $ cat all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.thin10.newnames.onlyphenotyped.vcf.gz |  bcftools query -f '%CHROM\t%POS[\t%DS]\n' | sed 's/\t/_/1' > all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.thin10.newnames.onlyphenotyped.dosagesDS.txt



 $ bcftools query -l all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.thin10.newnames.onlyphenotyped.vcf.gz > all.imputed.vcf.gz.minFMTGP05.fmissing020.bisnps.maf005.thin10.newnames.onlyphenotyped.LIST_OF_SAMPLES.txt




