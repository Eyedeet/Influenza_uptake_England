################################################################################
#uptake study
#health condition 18-49, 50-65, 65-115

years <- c(2019, 2020, 2021, 2022, 2023)

for(i in 1:length(years)){
  
  tmp1 <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet")))
  tmp1 <- tmp1 [, c( "patid",  "pracid",  "gender",  "yob",  "dob",  "region" ,
                     "start_fu","end_fu",  "vac_date", "vac_status" ,  "pharm",           
                     "diabetes",  "heart", "liver",  "lung", "kidney",  "asplenia",   
                     "cns",  "asthma" , "immuno_sup",
                     "hosp_adm_ly", "ARI_10y", 
                     "HES_OP_1819_count", "HES_OP_1819_binary", "HES_OP_1920_count", "HES_OP_1920_binary",
                     "HES_OP_2021_count", "HES_OP_2021_binary", "HES_OP_2122_count", "HES_OP_2122_binary",
                     "HES_OP_2223_count", "HES_OP_2223_binary")]
  tmp2 <- data.table(read_parquet(paste0(data_files, "severity_final", years[i], ".parquet")))
  tmp2 <- tmp2[, c( "patid",   "retinopathy" ,  "neuropathy",  "liver_transplant" ,
                      "cirrhosis", "varices", "steatosis", "Alc_1", "Alc_2", "Viral_1",
                     "Viral_2", "GreenBook", "good_hba1c", "borderline_hba1c", "high_hba1c", "final_hba1c")]
  tmp3 <- data.table(read_parquet(paste0(data_files, "BMI_", years[i], ".parquet")))
  tmp4 <- data.table(read_parquet(paste0(data_files, "ethnicity_", years[i], ".parquet")))
  tmp4 <- tmp4[, list(patid, ethnicity_5)]
  tmp5 <- data.table(read_parquet(paste0(data_files, "insulin_use_", years[i], ".parquet")))

  print(years[i])
  print("Check row count = number of unique patients")
  print(paste0("tmp1: ", nrow(tmp1)==length(unique(tmp1$patid))))
  print(paste0("tmp2: ", nrow(tmp2)==length(unique(tmp2$patid))))
  print(paste0("tmp3: ", nrow(tmp3)==length(unique(tmp3$patid))))
  print(paste0("tmp4: ", nrow(tmp4)==length(unique(tmp4$patid))))
  print(paste0("tmp5: ", nrow(tmp5)==length(unique(tmp5$patid))))
  
  #combine different data cleaning files
  df <- merge(tmp1, tmp2, by = c("patid"), all.x = T)
  df <- merge(df, tmp3, by = c("patid"), all.x = T)
  df <- merge(df, tmp4, by = c("patid"), all.x = T)
  df <- merge(df, tmp5, by = c("patid"), all.x = T)
  print(nrow(df))
  print(paste0("df: ", nrow(df)==length(unique(df$patid))))
  
  df <- unique(df)   
  print(nrow(df))
  
  #region
  df[, region := factor(region, levels= 1:9, 
                        labels = c("North East", "North West",
                                   "Yorkshire & The Humber", "East Midlands", "West Midlands",
                                   "East of England", "London", "South East", "South West"))]
  #gender
  df[, gender:= factor(gender, levels = 1:3, labels = c("Male", "Female", "Indetermined"))]
  
  #ethnicity
  df[is.na(ethnicity_5), ethnicity_5:= 5]
  df[, ethnicity_5 := factor(ethnicity_5, levels = 0:5, labels = c("White", "Asian", "Black", 
                                                                   "Other", "Mixed","Unkown"))]
  
  #define age groups
  df[, age := (years[i]-yob)]
  df[age <40, age_group := "<40"]
  df[age >= 40 & age <50 , age_group := "40-49"]
  df[age >= 50 & age <65, age_group := "50-64"]
  df[age >= 65 & age <70, age_group := "65-69"]
  df[age >=70, age_group := ">=70"]

  #if people are under 50 in 2020, 2021, and 2022, keep only those with underlying health condition
  if(years[i] == 2020 | years[i] == 2021 |  years[i] == 2022) {
    df <- df[((diabetes == 1 | heart == 1 | liver ==1 | kidney ==1 | asplenia == 1 |
                lung == 1 | cns == 1 | asthma == 1 | sev_obesity == 1 | immuno_sup == 1) & age <50) |
               age >=50]
    
  } else {
    #if people are under 65 in 2018, 2019, and 2023, keep only those with underlying health condition
    df <- df[((diabetes == 1 | heart == 1 | liver ==1 | kidney ==1 | asplenia == 1 |
                 lung == 1 | cns == 1 | asthma == 1 | sev_obesity == 1 | immuno_sup == 1) & age <65) |
               age >=65]
  }
  print(nrow(df))
  
  #clean up risk groups
  df[, diabetes := ifelse(is.na(diabetes), 0, diabetes)]
  df[, heart := ifelse(is.na(heart), 0, heart)]
  df[, liver := ifelse(is.na(liver), 0, liver)]
  df[, lung := ifelse(is.na(lung), 0, lung)]
  df[, kidney := ifelse(is.na(kidney), 0, kidney)]
  df[, asplenia := ifelse(is.na(asplenia), 0, asplenia)]
  df[, cns := ifelse(is.na(cns), 0, cns)]
  df[, asthma := ifelse(is.na(asthma), 0, asthma)]
  df[, immuno_sup := ifelse(is.na(immuno_sup), 0, immuno_sup)]
  df[, sev_obesity := ifelse(is.na(sev_obesity), 0, sev_obesity)]
  df[, high_hba1c := ifelse(is.na(high_hba1c), 0, high_hba1c)]
  df[, borderline_hba1c := ifelse(is.na(borderline_hba1c), 0, borderline_hba1c)]
  df[, retinopathy := ifelse(is.na(retinopathy), 0, retinopathy)]
  df[, neuropathy := ifelse(is.na(neuropathy), 0, neuropathy)]
  df[, liver_transplant := ifelse(is.na(liver_transplant), 0, liver_transplant)]
  df[, retinopathy := ifelse(is.na(retinopathy), 0, retinopathy)]
  df[, cirrhosis := ifelse(is.na(cirrhosis), 0, cirrhosis)]
  df[, varices := ifelse(is.na(varices), 0, varices)]
  df[, steatosis := ifelse(is.na(steatosis), 0, steatosis)]
  df[, Alc_1 := ifelse(is.na(Alc_1), 0, Alc_1)]
  df[, Alc_2 := ifelse(is.na(Alc_2), 0, Alc_2)]
  df[, Viral_1 := ifelse(is.na(Viral_1), 0, Viral_1)]
  df[, Viral_2 := ifelse(is.na(Viral_2), 0, Viral_2)]
  df[, GreenBook := ifelse(is.na(GreenBook), 0, GreenBook)]
  df[, hosp_adm_ly := ifelse(is.na(hosp_adm_ly), 0, hosp_adm_ly)] 
  df[, ARI_10y := ifelse(is.na(ARI_10y), 0, ARI_10y)]
  df[, t1 := ifelse(is.na(t1), 0, t1)]
  df[, t2 := ifelse(is.na(t2), 0, t2)]
  df[, insulin := ifelse(is.na(insulin), 0, 1)]
  df[, pharm := ifelse(is.na(pharm), 0, 1)]
  
  cols <- c("diabetes", "heart", "liver",
            "lung", "kidney", "asplenia", "cns", "asthma",
            "immuno_sup", "sev_obesity",
            "high_hba1c", "borderline_hba1c",  "retinopathy", "liver_transplant", 
            "cirrhosis","varices", "steatosis", "Alc_1", "Alc_2", "Viral_1", 
            "Viral_2", "GreenBook", "hosp_adm_ly", "ARI_10y", 
            "t1", "t2", "insulin")
  df[ , (cols) := lapply(.SD,
                         function(x) {factor(x, levels = c(0,1), 
                                             labels = c("No", "Yes"))}),
      .SDcols = cols]
  
  #---addition of IMD data 
  imd1 <- data.table(vroom(imd_pat, col_types = c(patid = "c", pracid = "c")))
  imd1 <- imd1[, -c("pracid")]
  df <- merge(df, imd1, by = "patid", all.x = T)
  imd2 <- data.table(vroom(imd_prac, col_types = c( pracid = "c")))
  imd2[, prac_imd := e2019_imd_5 ]
  imd2 <- imd2[, c("pracid", "prac_imd")]
  df[, pracid := as.character(pracid)]
  df <- merge(df, imd2, by = "pracid", all.x = T)
  df[, imd_5 := e2019_imd_5]
  df[is.na(imd_5), imd_5:= prac_imd] #replace missing patient level imd with practice level imd
  df<- df[, -c("e2019_imd_5", "prac_imd")]
  
  #--- addition of ONS linkage 
  ons <-  data.table(vroom(ons_mort, col_types = c(patid = "c")))
  ons <- unique(ons)
  ons <- ons[order(reg_date_of_death)] #remove duplicated entries
  dup <- duplicated(ons$patid)
  ons<- cbind(ons, dup)
  ons <- ons[dup == FALSE]
  
  df <- merge(df, ons, by = "patid", all.x = T)
  print(nrow(df))
  df[, reg_date_of_death := as.Date(reg_date_of_death, format = "%Y-%m-%d")]
  df[end_fu > reg_date_of_death, unequal_d := TRUE]
  df[unequal_d == TRUE, end_fu := reg_date_of_death]
  print(nrow(df))
  df <- df[start_fu <= end_fu] #remove those who die before
  df[, unequal_d := NULL]
  print(nrow(df))
  
  # count and remove any vaccines recorded after end of follow-up
  print(table(df$vac_status))
  print(sum(df$vac_date > df$end_fu, na.rm=T))
  df[vac_date > end_fu, vac_status := "unvaccinated"]
  df[vac_date > end_fu, vac_date := NA]
  print(table(df$vac_status))
  
  # assign follow-up
  df[, end_fu_vac := min(end_fu, vac_date, na.rm = T), by = "patid"]  
  df[, fu_vac_days := as.double(difftime(end_fu_vac,start_fu, units = "days"))]
  
  #update vaccination events according to updated death date
  df[liver == "No", GreenBook := "No"] #only for liver specific codes

  #drop duplicated practises
  bad_prac <- c("20023", "20036", "20091", "20171", "20178", 
                "20202", "20254", "20389", "20430", "20452",
                "20469", "20487", "20552", "20554", "20640",
                "20717", "20734", "20737", "20740", "20790",
                "20803", "20804", "20822", "20868", "20912",
                "20996", "21001", "21015", "21078", "21112",
                "21118", "21172", "21173", "21277", "21281",
                "21331", "21334", "21390", "21430", "21444",
                "21451", "21529", "21553", "21558", "21585")
  print(nrow(df))
  df <- df[!pracid %chin% bad_prac]
  print(nrow(df))
  write_parquet(df, paste0(data_files, "study_pop_coverage_", years[i], ".parquet"))
  gc()
}


