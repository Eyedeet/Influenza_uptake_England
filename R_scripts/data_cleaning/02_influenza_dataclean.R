#####-clean the flu uptake data

#code list for flu
codelist_med <-data.table(vroom(paste0(codelist_clinical, "Fluvac_med.txt"),
                                col_types = c(medcodeid = "c")))
codelist_med <- unique(codelist_med)
codelist_med <- codelist_med[is.na(remove)]
codelist_prod <- data.table(vroom(paste0(codelist_product, "fluvac_prod.txt"),
                                  col_types = c(prodcodeid = "c")))
codelist_prod <- codelist_prod[!is.na(termfromemis)]
codelist_prod <- unique(codelist_prod)

#flu data files
flu_codes_med <- list.files(all_defines, pattern = "fluvacmed")
flu_vac_prod <- list.files(all_defines, pattern = "fluvacprod")
additional <- list.files(all_defines, pattern = "missing_medi")
additional2 <- list.files(all_defines, pattern = "missing_prod")

#extract the relevant medcodes
all_vac <- extract_codelist_med(flu_codes_med, codelist_med)
all_vac2 <- extract_codelist_med(additional, codelist_med)
nrow(all_vac) #155609931
nrow(all_vac2) #1258658
all_vac <- rbind(all_vac, all_vac2)

#cross-check with codelist and save
all(all_vac$medcodeid %in% codelist_med$medcodeid)
write_parquet(all_vac, paste0(data_files, "flu_med_raw.parquet"))
rm(all_vac, all_vac2)

#extract the relevant prodcodes
all_vac_prod <- extract_codelist_prod(flu_vac_prod, codelist_prod)
all_vac_prod2 <- extract_codelist_prod(additional2, codelist_prod)
nrow(all_vac_prod)#23987446
nrow(all_vac_prod2) #3380758
all_vac_prod <- rbind(all_vac_prod, all_vac_prod2)

#cross-check with codelist and save
all(all_vac_prod$prodcodeid %in% codelist_prod$prodcodeid)
write_parquet(all_vac_prod, paste0(data_files, "flu_prod_raw.parquet"))
rm(all_vac_prod, all_vac_prod2)

################################################################################
#cleaning the flu data
df1 <- read_parquet( paste0(data_files, "flu_med_raw.parquet"))
df1[, patid := as.character(patid)]
nrow(df1) #156868589
df2 <- read_parquet( paste0(data_files, "flu_prod_raw.parquet"))
df2[, patid := as.character(patid)] #27368204
df2[, prodcodeid:= as.character(prodcodeid)]
nrow(df2)


###adding the vaccines to the patient id
add_vaccines <- function(year, all_medcodes, all_prodcodes){
  
  #only keep the records of people in the study population
  
  script <- data.frame()
  
  pop <- read_parquet(paste0(data_files, "pop_denom_", year, ".parquet"))
  pop <- pop[, patid := as.character(patid)]
  
  script <- rbind(script, 
                  data.frame(item = "N all patients cohort", N = length(unique(pop$patid))))
  #keep patients in cohort only
  gc()
  medcodes <- all_medcodes[patid %chin% pop$patid]
  medcodes[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all medcodes define", N = nrow(medcodes)))  
  script <- rbind(script, 
                  data.frame (item = "N pat with medcodes define", N = length(unique(medcodes$patid))))
  gc()
  prodcodes <- all_prodcodes[patid %chin% pop$patid]
  prodcodes[, issuedate := as.Date(issuedate, format = "%d/%m/%Y")]
  script <- rbind(script, 
                  data.frame (item = "all prodcodes define", N = nrow(prodcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat with prodcodes define", N = length(unique(prodcodes$patid))))
  
  #define the flu seasons
  date_start <- paste0("01/09/", year)
  date_end <- paste0("28/02/", (year+1))
  
  #remove codes outside of the relevant time window
  medcodes <- medcodes[obsdate >= as.Date(date_start, format = "%d/%m/%Y") &
               obsdate <= as.Date(date_end, format = "%d/%m/%Y") ]
  medcodes <- medcodes[order(obsdate)]
  script <- rbind(script, 
                  data.frame (item = "all medcodes limited to season", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med) limited to season", N = length(unique(medcodes$patid))))
  
  prodcodes <- prodcodes[issuedate >= as.Date(date_start, format = "%d/%m/%Y") &
               issuedate <= as.Date(date_end, format = "%d/%m/%Y") ]
  prodcodes <- prodcodes[order(issuedate)]
  script <- rbind(script, 
                  data.frame (item = "all prodcodes limited to season", N = nrow(prodcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (prod) limited to season", N = length(unique(prodcodes$patid))))
  
  #remove adverse events
  medcodes <- medcodes[is.na(adv_reac)]
  script <- rbind(script, 
                  data.frame (item = "all medcodes w/o adverse events", N = nrow(medcodes)))
  script <- rbind(script, 
                  data.frame (item = "N pat (med) limited w/o adverse events", N = length(unique(medcodes$patid))))
  #add products to the medcodes
  prodcodes <- prodcodes[, obsdate := issuedate]
  prodcodes <- prodcodes[, list(patid, obsdate)]
  prodcodes[, product := 1]
  
  medcodes[is.na(given), given := 0]
  medcodes[is.na(given_lag), given_lag := 0]
  medcodes[is.na(neutral), neutral := 0]
  medcodes[is.na(declined), declined := 0]

  #summing up the same codes per day 
  tmp_filtered <- medcodes[, by=c("patid", "obsdate"), lapply(.SD, sum),
                           .SDcols = c("given", "given_lag", "neutral", "declined")]
  #add product codes
  prodcodes[, daily_codes := seq_len(.N), by = c("patid", "obsdate")]
  prodcodes <- prodcodes[daily_codes == 1]
  prodcodes[, daily_codes := NULL]

  tmp_filtered <- merge(tmp_filtered, prodcodes, by = c("patid", "obsdate"), all = T)
  #fill out NAs if patient only has prodcodes
  tmp_filtered[is.na(given), given := 0]
  tmp_filtered[is.na(given_lag), given_lag := 0]
  tmp_filtered[is.na(neutral), neutral := 0]
  tmp_filtered[is.na(declined), declined := 0]
  
  tmp_filtered <- tmp_filtered[order(patid)]
  tmp_filtered[is.na(product), product := 0]
  script <- rbind(script, 
                  data.frame (item = "all codes (wide dataset)", N = nrow(tmp_filtered)))
  script <- rbind(script, 
                  data.frame (item = "N pat (wide dataset)", N = length(unique(tmp_filtered$patid))))
  
  #identifying vaccinated status
  tmp_filtered[declined == 0 & product == 0 & neutral == 0 & (given > 0 | given_lag >0),
               status:= "vaccinated"]
  tmp_filtered[declined == 0 & product >0 & given == 0 & neutral == 0 & given_lag == 0,
               status:= "vaccinated"]
  tmp_filtered[declined == 0 & product ==0 & given == 0 & neutral > 0 & given_lag == 0,
               status:= "vaccinated"]
  tmp_filtered[neutral > 0 & given >0, status:= "vaccinated"]
  tmp_filtered[neutral > 0 & product >0, status:= "vaccinated"]
  tmp_filtered[(given > 0 | given_lag >0) & product >0, status:= "vaccinated"]
  
  #flag declined
  #declined when only declined codes or together with neutral
  tmp_filtered[neutral > 0 & declined >0, status:= "declined"]
  tmp_filtered[declined >0 & product == 0 & given == 0 & neutral == 0,
               status:= "declined"]
  #flag conflicting codes
  tmp_filtered[declined >0 & given > 0, status := "conflict"]
  tmp_filtered[declined >0 & product > 0, status := "conflict"]
  
  #flag codes with delayed vaccination alone
  tmp_filtered[declined ==0 & product == 0 & given ==0 & given_lag >0, status := "delayed"]
  
  #unvaccinated
  tmp_filtered[declined ==0 & product == 0 & given ==0 & given_lag ==0, status := "unvaccinated"]
  
  if(any(is.na(tmp_filtered$status))){
    n <- nrow(tmp_filtered[is.na(status)])
    print(paste0("Error - ", n, " unassigned vaccination statuses"))
  }
  script <- rbind(script, 
                  data.frame (item = "all codes after same-day assignment", N = nrow(tmp_filtered)))
  script <- rbind(script, 
                  data.frame (item = "N pat after same-day assingment", N = length(unique(tmp_filtered$patid))))
  script <- rbind(script, 
                  data.frame (item = "vaccinated codes", N = nrow(tmp_filtered[status == "vaccinated"])))
  script <- rbind(script, 
                  data.frame (item = "declined codes", N = nrow(tmp_filtered[status == "declined"])))
  script <- rbind(script, 
                  data.frame (item = "delayed codes", N = nrow(tmp_filtered[status == "delayed"])))
  script <- rbind(script, 
                  data.frame (item = "conflict codes", N = nrow(tmp_filtered[status == "conflict"])))
  
  write_parquet(tmp_filtered, paste0(data_files, "flu_status_", year, "_raw.parquet"))
  
  #drop declined or conflicts
  tmp_filtered <- tmp_filtered[status == "vaccinated" | status == "delayed"]
  script <- rbind(script, 
                  data.frame (item = "all dropping conflict/unvac", N = nrow(tmp_filtered)))
  script <- rbind(script, 
                  data.frame (item = "N pat after dropping conflict/unvac", N = length(unique(tmp_filtered$patid))))
  
  tmp_filtered[status == "vaccinated", dose_records := seq_len(.N), by = "patid"]
  tmp_filtered[status == "vaccinated", dose_records := rowid(patid)]
  
  tmp_filtered[status == "delayed", dose_records_del := seq_len(.N), by = "patid"]
  tmp_filtered[status == "delayed", dose_records_del := rowid(patid)]
  
  #keep the first record of vaccination
  tmp_filtered <- tmp_filtered[dose_records_del == 1 | dose_records ==1]
  
  #keep earliest date of delayed vaccination or vaccination record
  tmp1 <- tmp_filtered[status == "vaccinated", list(patid, obsdate, status)]
  tmp2 <- tmp_filtered[status == "delayed", list(patid, obsdate, status)]
  
  both <- merge(tmp1, tmp2, by = "patid", all=T)
  
  #pick earlier date if there is more than one per patient
  both[!is.na(obsdate.x) & is.na(obsdate.y), vac_date := obsdate.x ]
  both[is.na(obsdate.x) & !is.na(obsdate.y), vac_date := obsdate.y ]
  both[!is.na(obsdate.x) & !is.na(obsdate.y), vac_date := min(obsdate.x, obsdate.y)]
  script <- rbind(script, 
                  data.frame (item = "all delayed/vacc first entry", N = nrow(tmp_filtered)))
  script <- rbind(script, 
                  data.frame (item = "N pat delayed/vacc first entry", N = length(unique(tmp_filtered$patid))))
  
  #find duplicated patients
  duplicates <- both[which(duplicated(both$patid))]
  dupes <- both[patid %chin% duplicates$patid]
  dupes <- dupes[order(vac_date)]
  dupes[, num := seq_len(.N), by = "patid"]
  dupes[, num := rowid(patid)]
  dupes <- dupes[num == 1]
  
  #merge data sets
  no_dupes <- both[!patid %chin% duplicates$patid]
  no_dupes <- no_dupes[, list(patid, vac_date)]
  dupes < data.table(dupes)
  dupes <- dupes[, list(patid, vac_date)]
  all_vac <- rbind(no_dupes, dupes)
  script <- rbind(script, 
                 data.frame (item = "all codes after deduplication", N = nrow(all_vac)))
  script <- rbind(script, 
                 data.frame (item = "N pat after deduplication", N = length(unique(all_vac$patid))))
 
  #join with study pop
  pop <- pop[, .SD, .SDcols = unique(names(pop))]
  pop_new <- merge(pop, all_vac, by = "patid", all.x = T)
  pop_new[is.na(vac_date), vac_status := "unvaccinated"]
  pop_new[!is.na(vac_date), vac_status := "vaccinated"]
  
  script <- rbind(script, 
                  data.frame (item = "N pat vaccinated", N = nrow(pop_new[vac_status == "vaccinated"])))
  script <- rbind(script, 
                  data.frame (item = "N pat unvaccinated", N = nrow(pop_new[vac_status == "unvaccinated"])))
  script <- rbind(script, 
                  data.frame (item = "% pat vaccinated", N = nrow(pop_new[vac_status == "vaccinated"])/nrow(pop)))
  script <- rbind(script, 
                  data.frame (item = "% pat unvaccinated", N = nrow(pop_new[vac_status == "unvaccinated"])/nrow(pop)))
  
  #add pharmacy codes
  pharm <- data.table(read.csv(paste0(codelist_base,"/pharma_vacc.csv"), colClasses = "character"))
  pharm <- all_medcodes[medcodeid %chin% pharm$medcodeid]
  pharm <- pharm[, list(patid)]
  pharm <- unique(pharm)
  pharm[, pharm := 1]
  pop_new <-  merge(pop_new, pharm, by = "patid", all.x = T)
  
  #save output file
  write_parquet(pop_new, paste0(data_files, "flu_status_", year, ".parquet"))
  rm(dupes)
  rm(no_dupes)
  rm(pop)
  rm(all_vac)
  rm(tmp_filtered)
  gc()
  
  return(script)
  
}
  

#clean data for all cohorts
tab2019 <- add_vaccines(year = 2019, all_medcodes = df1, all_prodcodes = df2)
tab2020 <- add_vaccines(year = 2020, all_medcodes = df1, all_prodcodes = df2)
tab2021 <- add_vaccines(year = 2021, all_medcodes = df1, all_prodcodes = df2)
tab2022 <- add_vaccines(year = 2022, all_medcodes = df1, all_prodcodes = df2)
tab2023 <- add_vaccines(year = 2023, all_medcodes = df1, all_prodcodes = df2)

#document outputs
write.table(tab2019, file = paste0(doc, "cleaning_2019.txt"))
write.table(tab2020, file = paste0(doc, "cleaning_2020.txt"))
write.table(tab2021, file = paste0(doc, "cleaning_2021.txt"))
write.table(tab2022, file = paste0(doc, "cleaning_2022.txt"))
write.table(tab2023, file = paste0(doc, "cleaning_2023.txt"))
