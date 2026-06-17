#---adding RTI data
all_pop <- list.files(data_files, pattern = "vacc_fluriskgroup_" )
years <- c(2019, 2020, 2021, 2022, 2023)
 
#any hospital admission in the last year
hes_admissions <- data.table(vroom(paste0(hes_data, "hes_hospital_22_001750_DM.txt"),  col_types = c(patid = "c")))
hes_admissions[,admidate := as.Date(admidate, format = "%Y-%m-%d") ]
 
for(i in 1:length(years)){
   
  tmp <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_", years[i],".parquet")))
   
  #keep only hospital admissions between 1 September of the starting year 
  #and 31 August the previous year
  date_start <- as.Date(paste0("31/08/", years[i]-1), format = "%d/%m/%Y")
  end_date <- as.Date(paste0("01/09/", years[i]), format = "%d/%m/%Y")
  ly_ad <- hes_admissions[admidate  >= date_start & admidate  < end_date]
  ly_ad <- ly_ad[, list(patid)]
  ly_ad[, hosp_adm_ly := 1]
  ly_ad <- unique(ly_ad)
   
  tmp1 <- merge(tmp, ly_ad, by = "patid", all.x = T)
   
  print(nrow(tmp)==nrow(tmp1))
   
  write_parquet(tmp1, paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet"))
   
  rm(tmp)
  rm(tmp1)
  rm(ly_ad)
   
}
 
rm(hes_admissions)
gc()

#any previous hospital admission in the last 10 years for ARI
hes_diag <- data.table(vroom(paste0(hes_data, "hes_diagnosis_hosp_22_001750_DM.txt"),
                              col_types = c(patid = "c")))
 
#COVID
covid1 <- hes_diag[ICD %chin% c("U07.1", "U07.2")]
 
#upper ARI: J00-J06
#lower ARI: J20-22
#covid
#influenza and pneumonia: J09-J18
hes_diag[, ICD := substr(ICD, 1, 3)]
all_res_codes <- c("J00", "J01","J02", "J03", "J04", "J05", "J06", "J20",
                    "J21", "J22", "J09", "J10", 
                    "J11", "J12", "J13", "J14", "J15", "J16", "J17", "J18")
#keep only codes for ARI
hes_diag2<-hes_diag[ICD %chin% all_res_codes]
#merge
hes_diag <- rbind(hes_diag2, covid1)

 
new_pop <- list.files(data_files, pattern = "vacc_fluriskgroup_HES_")
 
for(i in 1:length(years)){
   
  tmp <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet")))
   
  #keep only ARI admissions in the last 10 years from the 1 September of the starting year 
  #and 31 August ten years ago
  date_start <- as.Date(paste0("31/08/", years[i]-10), format = "%d/%m/%Y")
  end_date <- as.Date(paste0("01/09/", years[i]), format = "%d/%m/%Y")
   
  #diagnoses
  diag_10y <- hes_diag[admidate  >= date_start & admidate  < end_date]
  diag_10y <- diag_10y[, list(patid)]
  diag_10y[, ARI_10y := 1]
  diag_10y <- unique(diag_10y)
   
  tmp1 <- merge(tmp, diag_10y, by = "patid", all.x = T)
   
  print(nrow(tmp)==nrow(tmp1))
   
  write_parquet(tmp1, paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet"))
   
  rm(tmp1)
  rm(tmp)
  rm(diag_10y)
}
 
rm(hes_diag)
gc()