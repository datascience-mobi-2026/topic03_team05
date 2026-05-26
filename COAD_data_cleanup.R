# Data cleanup: 1. part (samples)

samples <- read.csv2("C:/Users/Sofia/Desktop/COAD/COAD_sample_sheet.csv", header = F, sep = ",")
summary(samples)

samples$V2 == samples$V5

samples$V1 == samples$V3


samples$V4 == samples$V15

# samples without unnecessary columns (1:2, 9:14, 17)

# col 1 = col 3; col 2 = col 5; col 4 = col 15
# col 9 = no new information; col 10 = combines cols 4 and 8, no new information
# cols 11-14 = NAs; col 17 = specified in col 18 and brings no new information

s <- samples[,-c(1:2, 9:15, 17)]


num6 <- as.numeric(s$V6[-1])
class(num6)

class(s$V19)
num19 <- as.numeric(s$V19[-1])
class(num19)

num20 <- as.numeric(s$V20[-1])
class(num20)

num21 <- as.numeric(s$V21[-1])
class(num21)

num23 <- as.numeric(s$V23[-1])
class(23)

s$V24 <- sapply(s$V24, toupper)
class(s$V24)

s$V16 == s$V24


# we leave both columns 16 and 24, because they are not 100% identical

# header

# "TCGA ID","Patient ID","barcode","Sentrix ID","Sentrix position","Type","Gender","Race","Days to birth","Days to death","Days to last known alive","Vital status","Predicted Male Probability","Predicted Sex"

colnames(s) <- c("TCGA ID","Patient ID","Barcode","Sentrix ID","Sentrix position","Type","Gender","Race","Days to birth","Days to death","Days to last known alive","Vital status","Predicted Male Probability","Predicted Sex")

s <- s[-1,]

# reordering

# 1, 2, 6, 7, 14, 13, 8, 12, 9, 10, 11, 3, 4, 5

s_clean <- s[, c(1, 2, 6, 7, 14, 13, 8, 12, 9, 10, 11, 3, 4, 5)]

# numeration
# AI was asked at this step, how many of our patients have contributed as both normal and tumor tissue
# to the dataset. It was revealed, that we have 58 unique patients (24 from each side) and 2 patients, which gave 2 samples each.
# Question: should we consider these data as potential outliers from the beginning?
# Right now each samples recieves just a number between 1 and 60.

Sample <- c(1:60)
s_labeled_clean <- cbind(Sample, s_clean)

# Save
writexl::write_xlsx(s_labeled_clean, "C:/Users/Sofia/Desktop/COAD/COAD_sample_cleaned.csv.xlsx")

# Data cleanup: 2. part (data)

dat <- read.csv2("C:/Users/Sofia/Desktop/COAD/COAD_methylation_data.csv", header = T, sep = ",")
summary(dat)

# writexl::write_xlsx(dat, "C:/Users/Sofia/Desktop/COAD/data_clean.csv.xlsx")
# class(dat$TCGA.CM.6163.01A.11D.1651.05)

# names <- c("TCGA-CM-6163-01A-11D-1651-05","TCGA-A6-5666-01A-01D-1651-05","TCGA-D5-5538-01A-01D-1651-05","TCGA-A6-2680-01A-01D-1407-05","TCGA-CM-6674-01A-11D-1837-05","TCGA-CA-5256-01A-01D-1407-05","TCGA-G4-6320-01A-11D-1721-05","TCGA-AY-6197-01A-11D-1721-05","TCGA-A6-6140-01A-11D-1772-05","TCGA-A6-6651-01A-21D-1837-05","TCGA-D5-6924-01A-11D-1926-05","TCGA-CM-6676-01A-11D-1837-05","TCGA-AY-6196-01A-11D-1721-05","TCGA-AD-6548-01A-11D-1837-05","TCGA-CA-6715-01A-21D-1837-05","TCGA-A6-5659-01A-01D-1651-05","TCGA-A6-6137-01A-11D-1772-05","TCGA-G4-6315-01A-11D-1721-05","TCGA-CM-6164-01A-11D-1651-05","TCGA-AZ-4615-01A-01D-1407-05","TCGA-AA-3489-01A-21D-1837-05","TCGA-G4-6588-01A-11D-1772-05","TCGA-D5-6931-01A-11D-1926-05","TCGA-G4-6586-01A-11D-1772-05","TCGA-AU-3779-01A-01D-1721-05","TCGA-CA-5796-01A-01D-1651-05","TCGA-CK-6746-01A-11D-1837-05","TCGA-AZ-4313-01A-01D-1407-05","TCGA-F4-6854-01A-11D-1926-05","TCGA-D5-7000-01A-11D-1926-05","TCGA-AA-3655-11A-01D-1721-05","TCGA-AA-3697-11A-01D-1721-05","TCGA-AZ-6598-11A-01D-1772-05","TCGA-A6-2682-11A-01D-1551-05","TCGA-G4-6311-11A-01D-1721-05","TCGA-G4-6298-11A-01D-1721-05","TCGA-G4-6625-11A-01D-1772-05","TCGA-A6-2684-11A-01D-1551-05","TCGA-G4-6322-11A-01D-1721-05","TCGA-AA-3506-11A-01D-1407-05","TCGA-AA-3492-11A-01D-1407-05","TCGA-A6-2671-11A-01D-1551-05","TCGA-G4-6314-11A-01D-1721-05","TCGA-A6-2680-11A-01D-1551-05","TCGA-AZ-6601-11A-01D-1772-05","TCGA-A6-5667-11A-01D-1721-05","TCGA-A6-2686-11A-01D-1551-05","TCGA-AA-3509-11A-01D-1407-05","TCGA-A6-2681-11A-01D-1551-05","TCGA-AA-3494-11A-01D-1407-05","TCGA-AA-3495-11A-01D-1407-05","TCGA-AA-3660-11A-01D-1721-05","TCGA-AA-3712-11A-01D-1721-05","TCGA-AZ-6599-11A-01D-1772-05","TCGA-AZ-6600-11A-01D-1772-05","TCGA-AA-3488-11A-01D-1407-05","TCGA-G4-6320-11A-01D-1721-05","TCGA-A6-2675-11A-01D-1721-05","TCGA-A6-2685-11A-01D-1551-05","TCGA-G4-6295-11A-01D-1721-05")

# names == s_labeled_clean$`TCGA ID`
# s_labeled_clean$`TCGA ID`

# quick research showed tht both vectors are completely idendical and even more, the - signs were
# just occasionally transformed into . while dataset was read by R.
# This means, we can apply the sequence o samples from our sample dataset on this dataset directly.

# To make our life easier, we will not use heavy and complicated patient naming system for our dataset,
# but we will exchange it to the sample numbers labeled in the 1. dataset. This allows to reach the patient
# number at any moment, without making work in R too complicated.

colnames(dat) <- c("CG", 1:60)
summary(dat)

# many NAs!!!

class(dat$`1`)

library(dplyr)

dat <- dat %>%
  mutate(across(-1, ~ as.numeric(as.character(.x))))


str(dat)

# NA rows
which(!complete.cases(dat))

#how many?!
sum(!complete.cases(dat))

# 3504 rows include at least 1 NA!

# how they look like?
dat[!complete.cases(dat), ]
dat <- read.csv2("C:/Users/Sofia/Desktop/COAD/COAD_methylation_data.csv", header = F, sep = ",")
summary(dat)
