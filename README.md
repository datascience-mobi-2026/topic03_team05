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

The first annotation-based filtering step has been completed.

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

---

## Next Steps

### Missing Value Handling

- Investigate remaining missing values
- Evaluate suitable imputation strategies for beta values

### Normalization

- Type I / Type II probe normalization
- Sample-level normalization and quality control

### Differential Methylation Analysis

- Calculate ΔBeta values
- Perform Welch t-tests
- Apply Benjamini–Hochberg (BH) correction
- Identify significantly differentially methylated CpGs

### Downstream Analyses

- PCA of tumor and normal samples
- Tumor-specific PCA and clustering
- Comparison of reduced CpG subsets
- Linear regression between top differentially methylated CpGs and patient age
- Biological interpretation of relevant CpGs using literature
