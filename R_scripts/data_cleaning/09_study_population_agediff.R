####Reducing the study population to everyone eligible for the flu vaccine
#-either over 65 years old
#-EXCEPTION: 2020 and 2021 eligiblity down to 50
#-under 65 with a flu risk condition

years <- c(2019, 2020, 2021, 2022, 2023)

for(i in 1:length(years)){
  
  
  tmp1 <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_", years[i], ".parquet")))
  tmp1 <- tmp1 [, c( "patid",  "pracid",  "gender",  "yob",  "dob",  "region" ,
                         "start_fu","end_fu",  "vac_date", "vac_status" ,  "pharm",           
                         "diabetes",  "heart", "liver",  "lung",    "kidney",  "asplenia",   
                        "cns",  "asthma" , "immuno_sup" )]
  tmp2 <- data.table(read_parquet(paste0(data_files, "BMI_", years[i], ".parquet")))
  tmp3 <- data.table(read_parquet(paste0(data_files, "ethnicity_", years[i], ".parquet")))
  tmp3 <- tmp3[, list(patid, ethnicity_5)]
  
  print(years[i])
  print("Check row count = number of unique patients")
  print(paste0("tmp1: ", nrow(tmp1)==length(unique(tmp1$patid))))
  print(paste0("tmp2: ", nrow(tmp2)==length(unique(tmp2$patid))))
  print(paste0("tmp3: ", nrow(tmp3)==length(unique(tmp3$patid))))

  #combine different data cleaning files
  df <- merge(tmp1, tmp2, by = c("patid"), all.x = T)
  df <- merge(df, tmp3, by = c("patid"), all.x = T)
  df <- unique(df) 
  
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

  #keep only people with underlying health conditions
  df <- df[(diabetes == 1 | heart == 1 | liver ==1 | kidney ==1 | asplenia == 1 |
         lung == 1 | cns == 1 | asthma == 1 | sev_obesity == 1 | immuno_sup == 1)]
  
  #define age groups
  df[, age := (years[i]-yob)]
  df[age <40, age_group := "<40"]
  df[age >= 40 & age <50 , age_group := "40-49"]
  df[age >= 50 & age <65, age_group := "50-64"]
  df[age >= 65 & age <70, age_group := "65-69"]
  df[age >=70, age_group := ">=70"]
  
  df <- df[age_group == "40-49" |age_group == "50-64" |age_group == "65-69"]
  nrow(df)
  
  df <- df[gender != "Indetermined"]
  nrow(df)
  
  #clean up risk groups
  df[, pharm := ifelse(is.na(pharm), 0, pharm)]
  df[, diabetes := ifelse(is.na(diabetes), 0, diabetes)]
  df[, heart := ifelse(is.na(heart), 0, heart)]
  df[, liver := ifelse(is.na(liver), 0, liver)]
  df[, lung := ifelse(is.na(lung), 0, lung)]
  df[, kidney := ifelse(is.na(kidney), 0, kidney)]
  df[, asplenia := ifelse(is.na(asplenia), 0, asplenia)]
  df[, cns := ifelse(is.na(cns), 0, cns)]
  df[, asthma := ifelse(is.na(asthma), 0, asthma)]
  df[, immuno_sup := ifelse(is.na(immuno_sup), 0, immuno_sup)]

  cols <- c("diabetes", "heart", "liver",
              "lung", "kidney", "asplenia", "cns", "asthma",
              "immuno_sup", "sev_obesity")
  df[ , (cols) := lapply(.SD,
                           function(x) {factor(x, levels = c(0,1), 
                                               labels = c("No", "Yes"))}),
        .SDcols = cols]
    
  write_parquet(df, paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
    
  rm(tmp1,tmp2,tmp3,df)
  gc()  
}

################################################################################
#---addition of IMD data
all_pop <- list.files(data_files, pattern = "study_pop_agediff" )

for(i in 1:length(years)){
  
  dt <- read_parquet(paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
  imd1 <- data.table(vroom(imd_pat, col_types = c(patid = "c", pracid = "c")))
  imd1 <- imd1[, -c("pracid")]
  dt <- merge(dt, imd1, by = "patid", all.x = T)
  imd2 <- data.table(vroom(imd_prac, col_types = c( pracid = "c")))
  imd2[, prac_imd := e2019_imd_5 ]
  imd2 <- imd2[, c("pracid", "prac_imd")]
  dt[, pracid := as.character(pracid)]
  dt <- merge(dt, imd2, by = "pracid", all.x = T)
  dt[, imd_5 := e2019_imd_5]
  dt[is.na(imd_5), imd_5:= prac_imd] #replace missing patient level imd with practice level imd
  dt<- dt[, -c("e2019_imd_5", "prac_imd")]
  write_parquet(dt, paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
  # write_parquet(dt, paste0(data_files, "study_pop_backup", years[i], ".parquet"))
  rm(imd1,imd2)
}


################################################################################
#--- addition of ONS linkage
ons <-  data.table(vroom(ons_mort, col_types = c(patid = "c")))
ons <- unique(ons)
ons <- ons[order(reg_date_of_death)] #remove duplicated entries
dup <- duplicated(ons$patid)
ons<- cbind(ons, dup)
nrow(ons) #777,428
ons <- ons[dup == FALSE]
nrow(ons) #776,949
rm(dup)
gc()

for(i in 1:length(years)){
  
  dt <- read_parquet(paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
  print(nrow(dt))
  dt <- merge(dt, ons, by = "patid", all.x = T)
  print(nrow(dt))
  dt[, reg_date_of_death := as.Date(reg_date_of_death, format = "%Y-%m-%d")]
  dt[end_fu > reg_date_of_death, unequal_d := TRUE]
  dt[unequal_d == TRUE, end_fu := reg_date_of_death]
  print(sum(dt$unequal_d, na.rm=T)) #n with ONS death date before end_fu
  print(nrow(dt))
  dt <- dt[start_fu <= end_fu] #remove those who die before
  print(nrow(dt))
  
  # count and remove any vaccines recorded after end of follow-up
  print(table(dt$vac_status))
  print(sum(dt$vac_date > dt$end_fu, na.rm=T))
  dt[vac_date > end_fu, vac_status := "unvaccinated"]
  dt[vac_date > end_fu, vac_date := NA]
  print(table(dt$vac_status))
  
  # assign follow-up
  dt[, end_fu_vac := min(end_fu, vac_date, na.rm = T), by = "patid"]  
  dt[, fu_vac_days := as.double(difftime(end_fu_vac,start_fu, units = "days"))]
  
  write_parquet(dt, paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
}

###############################################################################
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
gc()

for(i in 1:length(years)){
  dt <- read_parquet(paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
  print(nrow(dt))
  dt <- dt[!pracid %chin% bad_prac]
  print(nrow(dt))
  write_parquet(dt, paste0(data_files, "study_pop_agediff", years[i], ".parquet"))
}

