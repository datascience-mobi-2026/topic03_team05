# DNA Methylation Profiles in Colon Adenocarcinoma (COAD)

## Project Overview

DNA methylation is an epigenetic modification in which a methyl group is added to cytosine residues, primarily at CpG dinucleotides. It plays a crucial role in regulating gene expression, maintaining genomic stability, and controlling cellular differentiation. In Colon Adenocarcinoma (COAD), widespread alterations in DNA methylation occur early during tumor development and contribute to carcinogenesis by silencing tumor suppressor genes, dysregulating oncogenic pathways, and promoting genomic instability. These cancer-specific methylation patterns make DNA methylation a promising source of diagnostic and prognostic biomarkers.

Colorectal cancer (CRC), including COAD, is one of the most common malignancies worldwide, with incidence rates continuing to rise in many countries. Early detection is strongly associated with improved patient outcomes, highlighting the need for accurate, minimally invasive, and cost-effective diagnostic approaches.

This project investigates genome-wide DNA methylation patterns in COAD using Illumina HumanMethylation450K data from The Cancer Genome Atlas (TCGA). By identifying differentially methylated CpG sites and determining the smallest subset of CpGs capable of preserving the global methylation landscape, this study aims to improve our understanding of the epigenetic architecture of COAD while contributing to the development of efficient methylation-based biomarker panels for future diagnostic applications.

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

### Global Methylation Structure

- Performed PCA using all CpGs
- Performed PCA using significantly differentially methylated CpGs
- Compared global methylation structure between tumor and normal samples

### Tumor Subgroups

- Performed clustering analysis
- Investigated potential methylation-based tumor subgroups

### CpG Subset Comparison

- Determined how many top differentially methylated CpGs are required to reproduce the global methylation structure
- Compared PCA results obtained from reduced CpG subsets

### Age Association Analysis

- Performed linear regression between top differentially methylated CpGs and patient age

### Biological Interpretation

- Investigated biologically relevant CpGs using literature
- Explored known associations with colon adenocarcinoma (COAD)
### Condlusion 

- A subset can produce the global methylation structure 
- It might possible to reduce the diagnostics panel to ensure efficiancy and cost reduction
