# DNA Methylation Profiles in Colon Adenocarcinoma (COAD)

## Project Overview

The goal of this project is to investigate DNA methylation patterns in colon adenocarcinoma (COAD) using TCGA methylation data.

### Main Research Question

Which CpG sites are significantly differentially methylated between tumor and normal samples, and how many of the strongest differentially methylated CpGs are required to reproduce the global methylation structure of tumor samples?

### Sub-Questions and Methods

| Sub-Question | Method |
|-------------|---------|
| Which CpGs are differentially methylated? | ΔBeta, Welch t-test, BH correction |
| Is there a global methylation structure? | PCA |
| Are there tumor subgroups? | Clustering analysis |
| How many CpGs are needed to preserve the structure? | CpG subset comparison |
| Are the top differentially methylated CpGs associated with age? | Linear regression |

---

## Project Update

### Data Preparation

- Converted methylation beta values into a numeric matrix
- Processed and organized the CpG annotation dataset
- Verified matrix dimensions and data structure

### Annotation-Based Cleanup

The annotation-based filtering step has been completed.

Removed probes:

- Sex chromosome probes (chrX and chrY)
- Probes with mismatches (Mismatches A or B > 0)
- SNP-associated probes (SNPs 3, SNPs 5, SNPs Full > 0)
- Cross-reactive probes

Random probes were evaluated but no additional filtering was required after the previous cleanup steps.

Consistency checks were performed after every filtering step.

### Data Quality Assessment

- Investigated missing values in the cleaned methylation matrix
- Calculated the number of missing values per CpG
- Identified invalid beta values (> 1)
- Replaced invalid beta values with NA values

### Missing Value Handling

- Applied K-Nearest Neighbour (KNN) imputation
- Verified that no missing values remained after imputation

### Normalization

The methylation data were normalized in two steps.

#### Type I / Type II Probe Normalization

- Applied BMIQ (Beta Mixture Quantile Dilation) normalization
- Corrected probe design bias between Type I and Type II probes
- Verified successful normalization using density plots and quality checks

#### Sample-Level Normalization

- Applied quantile normalization separately to tumor and normal samples
- Verified preservation of CpG and sample identities after normalization
- Evaluated sample distributions before and after normalization using boxplots

### Differential Methylation Analysis

- Calculated ΔBeta values between tumor and normal samples
- Performed Welch two-sample t-tests for each CpG
- Applied Benjamini–Hochberg (BH) multiple testing correction
- Identified significantly differentially methylated CpGs
- Classified CpGs as hypermethylated (ΔBeta > 0.2) or hypomethylated (ΔBeta < -0.2)
- Generated volcano plots to visualize differential methylation patterns
- Created result tables containing methylation differences, p-values and CpG classifications

### Current Status

The complete preprocessing and differential methylation analysis pipeline has been completed.

## Next Steps

### Global Methylation Structure

- Perform PCA using all CpGs
- Perform PCA using significantly differentially methylated CpGs
- Compare global methylation structure between tumor and normal samples

### Tumor Subgroups

- Perform clustering analysis
- Investigate potential methylation-based tumor subgroups

### CpG Subset Comparison

- Determine how many top differentially methylated CpGs are required to reproduce the global methylation structure
- Compare PCA results obtained from reduced CpG subsets

### Age Association Analysis

- Perform linear regression between top differentially methylated CpGs and patient age

### Biological Interpretation

- Investigate biologically relevant CpGs using literature
- Explore known associations with colon adenocarcinoma (COAD)
