
### 1. Set working directory
setwd("C:/Users/nyamk/Desktop/BEAST/Project")

### 2. read csv file downloaded from mammal diversity database in there version 2.4 used but know 2.5 is available specimen numbers are same but it is better to download new version 

mdd <- read.csv("MDD_v2.4_6871species.csv", stringsAsFactors = FALSE)

### 3. Subset runinants 

ruminantia_mdd <- subset(mdd, suborder == "Ruminantia")

nrow(ruminantia_mdd) ### 240 specimens 


