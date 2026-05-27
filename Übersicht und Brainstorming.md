# DNA-Methylation in colon adenocarcinoma

## Literatur: 
- [Analysing and interpreting DNA methylation data](https://github.com/datascience-mobi-2026/topic03_team05/blob/342e1437bedf8b2b5bc58cfa89a9da6178b58d1c/Analysing%20and%20interpreting%20methylation%20data.pdf)
- [DNA methylation-based classification of central nervous system tumours](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/DNA%20methylation%20classification%20of%20CNS%20tumour.pdf)
- [Critical evaluation of the Illumina MethylationEPIC BeadChip microarray for whole-genome DNA methylation profiling](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/Illumina%20MethylationEPIC%20BeadChip%20evaluation%20for%20methylation%20profiling.pdf)
- [RnBeads 2.0: comprehensive analysis of DNA methylation data](https://github.com/datascience-mobi-2026/topic03_team05/blob/68caa896ba9f31f359f10e5b2c844c3202500ba2/comprehensive%20analysis%20of%20methylation%20data.pdf)
  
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

[^7]: Overs, A., Molimard, C., Durand, J. et al. Dynamic DNA methylation changes during colorectal oncogenesis with insights from adenoma stages. Sci Rep 15, 45283 (2025).

[^8] Wang Y, Wang C, Zhong R, Wang L and Sun L: Research progress of DNA methylation in colorectal cancer (Review). Mol Med Rep 30: 154, 2024

[^9] Otília Menyhart, Dalma Müller, Balázs Győrffy, DNA methylation-mediated extracellular matrix gene silencing in colorectal cancer,
Seminars in Oncology, Volume 53, Issue 2, 2026, 152469, ISSN 0093-7754, https://doi.org/10.1016/j.seminoncol.2026.152469


### Mustafa:  
**Data basierte Beobachtungen:**  
- methylation data von 485577 Basen der verschiedenen 60 Samples   
- cg ... IDs = CpG-Messstelle (Zeilen)
- TCGA Samples ID = "Fingerabdruck" einer Gewebeprobe (Spalten)
- Inhalt der data matrix bestehend aus eine skala zwischen 0 und 1 (0= nicht methyliert, 1= vollständig methyliert). Dabei handelt es sich, um einen Beta-Wert, welcher den geschätzten Methylierungsgrad einer CpG-Stelle in der jeweiligen Probe angibt.


**Was ich untersuchen würde:**  
Wir haben 60 samples. 30 davon aus Primary solid Tumor und die anderen 30 aus Solid Tissue Normal -> Wie unterscheiden sich die 
methylierungsmuster zwischen diese beiden Typen von Samples? **Normal vs. Tumor**? Wo gibt es ich im vergleich eine hypermethylation bzw. eine hypomethylation? Was biologische Folge basierend auf diese unterschiede?  

**- Analysing and interpreting DNA methylation data:**  
5mC is the most common form of DNA methylation -> affects CpGs  
high levles of 5mC in CpGs -> transcriptional repression  
DNA methylation effects various biological processes  
DNA methylation as biomarkers 
  

### Sofia:

The following paper studies the dynamical changes of DNA methylation profile in the development of colon adenoma, showing the difference between early-stage and late-stage tumor, in comparison with a normal tissue and with colon adenocarcinoma.
Because adenoma, even being a benigne tumor, has a potential to turn into maligne tumor (adenocarcinoma), the biomarkers defined in this study allowed to build a model which defined several early oncogene methylation markers (highly correlating to the previous knowledge).

(Long story short: the study is actually very similar to our own, including, in addition to normal tissue data and adenocarcinoma, data describing the stages of tumor development).
This makes more sense to focus not on the definition of markers itself, but on the correct clustering of the data and correlation with the different tumor types.

Added: 

#[^7]: Overs, A., Molimard, C., Durand, J. et al. Dynamic DNA methylation changes during colorectal oncogenesis with insights from adenoma stages. Sci Rep 15, 45283 (2025)

Added:
[^8] Wang Y, Wang C, Zhong R, Wang L and Sun L: Research progress of DNA methylation in colorectal cancer (Review). Mol Med Rep 30: 154, 2024.

This paper is less significant for the bioinformatical research, but is still important from the perspective of presentation, giving an overview of the problem at 2024 and the practical medical purposes of the project. 

Added:
[^9] Otília Menyhart, Dalma Müller, Balázs Győrffy, DNA methylation-mediated extracellular matrix gene silencing in colorectal cancer,

26.05.26

I have added to new files to the repository. One of them is a cleaned-up version of sample sheet: here were correct spacing added, unnecessary columns removed, classes adjusted to data type (character or numeric), samples labeled and columns reordered. This sheet now is almost ready-to-work.

The second one is simply an R Studio code, which I tried to write on Github but failed for some reason :( Therefore the file includes links to both datasets, as they were used on my computer. Sorry about thet, I'll fix it later when I understand how make a link in a codespace which would be accessible for us all.

Technical issues should probably be discussed with Paul further.

Also a code for our methylation data cleanup was uploaded (the data itself cannot be uploaded because of size).

Issue: how to deal with extremely long waiting times even when the data are saved locally? Each command which changes mathylation dataset requires at least 5 min waiting in R, until it goes work.

Question: The methylation dataset includes over 3500+ rows with NAs. We could of course simply exclude them from our analysis, because total number of 450.000 makes it less than 1% data.

Hovewer, most of these rows include only 1 or 2 NAs. From my perspective, to exclude these data completely can be unproductive, because we can oversee important things.

Here and further I propose to use function na.omit for each data manipulation.







Seminars in Oncology, Volume 53, Issue 2, 2026, 152469, ISSN 0093-7754, https://doi.org/10.1016/j.seminoncol.2026.152469

Another similar article about oncogene markers.
