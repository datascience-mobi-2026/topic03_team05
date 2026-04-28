# DNA-Methylation in colon adenocarcinoma

## Literatur: 
- [Analysing and interpreting DNA methylation data](https://github.com/datascience-mobi-2026/topic03_team05/blob/342e1437bedf8b2b5bc58cfa89a9da6178b58d1c/Analysing%20and%20interpreting%20methylation%20data.pdf)
- [DNA methylation-based classification of central nervous system tumours](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/DNA%20methylation%20classification%20of%20CNS%20tumour.pdf)
- [Critical evaluation of the Illumina MethylationEPIC BeadChip microarray for whole-genome DNA methylation profiling](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/Illumina%20MethylationEPIC%20BeadChip%20evaluation%20for%20methylation%20profiling.pdf)
- [RnBeads 2.0: comprehensive analysis of DNA methylation data](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/comprehensive%20analysis%20of%20methylation%20data.pdf)

## Fragen:
- Datensätze: Wir haben zwei Datensätze: einen mit Sample-/klinischen Informationen und einen mit DNA-Methylierungsdaten. Sollen im Project Proposal bereits beide Datensätze berücksichtigt und miteinander verknüpft werden, oder reicht es in dieser Phase, sich zunächst auf einen Datensatz zu konzentrieren?
- Sprache: Soll das Project Proposal beziehungsweise die Präsentation auf Englisch oder auf Deutsch erstellt werden?
- Vorgegebene Literatur: Wird erwartet, dass die bereitgestellten Literaturquellen im Proposal in jedem Fall verwendet werden, oder dienen sie eher als Einstieg bzw. Orientierung?
- Eigene Literaturquellen: Da die bereitgestellten Quellen vor allem methodische Aspekte behandeln: Dürfen bzw. sollen wir zusätzlich eigene externe Literaturquellen zum biologischen Hintergrund von Colon adenocarcinoma recherchieren und einbeziehen?
- Schwerpunkt im Proposal: Welche Gewichtung würden Sie empfehlen: eher methodische Literatur (Analyseverfahren, Tools, Plattformen) oder eher tumorspezifische biologische Literatur zu Colon adenocarcinoma?
- Wie wichtig ist es zu wissen welche Methode für die methylation data benutzt wurde also normales Bisulphite sequencing oder Illumina sequencing, EPIC Assay. Wenn es so ist was wurde benutzt und wie findet man es heraus 
  
## Notizen:
### Jan:
A quick scan turns up a fairly coherent picture: in colon adenocarcinoma, DNA methylation is not just a marker of the disease; it is part of how the tumor develops and how it is classified. The main pattern is a split between global hypomethylation, which can destabilize the genome, and focal promoter hypermethylation, which silences tumor suppressor genes and other control genes. Reviews in colorectal cancer describe this as a core epigenetic mechanism in tumor progression, with methylation changes appearing even in tumor-adjacent, histologically normal-appearing mucosa. [^1][^2]

One important subtype is the CpG island methylator phenotype, or CIMP: tumors in this group show concordant hypermethylation across many promoter CpG islands and tend to track with proximal colon location, microsatellite instability, BRAF mutation, and distinct precursor lesions. One genome-wide study found that CIMP colon cancers had an additional set of sites that were hypermethylated almost entirely at CpG islands, which supports the idea that this is a real biological subtype rather than just noisy methylation. [^2][^1][^3]

The functional consequence is gene silencing. A study comparing adenomas, cancers, and normal tissue found promoter hypermethylation in genes such as APC, ATM, HLTF, MGMT, and hMLH1, with methylation already present early in the adenoma-carcinoma sequence. [^4] Another cohort of colon adenocarcinoma patients found promoter methylation of hMLH1, MGMT, APC, and CDH1 in early tumor formation, and linked methylation patterns to more advanced stage, poor differentiation, and metastasis.  More recent work still points the same way: higher overall methylation was associated with MSI, faster proliferation, and absence of APC mutations, and a methylation-silenced gene, ZBTB18, behaved like a tumor suppressor when reintroduced into colon cancer cells. [^5]

Clinically, this matters because methylation patterns can help with early detection and classification. One biomarker panel reached 94% sensitivity for colorectal cancers and 93% for adenomas with 98% specificity in a validation study, and a 2023 epigenome-wide analysis reported that methylation markers could separate normal, adenoma, and carcinoma tissues with very high accuracy. [^6]

So the connection is threefold: DNA methylation helps drive colon adenocarcinoma biology, it defines biologically distinct tumor subtypes like CIMP, and it provides a source of diagnostic and prognostic biomarkers. This is an initial search, so a deeper pass could add more on specific genes, prognosis, or stool/blood test performance.
**-> Gibt es Korrealtion zwischen Methylation patterns und bestimmten Kategorien aus dem sample sheeet z.B Korrelation von Metylation zu Deceased patients oder Ethnie?**

-Können wir die Tumore pathologischen Familien zuordnen, gibt es Patienten die vielleicht nicht in eine Familie passen, andere gründe außer methylation 

-Gibt es typische methylations in der germline (normal tissue samples) and methylations die konkret in tumoren auftreten 

[^1]: Bae et al., 2013. Epigenetic alterations in colorectal cancer: the CpG island methylator phenotype. Histology and Histopathology.

[^2]: Kim et al., 2010. DNA methylation markers in colorectal cancer. Cancer Metastasis Review.

[^3]: Xu et al., 2012. Unique DNA methylome profiles in CpG island methylator phenotype colon cancers. Genome Research.

[^4]: Bai et al., 2004. Promoter hypermethylation of tumor‐related genes in the progression of colorectal neoplasia. International Journal of Cancer.

[^5]: Bazzocco et al., 2021. Identification of ZBTB18 as a novel colorectal tumor suppressor gene through genome-wide promoter hypermethylation analysis. Clinical Epigenetics.

[^6]: Janssens et al., 2023. Epigenome-wide methylation analysis of colorectal carcinoma, adenoma and normal tissue reveals novel biomarkers addressing unmet clinical needs. Clinical Epigenetics.


### Mustafa:  
**Data basierte Beobachtungen:**  
- methylation data von 485577 Basen der verschiedenen 60 Samples   
- cg ... IDs = CpG-Messstelle (Zeilen)
- TCGA Samples ID = "Fingerabdruck" einer Gewebeprobe (Spalten)
- Inhalt der data matrix bestehend aus eine skala zwischen 0 und 1 (0= nicht methyliert, 1= vollständig methyliert). Dabei handelt es sich, um einen Beta-Wert, welcher den geschätzten Methylierungsgrad einer CpG-Stelle in der jeweiligen Probe angibt.


**Was ich untersuchen würde:**  
Wir haben 60 samples. 30 davon aus Primary solid Tumor und die anderen 30 aus Solid Tissue Normal -> Wie unterscheiden sich die methylierungsmuster zwischen diese beiden Typen von Samples? **Normal vs. Tumor**? Wo gibt es ich im vergleich eine hypermethylation bzw. eine hypomethylation? Was biologische Folge basierend auf diese unterschiede?  

**- Analysing and interpreting DNA methylation data:**  
5mC is the most common form of DNA methylation -> affects CpGs  
high levles of 5mC in CpGs -> transcriptional repression  
DNA methylation effects various biological processes  
DNA methylation as biomarkers 
  

### Sofia:
