
#!/bin/bash

# 01. DATA INSPECTION
# Project: 1000 Genomes Phase 3 Genotype QC
# Reference genome: GRCh37 / b37
# Purpose: Inspect chromosome-specific VCF data
# ------------------------------------------------------------




# 1. SELECT CHROMOSOME


CHR=$1

if [[ ! "$CHR" =~ ^([1-9]|1[0-9]|2[0-2])$ ]]; then
    echo "Usage: bash 03_data_inspection.sh [1-22]"
    exit 1
fi



# 2. Define project directories


mkdir -p ~/variant_analysis/raw_data

mkdir -p ~/variant_analysis/processed_data/chr${CHR}/inspection

mkdir -p ~/variant_analysis/results/chr${CHR}



# 3. Download chr VCF


wget -c \
https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/release/20130502/ALL.chr${CHR}.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz \
-P ~/variant_analysis/raw_data/



# 4. Define Input VCF

VCF=~/variant_analysis/raw_data/ALL.chr${CHR}.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz



# 5. Check data


gzip -t "$VCF"

echo "VCF integrity check completed."



# 6. INDEX VCF


bcftools index -t -f "$VCF"



# 7. Inspect VCF file


ls -lh "$VCF" "$VCF.tbi"

# Inspect header
bcftools view -h "$VCF" | head -30

# Inspect first five variant records
bcftools view -H "$VCF" | head -5



# 8. Count Samples


bcftools query -l "$VCF" | wc -l



# 9. Count Variants

bcftools index -n "$VCF"




# 10. EXTRACT SUMMARY STATISTICS

grep '^SN' \
~/variant_analysis/processed_data/chr${CHR}/inspection/chr${CHR}_baseline_stats.txt



# 11. INSPECT TRANSITION/TRANSVERSION STATISTICS

grep '^TSTV' \
~/variant_analysis/processed_data/chr${CHR}/inspection/chr${CHR}_baseline_stats.txt



# 12. INSPECT INDEL STATISTICS

grep '^IDD' \
~/variant_analysis/processed_data/chr${CHR}/inspection/chr${CHR}_baseline_stats.txt



# 13. GENERATE VCF STATISTICAL SUMMARY


bcftools stats "$VCF" \
> ~/variant_analysis/processed_data/chr${CHR}/inspection/chr${CHR}_stats.txt


# ------------------------------------------------------------

echo "Chromosome ${CHR} data inspection."





