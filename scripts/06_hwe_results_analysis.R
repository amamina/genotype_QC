```r

# 06. HARDY-WEINBERG EQUILIBRIUM (HWE) RESULTS ANALYSIS

# Import PLINK2 HWE results.
# Validate and summarize HWE p-values.
# Identify variants deviating from HWE.
# Generate visualizations.
# Export summary tables.
#
# Input:
#   results/chrN/chrN_baseline_hwe.hardy
#
# Output:
#   results/chrN/chrN_hwe_summary.tsv
#   results/chrN/chrN_hwe_significant_variants.tsv
#   results/chrN/chrN_hwe_pvalue_distribution.png
#   results/chrN/chrN_hwe_deviation_plot.png
#
# Note:
#   The HWE statistical test is performed by PLINK2.
#   This R script analyzes the resulting report.



# 1. SELECT CHROMOSOME

CHR <- 1

# Change this value to analyze another chromosome.
# Example: CHR <- 2, CHR <- 3, etc.


# 2. SET PROJECT DIRECTORIES


# Open the project folder as the RStudio working directory.
# Do not insert a personal computer-specific file path here.

project_dir <- getwd()

results_dir <- file.path(
  project_dir,
  "results",
  paste0("chr", CHR)
)

input_file <- file.path(
  results_dir,
  paste0("chr", CHR, "_baseline_hwe.hardy")
)

# Check whether the input file exists.

if (!file.exists(input_file)) {
  stop("HWE input file not found: ", input_file)
}


# 3. IMPORT HWE RESULTS


hwe_data <- read.table(
  input_file,
  header = TRUE,
  sep = "",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

cat("Chromosome:", CHR, "\n")
cat("Total rows imported:", nrow(hwe_data), "\n")

# Check required columns.

required_columns <- c(
  "#CHROM",
  "ID",
  "MIDP"
)

if (!all(required_columns %in% colnames(hwe_data))) {
  stop("One or more required columns are missing from the HWE file.")
}


# 4. VALIDATE HWE P-VALUES


hwe_data$MIDP <- as.numeric(hwe_data$MIDP)

hwe_valid <- hwe_data[
  !is.na(hwe_data$MIDP) &
    is.finite(hwe_data$MIDP) &
    hwe_data$MIDP >= 0 &
    hwe_data$MIDP <= 1,
]

total_variants <- nrow(hwe_valid)

if (total_variants == 0) {
  stop("No valid HWE p-values were available for analysis.")
}

cat("Valid variants:", total_variants, "\n")


# 5. SUMMARIZE HWE RESULTS


# Significance thresholds

p_005 <- 0.05
p_1e6 <- 1e-6

# Count variants below each threshold.

count_p005 <- sum(hwe_valid$MIDP < p_005)
count_p1e6 <- sum(hwe_valid$MIDP < p_1e6)

# Calculate percentages.

percent_p005 <- (count_p005 / total_variants) * 100
percent_p1e6 <- (count_p1e6 / total_variants) * 100

# Calculate descriptive statistics.

mean_p <- mean(hwe_valid$MIDP)
median_p <- median(hwe_valid$MIDP)
minimum_p <- min(hwe_valid$MIDP)
maximum_p <- max(hwe_valid$MIDP)

# Create summary table.

hwe_summary <- data.frame(
  Chromosome = CHR,
  Total_variants = total_variants,
  Variants_p_below_0.05 = count_p005,
  Percentage_p_below_0.05 = round(percent_p005, 4),
  Variants_p_below_1e_6 = count_p1e6,
  Percentage_p_below_1e_6 = round(percent_p1e6, 4),
  Mean_p_value = mean_p,
  Median_p_value = median_p,
  Minimum_p_value = minimum_p,
  Maximum_p_value = maximum_p
)

print(hwe_summary)


# 6. IDENTIFY SIGNIFICANTLY DEVIATING VARIANTS


# Extract variants with HWE p-values below 1e-6.

hwe_significant <- hwe_valid[
  hwe_valid$MIDP < p_1e6,
]

# Sort by ascending p-value.

hwe_significant <- hwe_significant[
  order(hwe_significant$MIDP),
]

cat(
  "Variants with HWE p-value below 1e-6:",
  nrow(hwe_significant),
  "\n"
)


# 7. EXPORT SUMMARY TABLES


write.table(
  hwe_summary,
  file = file.path(
    results_dir,
    paste0("chr", CHR, "_hwe_summary.tsv")
  ),
  sep = "\t",
  quote = FALSE,
  row.names = FALSE
)

write.table(
  hwe_significant,
  file = file.path(
    results_dir,
    paste0("chr", CHR, "_hwe_significant_variants.tsv")
  ),
  sep = "\t",
  quote = FALSE,
  row.names = FALSE
)


# 8. VISUALIZATION
# HWE P-VALUE DISTRIBUTION


png(
  filename = file.path(
    results_dir,
    paste0("chr", CHR, "_hwe_pvalue_distribution.png")
  ),
  width = 1200,
  height = 800,
  res = 150
)

hist(
  hwe_valid$MIDP,
  breaks = 50,
  main = paste("HWE P-value Distribution - Chromosome", CHR),
  xlab = "HWE Mid-p value",
  ylab = "Number of variants"
)

dev.off()


# 9. VISUALIZATION
# HWE DEVIATION PLOT


# Convert p-values to -log10 scale.
# Replace zero values to avoid infinite values.

hwe_valid$neg_log10_p <- -log10(
  pmax(hwe_valid$MIDP, .Machine$double.xmin)
)

png(
  filename = file.path(
    results_dir,
    paste0("chr", CHR, "_hwe_deviation_plot.png")
  ),
  width = 1200,
  height = 800,
  res = 150
)

plot(
  seq_len(nrow(hwe_valid)),
  hwe_valid$neg_log10_p,
  pch = 16,
  cex = 0.4,
  main = paste("HWE Deviation Across Variants - Chromosome", CHR),
  xlab = "Variant index",
  ylab = expression(-log[10](HWE~p-value))
)

abline(
  h = -log10(p_1e6),
  lty = 2
)

dev.off()



# 10. Display Top10 variants with smallest P-values

top_variants <- head(
  hwe_valid[order(hwe_valid$MIDP), ],
  10
)

cat("\nTop 10 variants with smallest HWE p-values:\n")

print(top_variants)


# 11. Final check


cat("\nHWE results analysis completed.\n")

cat("Chromosome:", CHR, "\n")
cat("Results directory:", results_dir, "\n")

cat("\nGenerated files:\n")

cat(
  paste0("chr", CHR, "_hwe_summary.tsv\n"),
  paste0("chr", CHR, "_hwe_significant_variants.tsv\n"),
  paste0("chr", CHR, "_hwe_pvalue_distribution.png\n"),
  paste0("chr", CHR, "_hwe_deviation_plot.png\n")
)
```
