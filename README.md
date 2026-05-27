# Project Proposal
## summary of literature:
- Allgemeine Enführung in cancer Typ und methylation (hier brauchen wir externe Quellen - Kurz halten):
  
- Methodik (zur Verfügung gestellte Quellen):

## questions you want to address:  
**Main Research Question**  

Which CpG sites exhibit significant differences in DNA methylation between tumor and normal samples in colon adenocarcinoma, and how many of the strongest differentially methylated CpGs are required to reproduce the global clustering structure of the tumor methylation profiles?  

**Sub-Questions**  

1.⁠ ⁠Which CpG sites are significantly differentially methylated between tumor and normal samples?  
2.⁠ ⁠What is the global structure of the methylation data?  
3.⁠ ⁠Do methylation profiles form distinct clusters across all samples, and do tumor samples show additional subgroup structure that may indicate epigenetic heterogeneity?  
4.⁠ ⁠How many of the strongest differentially methylated CpGs are required to reproduce the global clustering structure of the tumor samples?  
5.⁠ ⁠How strongly is methylation at selected CpG sites associated with tumor status and age?  

## first insights into the project data (what kind of data?):  
Dafür sind folgende Punkte Wichtig:
### Data cleanup:
Metadaten:
- Dopplungen Entfernen
- Spalten ohne weiterführenden Informationen entfernen z.B. NA Spalten bzw. Spalten indem die Einträge für jeden Patienten gleich ist.
### Data exploration & Data reduction:

1. Preprocessing
- Daten prüfen
- Filtern (NA, schlechte Probes)
- Normalisierung

2. Differential Methylation Analysis
- 30 tumor samples vs. 30 normal samples (**Tumor vs. Normal vergleichen**)
- für jede cg ... Stelle **mean_tumor - mean_normal**
- $\Delta Beta > 0  = stärker\ methyliert\ im\ Tumor$  
  $\Delta Beta < 0  = schwächer\ methyliert\ im\ Tumor$  
  $\Delta Beta ≈ 0 = kaum\ Unterschied$  
- abs($\Delta Beta$) >= threshold -> bei cg ... Stelle beibehalten
- t-test -> adjusted p-value

3. Feature Selection
- CpGs mit großem ΔBeta behalten
- CpGs mit signifikanter adjusted p-value behalten

### Data modelling:

- Heatmap
- Scatter Plot
- Boxplot

## approximate timetable:
test
