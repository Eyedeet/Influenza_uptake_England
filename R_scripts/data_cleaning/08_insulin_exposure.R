#read in diabetes code list and 
#keep type 1 or 2 codes only
codes_diab<-data.table(vroom(paste0(codelist_base,"diabetes_typ.csv"), col_types = c(medcodeid = "c")))
codes_diab <- codes_diab[t1 == 1 | t2 == 1]


diabetes1<-data.table(read_parquet(paste0(data_files, "diabates_raw.parquet")))
#only keep the type one or type two diabetics
diabetes1 <- diabetes1[medcodeid %chin% codes_diab$medcodeid ]
diabetes1[, obsdate :=  as.Date(obsdate, format  = "%d/%m/%Y")]
insulin1<-data.table(read_parquet(paste0(data_files, "insulin_raw.parquet")))
insulin1 <- insulin1[!is.na(condition)]
insulin1[, issuedate   :=  as.Date(issuedate  , format  = "%d/%m/%Y")]

years <- c(2019, 2020, 2021, 2022, 2023)

for(i in 1:length(years)){
  
  date_start <- paste0("01/09/", years[i])
  #filter diagnoses and prescriptions after index date
  diabetes <- diabetes1[obsdate < as.Date(date_start, format = "%d/%m/%Y")]
  diabetes[, patid := as.character(patid)]
  diabetes <- diabetes[order(patid)]
  diabetes[, ind:= seq_len(.N), by = "patid"]
  diabetes <- diabetes[ind ==1]
  diabetes[, ind := NULL] # remove duplicates
 
  
  #more than two insulin prescriptions
  insulin <- insulin1[issuedate < as.Date(date_start, format = "%d/%m/%Y")]
  insulin <- insulin[order(patid, issuedate)]
  insulin[, pres:= seq_len(.N), by = "patid"]
  insulin[, tot:= .N, by = "patid"]
  #remove only one-off prescriptions
  insulin <- insulin[tot >=2]
  insulin[, insulin := TRUE]
  insulin <- insulin[, list(patid, insulin)]
  insulin <- unique(insulin)
  insulin[, patid := as.character(patid)]
  
  #merge with diabetibcs
  pop <-   data.table(read_parquet(paste0(data_files, "pop_denom_", years[i], ".parquet")))
  pop[, patid:= as.character(patid)]
  pop1 <- merge(pop, diabetes, by = "patid", all.x= TRUE)
  pop1 <- merge(pop1, codes_diab, by = "medcodeid", all.x = T)
  pop1 <- merge(pop1, insulin, by = "patid", all.x = T)
  
  pop1 <- pop1[, list(patid, t1, t2, insulin)]
  
  write_parquet(pop1, paste0(data_files, "insulin_use_", years[i], ".parquet"))
  
  rm(insulin)
  rm(diabetes)
  rm(pop1)
}
    
  