```r

# 04. MINOR ALLELE FREQUENCY (MAF) ANALYSIS
# Import PLINK2 allele frequency report
# Extract biallelic variants
# Calculate minor allele frequency
# Summarize MAF distribution
# MAF distribution

# 1: IMPORT ALLELE FREQUENCY REPORT


frequency_data <- read.table(
  "//wsl.localhost/Ubuntu/Path.afreq",
  header = TRUE,
  sep = "\t",
  stringsAsFactors = FALSE,
  check.names = FALSE
)


# 2: INSPECT IMPORTED DATA


dim(frequency_data)

head(frequency_data)

str(frequency_data)


# 3: EXTRACT BIALLELIC VARIANTS


# Multiallelic variants contain comma-separated ALT_FREQS.
# Exclude them for this biallelic MAF calculation.

biallelic_data <- frequency_data[
  !grepl(",", frequency_data$ALT_FREQS),
]

# Convert alternate allele frequency to numeric

biallelic_data$ALT_FREQS <- as.numeric(
  biallelic_data$ALT_FREQS
)

# Remove missing or invalid frequency values

biallelic_data <- biallelic_data[
  !is.na(biallelic_data$ALT_FREQS) &
  biallelic_data$ALT_FREQS >= 0 &
  biallelic_data$ALT_FREQS <= 1,
]


# 4: CALCULATE MINOR ALLELE FREQUENCY


biallelic_data$MAF <- pmin(
  biallelic_data$ALT_FREQS,
  1 - biallelic_data$ALT_FREQS
)



# 5: SUMMARIZE MAF


# Summary statistics

summary(biallelic_data$MAF)

# Total biallelic variants

length(biallelic_data$MAF)

# Variants with MAF below 0.01

sum(biallelic_data$MAF < 0.01)

# Variants with MAF >= 0.01

sum(biallelic_data$MAF >= 0.01)

# Mean MAF

mean(biallelic_data$MAF)

# Median MAF

median(biallelic_data$MAF)



# 6: VISUALIZE OVERALL MAF DISTRIBUTION


hist(
  biallelic_data$MAF,
  breaks = 50,
  main = "Minor Allele Frequency Distribution - Chromosome 1",
  xlab = "Minor Allele Frequency",
  ylab = "Number of Variants"
)



# 7: VISUALIZE RARE AND LOW-FREQUENCY VARIANTS


hist(
  biallelic_data$MAF[biallelic_data$MAF < 0.05],
  breaks = 50,
  main = "Rare and Low-Frequency Variants - Chromosome 1",
  xlab = "Minor Allele Frequency",
  ylab = "Number of Variants"
)



# 8: SAVE MAF DATA


write.table(
  biallelic_data,
  file = "//wsl.localhost/Ubuntu/home/amy/variant_analysis/results/chr1/chr1_baseline_maf.tsv",
  sep = "\t",
  row.names = FALSE,
  quote = FALSE
)



# STEP 9: SAVE MAF SUMMARY


maf_summary <- data.frame(
  Metric = c(
    "Total biallelic variants",
    "Variants with MAF < 0.01",
    "Variants with MAF >= 0.01",
    "Mean MAF",
    "Median MAF"
  ),

  Value = c(
    length(biallelic_data$MAF),
    sum(biallelic_data$MAF < 0.01),
    sum(biallelic_data$MAF >= 0.01),
    mean(biallelic_data$MAF),
    median(biallelic_data$MAF)
  )
)

print(maf_summary)

write.table(
  maf_summary,
  file = "//wsl.localhost/Ubuntu/home/amy/variant_analysis/results/chr1/chr1_maf_summary.tsv",
  sep = "\t",
  row.names = FALSE,
  quote = FALSE
)


```
