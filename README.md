# Project Proposal
## summary of literature:
- Allgemeine Enführung in cancer Typ und methylation (hier brauchen wir externe Quellen - Kurz halten):
  
- Methodik (zur Verfügung gestellte Quellen):

## questions you want to address:
"Die Frage ist sehr frei auswählbar"
- Metadaten miteinbeziehen
- Spezielle untersuchung eines Genes bzw. einer bestimmten CpG Stelle?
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
