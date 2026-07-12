# Preserving the Global Methylation Structure of COAD Using Reduced CpG Sets
This README contains further information and instructions about the bioinformatics project conducted in the context of Data analysis module in the summer term of 2026. This is the Project of Topic03_Team05 working with Methylation data connected to Colon Adenocarcinoma. 
- The Instructions to the module can be found here: *https://github.com/datascience-mobi-2026*
- And the instructions to the topic can be found here: *https://github.com/datascience-mobi-2026/Topic03-CancerMethylation*
## Project Overview

Colon adenocarcinoma (COAD) is one of the most common and deadliest cancers worldwide. In addition to genetic alterations, aberrant DNA methylation plays a key role in tumor initiation and progression and has emerged as a promising source of diagnostic, prognostic, and therapeutic biomarkers. DNA methylation is commonly profiled using high-throughput Illumina methylation arrays, which quantify methylation levels at hundreds of thousands of CpG sites (cytosine–guanine dinucleotides) across the genome. However, genome-wide methylation arrays measure hundreds of thousands of CpG sites, motivating the development of reduced CpG panels that preserve the global methylation structure while enabling more practical and cost-effective applications.

### Research question:

Can a reduced set of differentially methylated CpGs preserve the global methylation structure of COAD tumors?
Project Update
## Dataset
The data used in this project were obtained from The Cancer Genome Atlas (TCGA) and comprise genome-wide DNA methylation profiles from patients with Colon Adenocarcinoma (COAD). Methylation levels were measured using the Illumina HumanMethylation450 BeadChip, which quantifies the methylation status of over 450,000 CpG sites across the human genome.

The dataset consisted of the following components:

DNA methylation matrix containing β-values (range 0-1) for each CpG site across all samples.
Sample sheet providing sample metadata, including sample identifiers and tissue classification (tumor or normal).
Illumina 450K annotation file containing genomic information for each CpG site.

For this analysis, 60 samples were included:

- 30 primary tumor samples
- 30 matched normal tissue samples
## Workflow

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
Can a reduced set of differentially methylated CpGs preserve the global methylation structure of COAD tumors?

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
- 
### Tumor Subgroups
- Performed clustering analysis
- Investigated potential methylation-based tumor subgroups

### CpG Subset Comparison
- Determined how many top differentially methylated CpGs are required to reproduce the global methylation structure
- Compared PCA results obtained from reduced CpG subsets

### Age Association Analysis

- Performed linear regression between top differentially methylated CpGs and patient age to find cg sites correlating with age 

### Biological Interpretation
- Investigated cluster-related age correlation for selected CpGs
- Performed tumor subtypes analysis (CIMP vs MSI) for relevant genes
- Investigated biologically relevant CpGs using literature
- Explored known associations with colon adenocarcinoma (COAD)
  
### Conclusion
- A subset can produce the global methylation structure 
- It might possible to reduce the diagnostics panel to ensure efficiancy and cost reduction

## Software
- Version 4.6.0 of Rstudio was used
- Packages:
  - Biocmanger: - Champ; used for BMIQ and gene annotation; - imputation by knn method
  - ggplot: for aestetheic refinement of plots 
  
## Poster

The final project poster can be viewed here:

- [Poster.pdf](topic03_team05_Mustafa_Yahya_Jan_Schweitzer_Sofia_Mustafina.pdf)

## Repository Structure

```text
README.md        Project overview, repository documentation, and usage instructions.

Analysis.Rmd     Complete RMarkdown workflow containing all preprocessing, statistical analyses,
                 visualization, and biological interpretation performed in this project.

Poster.pdf       Final project poster summarizing the methods, results, and main findings.
```
## Running the Analysis

The analysis was performed using the provided R environment.

1. Download or clone the repository.
2. Open the project in RStudio.
3. The R environment required to run the code and reproduce the analysis can be downloaded from the following link: https://heibox.uni-heidelberg.de/d/236db0e22dd04370bbad/
4. Open the RMarkdown file.
5. Run the code from top to bottom.

> **Note:** The complete workflow is expected to run correctly only when using the provided R environment.

## Use of AI

Generative AI (ChatGPT) was used as a supporting tool throughout the project. AI assistance included:

- improving the readability, structure, and documentation of the R code,
- suggesting code simplifications and reducing redundant code while preserving functionality,
- assisting with debugging, explaining programming errors, and suggesting possible fixes,
- discussing statistical methods and their appropriate application,
- supporting the customization of data visualizations, including plotting themes, colors, layouts, and GitHub documentation,
- summarizing scientific literature to support the biological interpretation of selected CpGs.

> **Note:** The analysis code was written independently by the project members. AI was used only to improve, refine, or correct the code where appropriate, particularly when debugging or optimizing existing code.

## References
- Zhao, N., Lai, C., Wang, Y., Dai, S., & Gu, H. (2025). Understanding the role of DNA methylation in colorectal cancer: Mechanisms, detection, and clinical significance. Cancer Biology & Medicine. Advance online publication.
https://doi.org/10.20892/j.issn.2095-3941.2025.0178
- Chen, Z., Woon, J. Y., Moetamedirad, N., Islam, M. S., Vidanapathirana, G., Nurujjaman, M., Lu, C. T., Qiao, B., Gopalan, V., & Lam, A. K. Y. (2026). GDNF methylation is associated with pathological parameters in colorectal
adenocarcinoma and the roles of circulating tumour cells. Human Pathology, 173, 106124. https://doi.org/10.1016/j.humpath.2026.106124
- Pidsley, R., Zotenko, E., Peters, T. J., Lawrence, M. G., Risbridger, G. P., Molloy, P., Van Djik, S., Muhlhausler, B., Stirzaker, C., & Clark, S. J. (2016). Critical evaluation of the Illumina MethylationEPIC BeadChip microarray for
whole-genome DNA methylation profiling. Genome Biology, 17, 208. https://doi.org/10.1186/s13059-016-1066-1
- Naumov, V. A., Generozov, E. V., Zaharjevskaya, N. B., Matushkina, D. S., Larin, A. K., Chernyshov, S. V., Alekseev, M. V., Shelygin, Y. A., & Govorun, V. M. (2013). Genome-scale analysis of DNA methylation in colorectal cancer
using InfiniumHumanMethylation450 BeadChips. Epigenetics, 8(9), 921–934. https://doi.org/10.4161/epi.2557
- GeneCards. (n.d.). GeneCards®: The Human Gene Database. Weizmann Institute of Science. Abgerufen am 6. Juli 2026 von https://www.genecards.org/
- Al-Saraireh, Y. M., Alshammari, F. O., Youssef, A. M., Al-Sarayreh, S., Al-Sarayra, Y. M., Aborajooh, E., Al-Shuneigat, J., & Alrawashdeh, H. M. (2021). Screening of Glypican-6 expression in benign, primary and metastatic colon
cancers. Clinical Medicine Insights: Oncology, 15, 11795549211036419. https://doi.org/10.1177/11795549211036419
- Matsuyama, T., Ishikawa, T., Takahashi, N., Yamada, Y., Yasuno, M., Kawano, T., Uetake, H., & Goel, A. (2019). Transcriptomic expression profiling identifies ITGBL1, an epithelial to mesenchymal transition (EMT)-associated
gene, as a promising recurrence prediction biomarker in colorectal cancer. Molecular Cancer, 18, 19. https://doi.org/10.1186/s12943-019-0945-y
- Ma, Z., Zhu, J., Chen, M., Wu, G., Liu, X., Hu, Z., Feng, Y., Wang, X., & Liu, F. (2025). RALYL overexpression suppresses colorectal cancer via modulating HNRNPC-mediated MNK2 alternative splicing. Cancer Reports, 8(3),
e70179. https://doi.org/10.1002/cnr2.70179
- Xie, B., Hu, F., Li, M., Mo, L., Xu, C., Xiao, Y., Wang, X., Nie, J., Yang, L., & He, Y. (2020). FLI-1 mediates tumor suppressor function via Klotho signaling in regulating CRC. Cell Biology International, 44(7), 1514–1522.
https://doi.org/10.1002/cbin.11347
- Cao, Y., Zhou, Q., Yang, J., Mo, S., Yuan, W., Che, J., Luo, R., Liang, D., Ma, B., Gao, W.-Q., Cai, G., Luo, W., & Zou, H. (2026). PTPRN2-mediated silencing of tumor-intrinsic MHC-II promotes immune-excluded tumor
microenvironment in colorectal cancer. Cancer Genetics, 304–305, 165–177. https://doi.org/10.1016/j.cancergen.2026.04.010
- Moon, J. W., Lee, S. K., Lee, Y. W., Lee, J. O., Kim, N., Lee, H. J., Seo, J. S., Kim, J., Kim, H. S., & Park, S.-H. (2014). Alcohol induces cell proliferation via hypermethylation of ADHFE1 in colorectal cancer cells. BMC Cancer, 14, 377. https://doi.org/10.1186/1471-2407-14-377
- Liu, Z., Yan, W., Liu, S., Liu, Z., Xu, P., & Fang, W. (2023). Regulatory network and targeted interventions for CCDC family in tumor pathogenesis. Cancer Letters, 565, 216225. https://doi.org/10.1016/j.canlet.2023.216225
- Wang, B., Ma, Y., Zhang, Y., & Yin, X. (2024). Therapeutic potential of ASK1 activators in cancer treatment: Current insights and future directions. Biomedicine & Pharmacotherapy, 176, 117214. https://doi.org/10.1016/j.biopha.2024.117214
- Wu, L., Cheng, C., Zhao, N., Zhu, L., Li, H., Liu, J., Wu, Y., Chen, X., Yao, H., & Liu, L. (2025). CDK1-mediated phosphorylation of USP37 regulates SND1 stability and promotes oncogenesis in colorectal cancer. Acta Pharmaceutica Sinica B, 15(4), 1938–1955. https://doi.org/10.1016/j.apsb.2025.02.014
- Bunsuk, T., Chantaraamporn, J., Mutapat, P., Diskul Na Ayudhaya, P., Chokchaichamnankit, D., Srisomsap, C., Svasit, J., & Champattanachai, V. (2023). Reducing OGT and O-GlcNAcylation enhance the anticancer effects of oxaliplatin in SW620 metastatic colorectal cancer cells. Biochemistry and Biophysics Reports, 35, 101533. https://doi.org/10.1016/j.bbrep.2023.101533
- Cao, Y., Zhao, G., Yuan, M., Liu, X., Ma, Y., Cao, Y., Miao, B., Zhao, S., Li, D., Xiong, S., Zheng, M., & Fei, S. (2021). KCNQ5 and C9orf50 methylation in stool DNA for early detection of colorectal cancer. Frontiers in Oncology, 10, 621295. https://doi.org/10.3389/fonc.2020.621295
- Liu, J., Liang, T., Ding, C., Ji, Z., Wang, T., Liu, X., & Kang, Q. (2021). Abnormal expression of EPB41L1 in colon adenocarcinoma and effect on prognosis [Preprint]. Research Square. https://doi.org/10.21203/rs.3.rs-358130/v1
