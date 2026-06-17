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

options(scipen = 999)


#file paths
data_files <- "/data/"
pop_denom <- 
prac_denom <- 
codelist_base <- "/codelists/"
codelist_clinical <- "/codelists/clinical/"
codelist_product <- "/codelists/product/"
doc <- 
imd_prac <- 
imd_pat <- 
ons_mort <-
hes_data <-
hes_op <-
result_files <- "/results/"
graph_files <- "/graphs/"


#define data
all_defines <-
flu_med1 <- 
hba1c_categories <- "/codelists/hba1c_categories.txt"

#dictionaries
med_dictionary <- 
prod_dictionary <- 
linkage <- 
bmi_lookup <- 

#codelist extractor
#medcodes
extract_codelist_med <- function(files, codelist){
  
  for(i in 1:length(files)){
    if(i == 1){

      df <- data.table(vroom(paste0(all_defines, files[[1]]), 
                             col_types = c(medcodeid = "c", patid = "c")))
      df <- df[, list(patid, pracid, obsdate, enterdate, medcodeid, value, numunitid)]
      df[, medcodeid := as.character(medcodeid)]
      df <-merge(df, codelist, by = "medcodeid")
    }
    else{
      tmp <- data.table(vroom(paste0(all_defines, files[[i]]), 
                              col_types = c(medcodeid = "c", patid = "c")))
      tmp <- tmp[, list(patid, pracid, obsdate, enterdate, medcodeid, value, numunitid)]
      tmp[, medcodeid := as.character(medcodeid)]
      tmp <-merge(tmp, codelist, by = "medcodeid")
      df <- rbind(df, tmp)
    }
  }
  
  return(df)
}

#product codes
extract_codelist_prod <- function(files, codelist){
  
  for(i in 1:length(files)){
    if(i == 1){
      
      df <- data.table(vroom(paste0(all_defines, files[[1]]), 
                              col_types = c(prodcodeid = "c", patid = "c")))
      df <- df[, list(patid, pracid, issuedate, enterdate, prodcodeid)]
      df <-merge(df, codelist, by = "prodcodeid", all.y = T )
    }
    else{
      tmp <- data.table(vroom(paste0(all_defines, files[[i]]), 
                              col_types = c(prodcodeid = "c", patid = "c")))
      tmp <- tmp[, list(patid, pracid, issuedate, enterdate, prodcodeid)]
      tmp[, prodcodeid := as.character(prodcodeid)]
      tmp <-merge(tmp, codelist, by = "prodcodeid", all.y = T )
      df <- rbind(df, tmp)
    }
  }
  
  return(df)
}

##extracting function for all code lists
comorb_extract <- function(codelist, pattern_name){
  #prepare the code list
  codelist[, medcodeid := as.character(medcodeid)]
  codelist <- codelist[, list(medcodeid)]
  codelist[, condition := pattern_name]
  codelist <- unique(codelist)
  
  #extract the information from the define and save it as parquet file
  
  files <- list.files(all_defines, pattern = pattern_name)
  additional <- list.files(all_defines, pattern = "missing_medi")
  all1 <- extract_codelist_med(files, codelist)
  all2 <- extract_codelist_med(additional, codelist)
  print(nrow(all1))
  print(nrow(all2))
  all <- rbind(all1, all2)
  n <- (nrow(all))
  write_parquet(all, paste0(data_files, pattern_name, "_raw.parquet"))
  rm(all)
  gc()
  return(paste0(n, " ", pattern_name, " codes have been extracted"))
  
}

##extracting function for all code lists
comorb_extract_aet <- function(codelist, name){
  #prepare the code list
  codelist[, medcodeid := as.character(medcodeid)]
  codelist <- codelist[, list(medcodeid)]
  codelist[, condition := name]
  codelist <- unique(codelist)
  
  #extract the information from the parqut and save it as parquet file
  tmp <- data.table(read_parquet(paste0(data_files, "chronic_liver_severities.parquet")))
  tmp <- tmp[, -c("condition")]
  tmp <- merge(tmp, codelist, by = "medcodeid", all.y = T)
  write_parquet(tmp, paste0(data_files, name, "_raw.parquet"))
  n <- nrow(tmp)
  rm(tmp)
  gc()
  return(paste0(n, " ", name, " codes have been extracted"))
  
}





prod_extract <- function(codelist, pattern_name){
  #prepare the code list
  codelist[, prodcodeid := as.character(prodcodeid)]
  codelist <- codelist[, list(prodcodeid)]
  codelist[, condition := pattern_name]
  codelist <- unique(codelist)
  
  #extract the information from the define and save it as parquet file
  files <- list.files(all_defines, pattern = pattern_name)
  additional <- list.files(all_defines, pattern = "missing_product")
  all1 <- extract_codelist_prod(files, codelist)
  all2 <- extract_codelist_prod(additional, codelist)
  print(nrow(all1))
  print(nrow(all2))
  all <- rbind(all1, all2)
  n <- (nrow(all))
  write_parquet(all, paste0(data_files, pattern_name, "_raw.parquet"))
  rm(all)
  gc()
  return(paste0(n, " ", pattern_name, " codes have been extracted"))
  
}


#functions for data cleaning
condition_by_flu_season <- function(year, all_medcodes, name, inputfile, lookback){
  
  script <- data.frame()
  
  pop <- data.table(read_parquet(paste0(data_files, inputfile, year, ".parquet")))
  pop <- pop[, patid := as.character(patid)]
  script <- rbind(script, 
                  data.frame(item = "N all patients cohort", N = length(unique(pop$patid))))
  
  #keep patients in cohort only
  medcodes <- all_medcodes[,patid := as.character(patid)]
  medcodes <- medcodes[patid %chin% pop$patid]
  medcodes[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all medcodes define", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat with medcodes define", N = length(unique(medcodes$patid))))
  
  #define the flu seasons
  date_start <- paste0("01/09/", year)
  #ensure that the condition was recorded before the start of the flu season
  medcodes <- medcodes[obsdate < as.Date(date_start, format = "%d/%m/%Y")]
  medcodes <- medcodes[order(obsdate, decreasing = T)]
  medcodes <-   medcodes[, num := seq_len(.N), by = "patid"]
  
  #filter out by look back period
  if(!is.na(lookback)){
    medcodes <- medcodes[obsdate >=  (as.Date(date_start, format = "%d/%m/%Y") - years(lookback))]
    
  }


  #keep the last diagnosis
  medcodes <- medcodes[ num ==1]
  script <- rbind(script, 
                  data.frame (item = "all medcodes before season", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med)  before season", N = length(unique(medcodes$patid))))
  
  medcodes[, date := obsdate]
  medcodes <- medcodes[, list(patid, date)]
  pop <- merge(pop, medcodes, by = "patid", all.x = T)
  pop[!is.na(date), condition := 1]
  
  #define who is a vulnerable group under 65 and who has it as a co morbidity
  pop[(year-yob) >=65 & !is.na(date),status := "comorbidity"]
  pop[(year-yob) < 65 & !is.na(date), status := "risk_group"]
  
  script <- rbind(script, 
                  data.frame (item = "comorb >= 65 (%)",
                              N = nrow(pop[status == "comorbidity"])/
                                nrow(pop[(year-yob) >=65])))
  script <- rbind(script, 
                  data.frame (item = "risk group <65 (%)", N = nrow(pop[status == "risk_group"])/
                                nrow(pop[(year-yob) <65])))
  columns <- colnames(pop)
  colnames(pop) <- c(columns[1:(length(columns)-3)], paste0(name, "_date"), name,
                     paste0(name, "_status"))
  
  write_parquet(pop, paste0(data_files, "vacc_fluriskgroup_", year, ".parquet"))
  rm(pop)
  gc()
  
  return(script)
}
condition_by_flu_season_flex <- function(year, all_medcodes, name, inputfile, lookback, output_name){
  
  script <- data.frame()
  
  pop <- data.table(read_parquet(paste0(data_files, inputfile, year, ".parquet")))
  pop <- pop[, patid := as.character(patid)]
  script <- rbind(script, 
                  data.frame(item = "N all patients cohort", N = length(unique(pop$patid))))
  
  #keep patients in cohort only
  medcodes <- all_medcodes[,patid := as.character(patid)]
  medcodes <- medcodes[patid %chin% pop$patid]
  medcodes[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all medcodes define", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat with medcodes define", N = length(unique(medcodes$patid))))
  
  #define the flu seasons
  date_start <- paste0("01/09/", year)
  #ensure that the condition was recorded before the start of the flu season
  medcodes <- medcodes[obsdate < as.Date(date_start, format = "%d/%m/%Y")]
  medcodes <- medcodes[order(obsdate, decreasing = T)]
  medcodes <-   medcodes[, num := seq_len(.N), by = "patid"]
  
  #filter out by look back period
  if(!is.na(lookback)){
    medcodes <- medcodes[obsdate >=  (as.Date(date_start, format = "%d/%m/%Y") - years(lookback))]
    
  }
  
  #keep the last diagnosis
  medcodes <- medcodes[ num ==1]
  script <- rbind(script, 
                  data.frame (item = "all medcodes before season", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med)  before season", N = length(unique(medcodes$patid))))
  
  medcodes[, date := obsdate]
  medcodes <- medcodes[, list(patid, date)]
  pop <- merge(pop, medcodes, by = "patid", all.x = T)
  pop[!is.na(date), condition := 1]
  
  #define who is a vulnerable group under 65 and who has it as a co morbidity
  pop[(year-yob) >=65 & !is.na(date),status := "comorbidity"]
  pop[(year-yob) < 65 & !is.na(date), status := "risk_group"]
  
  script <- rbind(script, 
                  data.frame (item = "comorb >= 65 (%)",
                              N = nrow(pop[status == "comorbidity"])/
                                nrow(pop[(year-yob) >=65])))
  script <- rbind(script, 
                  data.frame (item = "risk group <65 (%)", N = nrow(pop[status == "risk_group"])/
                                nrow(pop[(year-yob) <65])))
  columns <- colnames(pop)
  colnames(pop) <- c(columns[1:(length(columns)-3)], paste0(name, "_date"), name,
                     paste0(name, "_status"))


  write_parquet(pop, paste0(data_files, output_name, year, ".parquet"))
  
  return(script)
}

condition_by_flu_season_prod <- function(year, all_prodcodes, name, inputfile, lookback){
  
  script <- data.frame()
  
  pop <- data.table(read_parquet(paste0(data_files, inputfile, year, ".parquet")))
  pop <- pop[, patid := as.character(patid)]
  script <- rbind(script, 
                  data.frame(item = "N all patients cohort", N = length(unique(pop$patid))))
  
  #keep patients in cohort only
  all_prodcodes <- all_prodcodes[,patid := as.character(patid)]
  medcodes <- all_prodcodes[patid %chin% pop$patid]
  medcodes[, issuedate := as.Date(issuedate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all medcodes define", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat with medcodes define", N = length(unique(medcodes$patid))))
  
  #define the flu seasons
  date_start <- paste0("01/09/", year)
  #ensure that the condition was recorded before the start of the flu season
  medcodes <- medcodes[issuedate < as.Date(date_start, format = "%d/%m/%Y")]
  medcodes <- medcodes[order(issuedate, decreasing = T)]
  medcodes <-   medcodes[, num := seq_len(.N), by = "patid"]
  
  #filter out by look back period
  if(!is.na(lookback)){
    if (lookback==0.5) {
      medcodes <- medcodes[issuedate >=  (as.Date(date_start, format = "%d/%m/%Y") - months(6))]
    } else {
      medcodes <- medcodes[issuedate >=  (as.Date(date_start, format = "%d/%m/%Y") - years(lookback))]
    }
  }
  
  #keep the last diagnosis
  medcodes <- medcodes[ num ==1]
  script <- rbind(script, 
                  data.frame (item = "all medcodes before season", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med)  before season", N = length(unique(medcodes$patid))))
  
  medcodes[, date := issuedate]
  medcodes <- medcodes[, list(patid, date)]
  pop <- merge(pop, medcodes, by = "patid", all.x = T)
  pop[!is.na(date), condition := 1]
  
  #define who is a vulnerable group under 65 and who has it as a co morbidity
  pop[(year-yob) >=65 & !is.na(date),status := "comorbidity"]
  pop[(year-yob) < 65 & !is.na(date), status := "risk_group"]
  
  script <- rbind(script, 
                  data.frame (item = "comorb >= 65 (%)",
                              N = nrow(pop[status == "comorbidity"])/
                                nrow(pop[(year-yob) >=65])))
  script <- rbind(script, 
                  data.frame (item = "risk group <65 (%)", N = nrow(pop[status == "risk_group"])/
                                nrow(pop[(year-yob) <65])))
  columns <- colnames(pop)
  colnames(pop) <- c(columns[1:(length(columns)-3)], paste0(name, "_date"), name,
                     paste0(name, "_status"))

  write_parquet(pop, paste0(data_files, "vacc_fluriskgroup_", year, ".parquet"))
  
  return(script)
}


#extraction file to define the Hb1Ac
Hb1Ac_by_flu_season_flex <- function(year, all_medcodes, inputfile, lookback, output_name){
  
  codes <- data.table(vroom(hba1c_categories), col_types = c(medcodeid = "c"))
  codes$good = NA
  codes$good[is.na(codes$value) & is.na(codes$borderline) & is.na(codes$high_risk)] = 1
  
  script <- data.frame()
  
  pop <- data.table(read_parquet(paste0(data_files, inputfile, year, ".parquet")))
  pop <- pop[, patid := as.character(patid)]
  script <- rbind(script, 
                  data.frame(item = "N all patients cohort", N = length(unique(pop$patid))))
  
  #keep patients in cohort only
  medcodes <- all_medcodes[,patid := as.character(patid)]
  medcodes <- medcodes[patid %chin% pop$patid]
  medcodes[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all medcodes define", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat with medcodes define", N = length(unique(medcodes$patid))))
  
  #define the flu seasons
  date_start <- paste0("01/09/", year)
  
  #ensure that the condition was recorded before the start of the flu season
  medcodes <- medcodes[obsdate < as.Date(date_start, format = "%d/%m/%Y")]
  medcodes <- medcodes[order(obsdate, decreasing = T)]
  medcodes <- medcodes[, num := seq_len(.N), by = "patid"]
  
  #filter out by look back period
  if(!is.na(lookback)){
    medcodes <- medcodes[obsdate >=  (as.Date(date_start, format = "%d/%m/%Y") - years(lookback))]
  }
  
  # create table of individuals with record in past year populate with final levels
  med_merge = unique(medcodes[, list(patid)])
  
  # # create table of counts for numunitid
  # numunit_counts_overall = table(all_medcodes$numunitid)
  # 
  # # restrict to those used at least 100 times
  # numunit_counts_overall = numunit_counts_overall[numunit_counts_overall>=100]
  # numunit_counts_overall_summary = data.frame(numunit_counts_overall)
  # names(numunit_counts_overall_summary) = c("numunitid", "count")
  # 
  # # merge with lookup
  unit_lookup <- data.table(vroom(bmi_lookup))
  # unit_crossref = data.table(merge(numunit_counts_overall_summary, unit_lookup, by="numunitid", all.x=T))
  # unit_crossref = unit_crossref[order(count, decreasing = T)]
  
  #% : 1, 2, 355, 849, 1043, 18302, 22820	,1192	, 1396	1570	1655	1748
  percent_list = c(1,2,355,849,1043,18302,22820, 1192, 1396, 1570, 1655, 1748, 
                   912, 2161, 1594, 2758, 1844, 860, 1282, 6427, 3411, 9667, 
                   2990, 6221, 3795, 1905, 246)
  # unit_lookup[numunitid %in% percent_list,]
  
  #mmol/mol: 879, 892, 1675, 2321, 28349	27475	27318	23886	19991	19983	16363	11001		220
  mmol_mol_list = c(879, 892, 1675, 2321, 28349, 27475, 27318, 23886, 19991, 19983,
                    16363, 11001, 220, 
                    1031, 916, 917, 2824, 219, 6210, 2985, 2321, 9116, 2979)
  # unit_lookup[numunitid %in% mmol_mol_list,]
  
  #coded thresholds: 733, 1697, 3554 + 4204, 3542, 6557
  coded_list = c(733, 1697, 3554, 
                 4204, 3542, 6557)
  # unit_lookup[numunitid %in% coded_list,]
  # unit_crossref[,assigned := numunitid %in% c(mmol_mol_list, percent_list, coded_list)]
  
  # determine whether assigned
  codes[, medcodeid:= as.character(medcodeid)]
  medcodes <- merge(medcodes, codes, by = "medcodeid", all.x = T)
  medcodes <- medcodes[, assigned := (good==1) | (high_risk==1) | (borderline==1) |
                         (numunitid %in% percent_list & value.x <= 62) |
                         (numunitid %in% mmol_mol_list & value.x <= 250) |
                         (numunitid %in% coded_list)]
  # proportion assigned
  print(sum(medcodes$assigned, na.rm=T)/nrow(medcodes))
  
  # limit to those assigned
  medcodes = medcodes[assigned==TRUE]
  medcodes <- medcodes[order(obsdate, decreasing = T)]
  medcodes <- medcodes[, num_final := seq_len(.N), by = "patid"]
  
  # set patids without assignable record as ambiguous
  med_merge[, final_hba1c := NA]
  med_merge$final_hba1c = as.character(med_merge$final_hba1c)
  med_merge[!patid %in% unique(medcodes$patid), final_hba1c := "ambiguous"]
  print(table(med_merge$final_hba1c))
  
  #add date corresponding to most recent record among assigned
  medcodes <- medcodes[, max_obs := max(obsdate), by = "patid"]

  #keep observations recorded on date of most recent observation
  medcodes <- medcodes[obsdate==max_obs]
  
  #create subsets of coded vs numeric records
  med0 <- medcodes[good == 1]
  med1 <- medcodes[high_risk == 1]
  med2 <- medcodes[borderline == 1]
  med3 <- medcodes[is.na(high_risk) & is.na(borderline) & is.na(good)]
  
  # percent
  med3a <- med3[numunitid %in% percent_list]
  med3a[value.x <7, good := 1]
  med3a[value.x >=7 & value.x <=10, borderline := 1]
  med3a[value.x > 10, high_risk := 1]
  med3a[value.x > 62, high_risk := NA] #remove unrealistic value
  
  #add coded thresholds
  med3b <- med3[numunitid %in% coded_list ]
  med3b[numunitid == 733 | numunitid == 3542, good := 1]
  med3b[numunitid == 1697 | numunitid == 4204, borderline := 1]
  med3b[numunitid == 3554 | numunitid == 6557, high_risk := 1]

  #mmol per mol
  med3c <- med3[numunitid %in% mmol_mol_list]
  med3c[value.x <53, good := 1]
  med3c[value.x >=53 & value.x <=86, borderline := 1]
  med3c[value.x > 86, high_risk := 1]
  med3c[value.x > 250, high_risk := NA] #remove unrealistic high values
  
  med3 <- rbind(med3a, med3b, med3c)
  med3 <- med3[!is.na(good) | !is.na(borderline) | !is.na(high_risk)]
  rm(med3a, med3b, med3c)
  
  med <- rbind(med0, med1, med2, med3)
  
  #count records by patid
  med[good == 1, N_good:= .N, by = "patid"]
  med[borderline == 1, N_border:= .N, by = "patid"]
  med[high_risk == 1, N_high:= .N, by = "patid"]
  
  med <- unique(med[, list(patid, N_good, N_border, N_high)])
  med[!is.na(N_good), good_hba1c:= 1]
  med[!is.na(N_border), borderline_hba1c := 1]
  med[!is.na(N_high), high_hba1c:= 1]
  
  #create list of unique patids
  med_merge = merge(med_merge, med[good_hba1c==1,c("patid", "good_hba1c")], by="patid", all.x=T)
  med_merge = merge(med_merge, med[borderline_hba1c==1,c("patid", "borderline_hba1c")], by="patid", all.x=T)
  med_merge = merge(med_merge, med[high_hba1c==1,c("patid", "high_hba1c")], by="patid", all.x=T)
  
  #count conflicts
  med_merge <- med_merge[, count := good_hba1c+borderline_hba1c+high_hba1c]
  print(sum(med_merge$count>1, na.rm=T))
  
  #set individuals with high and borderline/good to high
  med_merge[!is.na(high_hba1c) & !is.na(borderline_hba1c), borderline_hba1c := NA] 
  med_merge[!is.na(high_hba1c) & !is.na(good_hba1c), good_hba1c := NA] 
  
  #set individuals with borderline and good to borderline
  med_merge[!is.na(borderline_hba1c) & !is.na(good_hba1c), good_hba1c := NA] 

  #re-count conflicts
  med_merge <- med_merge[, count := good_hba1c+borderline_hba1c+high_hba1c]
  print(sum(med_merge$count>1, na.rm=T))
  
  #assign final levels
  med_merge[good_hba1c==1, final_hba1c:="good"]
  med_merge[borderline_hba1c==1, final_hba1c:="borderline"]
  med_merge[high_hba1c==1, final_hba1c:="high"]
  print(table(med_merge$final_hba1c))
  print(nrow(med_merge)==length(unique(med_merge$patid)))
  
  med <- med_merge[, list(patid, good_hba1c, borderline_hba1c, high_hba1c, final_hba1c)]
  script <- rbind(script, 
                  data.frame (item = "all medcodes before season", N = nrow(med)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med)  before season", N = length(unique(med$patid))))
  
  #remove initial hba1c flag
  pop[, hba1c_date  := NULL]
  pop[, hba1c_status  := NULL]
  pop <- merge(pop, med, by = "patid", all.x = T)
  
  write_parquet(pop, paste0(data_files, output_name, year, ".parquet"))
  
  return(script)
}
