# Format Conversion VCF to PLINK2


echo "Converting chromosome ${CHR} VCF to PLINK2 format..."

mkdir -p "$PLINK_DIR" "$RESULTS_DIR"

plink2 \
    --vcf "$VCF" \
    --make-pgen \
    --out "${PLINK_DIR}/chr${CHR}"



# 2: REVIEW BCFTOOLS BASELINE STATISTICS

echo "Reviewing BCFtools baseline statistics..."

BCF_STATS=${INSPECTION_DIR}/chr${CHR}_baseline_stats.txt

grep '^SN' "$BCF_STATS"

grep '^TSTV' "$BCF_STATS"

grep '^IDD' "$BCF_STATS"



# 3: INSPECT OUTPUT FILES

echo "Inspecting PLINK2 output..."

ls -lh "$PLINK_DIR"

head "$PLINK_DIR/chr${CHR}.pvar"

head "$PLINK_DIR/chr${CHR}.psam"



# 4: GENERATE BASELINE MISSINGNESS REPORTS


echo "Calculating sample and variant missingness..."

plink2 \
    --pfile "${PLINK_DIR}/chr${CHR}" \
    --missing \
    --out "${RESULTS_DIR}/chr${CHR}_baseline_missingness"



# 5: INSPECT GENERATED REPORTS


echo "Inspecting missingness reports..."

ls -lh "$RESULTS_DIR"

head "${RESULTS_DIR}/chr${CHR}_baseline_missingness.smiss"

head "${RESULTS_DIR}/chr${CHR}_baseline_missingness.vmiss"



# 6: SUMMARIZE SAMPLE MISSINGNESS


echo "Sample missingness summary:"

awk 'NR>1 {
    n++;
    if ($2>0) with_missing++;
    if ($4>max) max=$4;
    total+=$4
}
END {
    print "Total samples:", n;
    print "Samples with missing genotypes:", with_missing+0;
    print "Maximum sample missingness:", max;
    print "Mean sample missingness:", (n ? total/n : 0)
}' "${RESULTS_DIR}/chr${CHR}_baseline_missingness.smiss"



# 7: SUMMARIZE VARIANT MISSINGNESS


echo "Variant missingness summary:"

awk 'NR>1 {
    n++;
    if ($3>0) with_missing++;
    if ($5>max) max=$5;
    total+=$5
}
END {
    print "Total variants:", n;
    print "Variants with missing genotypes:", with_missing+0;
    print "Maximum variant missingness:", max;
    print "Mean variant missingness:", (n ? total/n : 0)
}' "${RESULTS_DIR}/chr${CHR}_baseline_missingness.vmiss"


# ------------------------------------------------------------
