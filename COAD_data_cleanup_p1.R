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

dat <- read.csv2("C:/Users/Sofia/Desktop/COAD/COAD_methylation_data.csv", header = F, sep = ",")
summary(dat)
