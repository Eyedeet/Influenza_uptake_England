#libraries
library(data.table)
library(haven)
library(arrow)
library(janitor)
library(lubridate)
library(ggplot2)
library(cli)
library(vroom)
library(cowplot)
library(multiwayvcov)
library(dplyr)
library(haven)

options(scipen = 999)


#file paths
data_files <- "file path for parquet files"
mydata <- "file path to save new stata files"




years <- c(2019, 2020, 2021, 2022, 2023)


# Parquet files to stata files
# Merge so that file includes binary variable on availability of hba1c result

for(i in 1:length(years)){
  
tmp <- data.table(read_parquet(paste0(data_files, "study_pop_coverage_", years[i], ".parquet")))

tmp2 <- data.table(read_parquet(paste0(data_files, "severity_final", years[i], ".parquet")))

tmp2 <- tmp2[, c( "patid", "hba1c")]

df <- merge(tmp, tmp2, by = c("patid"), all.x = T)

write_dta(df, paste0(mydata, "flu_vacc_severity", years[i], ".dta"), version = 15)

}

rm(tmp)
rm(tmp2)
rm(df)

##################################################################################
# Save new insulin data as stata files
for(i in 1:length(years)){
  
  tmp <- data.table(read_parquet(paste0(data_files, "insulin_use_", years[i], ".parquet")))
  
  write_dta(tmp, paste0(mydata, "Insulin_use_", years[i], ".dta"), version = 15)
  
}

rm(tmp)

gc()


