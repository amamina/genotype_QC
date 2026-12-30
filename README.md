# Project:

# Genotype Quality Control and Population Structure Analysis


# Genotype Quality Control and Population Structure Analysis

![Project Status](https://img.shields.io/badge/Project-In%20Progress-orange?style=for-the-badge)
![Dataset](https://img.shields.io/badge/Dataset-1000%20Genomes%20Phase%203-blue?style=for-the-badge)
![Analysis](https://img.shields.io/badge/Analysis-Genomics-purple?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Ubuntu%20%7C%20WSL2-lightgrey?style=for-the-badge)



**Reference genome:** GRCh37 (b37)  
**Genomic regions:** Autosomes 1–22  
**Primary tools:** BCFtools, PLINK 2, R and Bash  
**Analysis environment:** Ubuntu 24.04 LTS on Windows Subsystem for Linux 2 (WSL2)  
**Project status:** In progress

---


Genotype quality control (QC) is a fundamental step in genomic data analysis. Genotyping errors, missing calls, low-frequency variants, deviations from expected genotype distributions and sample-level anomalies can introduce bias into downstream genetic analyses.

This project aims to establish a reproducible genotype quality-control workflow using publicly available whole-genome variation data from the **1000 Genomes Project Phase 3**.

The analysis is designed around a chromosome-by-chromosome processing strategy, followed by integration into a genome-wide dataset. Autosomes 1–22 will initially be inspected and processed independently to facilitate systematic data validation, chromosome-level quality assessment and transparent documentation.

Following chromosome-level processing, the QC-passed datasets will be integrated for genome-wide quality assessment, linkage disequilibrium (LD) pruning and principal component analysis (PCA).

The broader objective is to develop a reliable and reproducible analytical framework for understanding genetic variation, evaluating data quality and characterizing population structure across diverse human populations.

## 2. Research Objectives

The primary objectives are to:

- Establish a reproducible computational workflow for genotype quality control using 1000 Genomes Phase 3 data.
- Assess the integrity and completeness of chromosome-level VCF datasets.
- Convert chromosome-specific VCF files into PLINK 2 binary genotype format.
- Characterize variant-level and sample-level quality metrics.
- Investigate allele-frequency distributions and identify low-frequency variants.
- Evaluate Hardy–Weinberg equilibrium (HWE), accounting for population stratification.
- Identify potential sample-level anomalies through missingness and heterozygosity assessment.
- Integrate quality-controlled chromosome datasets into a genome-wide genotype dataset.
- Perform LD pruning and PCA to investigate genetic population structure.
- Evaluate the relationship between genetic clustering and reported population and superpopulation classifications.

## 3. Dataset

### 1000 Genomes Project – Phase 3

The analysis uses the 1000 Genomes Project Phase 3 integrated variant call dataset.

The project provides a diverse collection of human genetic variation data representing 2,504 individuals from 26 populations, grouped into five major superpopulations.

**Dataset characteristics**

| Attribute | Description |
|---|---|
| Project | 1000 Genomes Project |
| Dataset | Phase 3 |
| Individuals | 2,504 |
| Populations | 26 |
| Superpopulations | 5 |
| Genomic regions | Autosomes 1–22 |
| Reference assembly | GRCh37 / b37 |
| Input format | Compressed VCF (`.vcf.gz`) |
| Index format | Tabix (`.tbi`) |

### Superpopulation classifications

The dataset contains five major population groups:

| Code | Superpopulation |
|---|---|
| AFR | African |
| AMR | Admixed American |
| EAS | East Asian |
| EUR | European |
| SAS | South Asian |

Population and superpopulation information will be incorporated using the official 1000 Genomes sample panel metadata, matched to genotype sample identifiers.

### Data source

1000 Genomes Project FTP repository:

https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/release/20130502/

Chromosome-specific VCF files follow the naming convention:

`ALL.chrN.phase3_shapeit2_mvncall_integrated_v5b.20130502.genotypes.vcf.gz`

where `N` represents the chromosome number.

## 4. Analytical Workflow

The project follows five major analytical phases.

### Phase 1 — Data Acquisition and Initial Inspection

**Objective:** Establish the integrity, structure and completeness of the chromosome-specific input datasets before genotype processing.

For each autosome (1–22):

- Download the corresponding Phase 3 VCF and index file.
- Verify compressed VCF integrity using `gzip`.
- Generate or verify the Tabix index using BCFtools.
- Inspect VCF headers, chromosome naming conventions and reference assembly information.
- Determine the number of individuals and variant records.
- Generate descriptive VCF statistics using `bcftools stats`.
- Examine SNP, transition/transversion and indel statistics.

**Tools:** BCFtools, tabix and standard Linux utilities.

**Expected outputs:**
- Chromosome-specific VCF files and indexes.
- VCF inspection reports.
- Sample and variant counts.
- Baseline variant statistics.

### Phase 2 — VCF Conversion to PLINK 2 Format

**Objective:** Convert chromosome-specific genotype data into an efficient format suitable for downstream QC and population-genetic analysis.

Each VCF dataset will be converted independently using PLINK 2.

Conversion produces:

| File | Description |
|---|---|
| `.pgen` | Binary genotype information |
| `.pvar` | Variant metadata, including chromosome, position and alleles |
| `.psam` | Sample information and identifiers |

Sample identifiers will be examined across chromosomes to ensure consistency before dataset integration.

**Tool:** PLINK 2.

### Phase 3 — Chromosome-Level and Sample-Level Quality Control

**Objective:** Characterize genotype quality and identify variants or individuals requiring exclusion.

The baseline QC assessment includes the following metrics.

**A. Genotype missingness**

Assess missing genotype calls at both variant and individual levels.

- Variant missingness: proportion of missing genotype calls for each variant.
- Sample missingness: proportion of missing genotype calls for each individual.

PLINK 2 missingness reports (`.vmiss` and `.smiss`) will be used to summarize these metrics.

**B. Minor allele frequency (MAF)**

Calculate allele frequencies and characterize the distribution of minor allele frequencies.

For biallelic variants:

\[
MAF = \min(AF, 1-AF)
\]

where \(AF\) represents the alternate allele frequency.

The analysis will distinguish rare and common variants and evaluate the impact of candidate MAF thresholds on variant retention.

Multiallelic variants will be handled separately rather than applying the biallelic MAF formula indiscriminately.

**C. Hardy–Weinberg equilibrium (HWE)**

Evaluate deviations from Hardy–Weinberg equilibrium using genotype-frequency-based statistical testing.

Interpretation will account for population structure. In particular, pooled analysis of genetically differentiated populations can produce apparent HWE deviations, so ancestry-aware assessment will be considered.

**D. Heterozygosity assessment**

Evaluate individual heterozygosity to identify potential sample anomalies, including unusually high or low heterozygosity.

This assessment will be conducted using genome-wide information where appropriate, rather than relying exclusively on individual chromosome measurements.

**E. QC documentation**

For each filtering stage, document:

- Initial number of variants and samples.
- Number of variants and samples excluded.
- Number of variants and samples retained.
- Applied QC thresholds.
- Reasons for exclusion.

Final filtering thresholds will be documented alongside the results and justified according to the dataset and analytical objectives.

### Phase 4 — Chromosome Integration and Genome-Wide QC

**Objective:** Integrate quality-controlled chromosome datasets into a unified genome-wide genotype dataset.

After chromosome-level processing:

- Verify sample identifiers and sample order across chromosome datasets.
- Confirm chromosome and variant position consistency.
- Investigate missing or duplicated variant identifiers.
- Check allele representation and genomic build consistency.
- Merge the QC-passed chromosome datasets using PLINK 2.
- Validate the merged genome-wide dataset.

The resulting dataset will contain genotype information across autosomes 1–22.

Genome-wide sample missingness and heterozygosity assessments will also be used to identify sample-level patterns that may not be apparent from individual chromosome analyses.

### Phase 5 — Genome-Wide Population Structure Analysis

**Objective:** Investigate genetic relationships and population structure using the integrated genotype dataset.

**A. Linkage disequilibrium pruning**

Apply LD pruning to reduce redundancy among correlated variants before PCA.

This step will identify a subset of approximately independent genetic markers suitable for population-structure analysis.

**B. Principal component analysis**

Perform PCA using the LD-pruned genotype dataset.

The first principal components will be examined to characterize major axes of genetic variation.

**C. Population annotation and visualization**

Integrate PCA results with 1000 Genomes population metadata.

Visualize genetic clustering using:

- Population labels.
- Superpopulation classifications.
- Principal component coordinates.
- Variance explained by individual principal components.

**D. Biological interpretation**

Evaluate whether observed genetic clustering corresponds to reported population and superpopulation classifications.

Interpretation will consider population diversity, genetic differentiation and the limitations of PCA as a representation of population structure.

---

## 5. Computational Environment and Tools

The project is implemented in a Linux-based computational environment using Ubuntu 24.04 LTS on WSL2.

| Tool | Application |
|---|---|
| Bash | Workflow automation and reproducible scripting |
| Linux utilities | File management, system checks and data handling |
| BCFtools | VCF inspection, indexing and statistical summaries |
| tabix | Indexing and accessing compressed genomic data |
| PLINK 2 | Genotype conversion, QC, frequency analysis, merging and PCA |
| R / RStudio | Statistical summaries and data visualization |
| Git / GitHub | Version control and project documentation |

### Reproducibility

The workflow is organized into modular scripts to facilitate independent execution, validation and future extension.

Scripts are intended to:

- Use consistent input and output directory structures.
- Separate raw data from processed datasets and analytical results.
- Preserve baseline QC reports.
- Record software versions and analytical parameters.
- Minimize unnecessary repetition of computational steps.

Large raw VCF files and intermediate genotype datasets are maintained separately from the GitHub repository. The repository focuses on scripts, documentation, analytical summaries and selected visualizations.

---

## 6. Project Directory Structure

The project follows a structured organization that separates input data, processed genotype files, analytical results and executable scripts.

```text
variant_analysis/
│
├── README.md
│
├── raw_data/
│   ├── ALL.chr1....vcf.gz
│   ├── ALL.chr1....vcf.gz.tbi
│   ├── ALL.chr2....vcf.gz
│   └── ...
│
├── processed_data/
│   ├── chr1/
│   │   ├── inspection/
│   │   │   └── chr1_baseline_stats.txt
│   │   │
│   │   └── plink/
│   │       ├── chr1.pgen
│   │       ├── chr1.pvar
│   │       └── chr1.psam
│   │
│   ├── chr2/
│   ├── ...
│   └── chr22/
│
├── results/
│   ├── chr1/
│   │   ├── chr1_baseline_missingness.smiss
│   │   ├── chr1_baseline_missingness.vmiss
│   │   ├── chr1_baseline_frequency.afreq
│   │   ├── chr1_baseline_maf.tsv
│   │   └── chr1_maf_summary.tsv
│   │
│   ├── chr2/
│   ├── ...
│   └── genome_wide/
│
├── scripts/
│   ├── 00_setup.sh
│   ├── 01_data_inspection.sh
│   ├── 02_plink_conversion_and_missingness.sh
│   ├── 03_allele_frequency.sh
│   └── 04_maf_analysis.R
│
└── logs/
```

*Note: This is the intended project organization. Script names and directory contents may evolve as the workflow is expanded.*

---

## 7. Current Progress

The project is being developed incrementally, beginning with chromosome 1 as a test case before extending the workflow to the remaining autosomes.

### Completed and tested — Chromosome 1

**Data acquisition and inspection**

- Downloaded the chromosome 1 Phase 3 VCF dataset and its index.
- Verified compressed file integrity.
- Inspected the VCF header and reference assembly information.
- Confirmed 2,504 individuals.
- Identified 6,468,094 variant records using the VCF index.
- Generated baseline VCF statistics using BCFtools.

**PLINK 2 conversion**

- Successfully converted chromosome 1 VCF into PLINK 2 PGEN format.
- Generated `.pgen`, `.pvar` and `.psam` files.
- Inspected the resulting sample and variant metadata.

**Baseline missingness assessment**

- Generated sample-level and variant-level missingness reports.
- Observed zero missing genotype calls in the initial chromosome 1 dataset.
- Confirmed zero reported sample and variant missingness in the baseline reports.

**Allele-frequency assessment**

- Generated the PLINK 2 baseline allele-frequency report (`.afreq`).
- Imported allele-frequency data into R.
- Developed calculations for biallelic MAF.
- Developed descriptive summaries for rare and common variants.
- Prepared MAF distribution visualizations.

### In progress

- Finalizing and validating the chromosome 1 MAF analysis.
- Developing a consistent chromosome-level QC reporting strategy.
- Refining reusable Bash scripts for chromosome-specific processing.

### Planned

- Process autosomes 2–22.
- Complete HWE assessment.
- Conduct sample heterozygosity analysis.
- Establish and document final QC thresholds.
- Generate filtered chromosome-level datasets.
- Merge QC-passed chromosomes.
- Perform genome-wide QC, LD pruning and PCA.
- Integrate population metadata and interpret population structure.

---

## 8. Quality Control Considerations

Several methodological considerations are important for interpreting the results.

**Population stratification:** Allele frequencies and genotype distributions can differ across populations. Pooled statistics should not automatically be interpreted as population-specific characteristics.

**Hardy–Weinberg equilibrium:** HWE deviations in pooled, ancestrally diverse datasets can arise from population structure. Ancestry-aware assessment is therefore important.

**Sample-level QC:** Missingness and heterozygosity are properties of individual samples that should be evaluated using genome-wide information wherever possible.

**Multiallelic variants:** Biallelic and multiallelic variants require appropriate, potentially different, allele-frequency calculations and filtering approaches.

**Variant identifiers:** Variant IDs, chromosome positions and alleles must be checked before merging datasets to avoid ambiguity and inconsistent variant representation.

**Reference genome consistency:** All chromosome datasets must use a consistent reference assembly and compatible chromosome and allele representations.

**Baseline versus filtered data:** Original genotype datasets and baseline QC reports will be retained separately from filtered datasets to preserve analytical traceability.

---

## 9. Expected Outcomes

Upon completion, this project is expected to produce:

1. A reproducible chromosome-level genotype QC workflow for autosomes 1–22.
2. Documented variant-level and sample-level QC metrics.
3. Allele-frequency and MAF summaries.
4. HWE and heterozygosity assessment results.
5. Quality-controlled chromosome-level genotype datasets.
6. An integrated genome-wide genotype dataset.
7. An LD-pruned dataset suitable for population-structure analysis.
8. PCA visualizations annotated with 1000 Genomes population and superpopulation information.
9. A documented computational workflow suitable for reuse and further development.

---

## 10. References

1. 1000 Genomes Project Consortium. (2015). A global reference for human genetic variation. *Nature*, 526, 68–74. https://doi.org/10.1038/nature15393

2. Danecek, P., et al. (2021). Twelve years of SAMtools and BCFtools. *GigaScience*, 10(2), giab008. https://doi.org/10.1093/gigascience/giab008

3. Chang, C. C., et al. (2015). Second-generation PLINK: Rising to the challenge of larger and richer datasets. *GigaScience*, 4, 7. https://doi.org/10.1186/s13742-015-0047-8

4. Purcell, S., et al. (2007). PLINK: A tool set for whole-genome association and population-based linkage analyses. *The American Journal of Human Genetics*, 81(3), 559–575. https://doi.org/10.1086/519795

---

## 11. Project Development Philosophy

This project is being developed as an incremental and reproducible computational genomics workflow.

Each analytical stage is validated before progressing to the next. Baseline statistics are retained to provide a reference for evaluating the effects of subsequent QC procedures.

The final objective is not simply to process genotype data, but to understand the statistical and biological implications of each QC decision and establish a transparent workflow in which analytical choices, data transformations and downstream results can be independently examined and reproduced.

**Project status: Ongoing — chromosome 1 serves as the initial validated workflow prototype.**
