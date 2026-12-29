
#!/bin/bash


# 03. BASELINE ALLELE FREQUENCY ANALYSIS
# Generate allele frequency report using PLINK2
# Inspect generated frequency report



# 1: DEFINE PROJECT DIRECTORIES



PROJECT=~/variant_analysis

PLINK_DIR=${PROJECT}/processed_data/chr${CHR}/plink

RESULTS_DIR=${PROJECT}/results/chr${CHR}


# 2: GENERATE ALLELE FREQUENCY REPORT


echo "Calculating allele frequencies for chromosome ${CHR}..."

plink2 \
    --pfile "${PLINK_DIR}/chr${CHR}" \
    --freq \
    --out "${RESULTS_DIR}/chr${CHR}_baseline_frequency"



# 3: INSPECT ALLELE FREQUENCY REPORT


echo "Inspecting allele frequency report..."

ls -lh "${RESULTS_DIR}/chr${CHR}_baseline_frequency.afreq"

head "${RESULTS_DIR}/chr${CHR}_baseline_frequency.afreq"


# ------------------------------------------------------------
echo "Chromosome ${CHR} allele frequency report generated."



