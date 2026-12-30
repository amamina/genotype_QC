
#!/bin/bash

# 05. HARDY-WEINBERG EQUILIBRIUM (HWE) ANALYSIS
# Tool: PLINK2
# Evaluate Hardy-Weinberg equilibrium using an exact test
# with mid-p adjustment for each autosomal variant.
#
# Note:
# This is a baseline exploratory analysis.
# No variants are excluded at this stage.


set -euo pipefail

# 1. DEFINE PROJECT PATHS

PROJECT="$HOME/variant_analysis"
CHR=1 # lets say chr 1 in our analysis (depends upon your choice of Chr)

PLINK_PREFIX="$PROJECT/processed_data/chr${CHR}/plink/chr${CHR}"
RESULTS_DIR="$PROJECT/results/chr${CHR}"

mkdir -p "$RESULTS_DIR"

# 2. CHECK PLINK2 AVAILABILITY

if ! command -v plink2 >/dev/null 2>&1; then
    echo "ERROR: PLINK2 is not accessible."
    exit 1
fi

# 3. CHECK INPUT FILES

for EXT in pgen pvar psam; do
    if [[ ! -f "${PLINK_PREFIX}.${EXT}" ]]; then
        echo "ERROR: Missing input file: ${PLINK_PREFIX}.${EXT}"
        exit 1
    fi
done

echo "Input dataset verified."
echo "Chromosome: ${CHR}"

# 4. RUN HARDY-WEINBERG EQUILIBRIUM ANALYSIS

plink2 \
    --pfile "$PLINK_PREFIX" \
    --hardy midp \
    --out "$RESULTS_DIR/chr${CHR}_baseline_hwe"

# 5. VERIFY OUTPUT

HWE_REPORT="$RESULTS_DIR/chr${CHR}_baseline_hwe.hardy"

if [[ ! -s "$HWE_REPORT" ]]; then
    echo "ERROR: HWE report was not generated."
    exit 1
fi

echo "HWE analysis completed successfully."

# 6. DISPLAY OUTPUT INFORMATION

echo "HWE report:"
ls -lh "$HWE_REPORT"

echo "First 10 lines of HWE report:"
head -n 10 "$HWE_REPORT"

# 7. COMPLETION MESSAGE

echo "============================================================"
echo "HWE analysis completed for chromosome ${CHR}."
echo "Results saved in: ${RESULTS_DIR}"
echo "No variants were filtered or removed."
echo "============================================================"
