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
### Data exploration:

### Data reduction:
methylation data:
- evtl. Data reduction Mehtoden aus den Quellen  

Erste Idee zur Reduktion der methylation data: Feature-Selection (Beibehaltung von CpG Stellen, deren methylierungszustand zwischen normal und tumor samples stark unterscheiden)  

- 30 tumor samples vs. 30 normal samples
- für jede cg ... Stelle **mean_tumor - mean_normal**
- $\Delta Beta > 0  = stärker\ methyliert\ im\ Tumor$  
  $\Delta Beta < 0  = schwächer\ methyliert\ im\ Tumor$  
  $\Delta Beta ≈ 0 = kaum\ Unterschied$  
- abs($\Delta Beta$) >= threshold -> bei cg ... Stelle beibehalten
- t-test 

### Data modelling:

## approximate timetable:
