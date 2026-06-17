################################################################################
#Determine whether a condition was present before the start of each flu season
####conditions with simple look back window - any record before study entry

#- diabetes
diabetes<-data.table(read_parquet(paste0(data_files, "diabates_raw.parquet")))
all(diabetes$medodeid %in% codes_diab$medcodeid)
condition_by_flu_season(2019,diabetes, "diabetes", "flu_status_", NA )
condition_by_flu_season(2020,diabetes, "diabetes", "flu_status_", NA )
condition_by_flu_season(2021,diabetes, "diabetes", "flu_status_", NA )
condition_by_flu_season(2022,diabetes, "diabetes", "flu_status_", NA )
condition_by_flu_season(2023,diabetes, "diabetes", "flu_status_", NA )
rm(diabetes)

#- chronic heart disease
chronic_heart <- data.table(read_parquet(paste0(data_files, "heart_raw.parquet")))
all(chronic_heart$medodeid %in% codes_heart$medcodeid)
condition_by_flu_season(2019,chronic_heart, "heart", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,chronic_heart, "heart", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,chronic_heart, "heart", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,chronic_heart, "heart", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,chronic_heart, "heart", "vacc_fluriskgroup_", NA )
rm(chronic_heart)

# - chronic liver disease
chronic_liver <- data.table(read_parquet(paste0(data_files, "chronic_liver_raw.parquet")))
all(chronic_liver$medodeid %in% codes_liver$medcodeid)
chronic_trans <- data.table(read_parquet(paste0(data_files, "liver_transplant_raw.parquet")))
chronic_cirr <- data.table(read_parquet(paste0(data_files, "cirrhosis_raw.parquet")))
chronic_stea <- data.table(read_parquet(paste0(data_files, "steatosis_raw.parquet")))
chronic_varic <- data.table(read_parquet(paste0(data_files, "varices_raw.parquet")))
chronic_liver <- unique(rbind(chronic_liver, chronic_trans, chronic_cirr, chronic_stea, chronic_varic))
write_parquet(chronic_liver, paste0(data_files, "chronic_liver_severities.parquet"))
rm(chronic_trans)
rm(chronic_cirr)
rm(chronic_stea)
rm(chronic_varic)
condition_by_flu_season(2019,chronic_liver, "liver", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,chronic_liver, "liver", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,chronic_liver, "liver", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,chronic_liver, "liver", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,chronic_liver, "liver", "vacc_fluriskgroup_", NA )
rm(chronic_liver)

# - chronic kidney disease
#check for low level kidney disease/egfr
chronic_kidney <- data.table(read_parquet(paste0(data_files, "kidney_raw.parquet")))
all(chronic_kidney$medodeid %in% codes_kid$medcodeid)
codes_kid<-data.table(read.delim2(paste0(codelist_clinical, "chronickidney.txt"), sep = "\t"))
codes_kid <- codes_kid[, list(medcodeid, stage..3)]
codes_kid[, medcodeid := as.character(medcodeid)]
chronic_kidney <- merge(chronic_kidney, codes_kid, by = "medcodeid", all.x = T)
nrow(chronic_kidney)
#keep only CKD stage 3 or more
chronic_kidney <- chronic_kidney[ stage..3 == 1]
nrow(chronic_kidney) #5805007
condition_by_flu_season(2019,chronic_kidney, "kidney", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,chronic_kidney, "kidney", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,chronic_kidney, "kidney", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,chronic_kidney, "kidney", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,chronic_kidney, "kidney", "vacc_fluriskgroup_", NA )
rm(chronic_kidney)

# - asplenia
asplenia <- data.table(read_parquet(paste0(data_files, "asplenia_raw.parquet")))
all(asplenia$medodeid %in% codes_spleen$medcodeid)
condition_by_flu_season(2019,asplenia, "asplenia", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,asplenia, "asplenia", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,asplenia, "asplenia", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,asplenia, "asplenia", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,asplenia, "asplenia", "vacc_fluriskgroup_", NA )
rm(asplenia)

# - chronic lung disease
lung <- data.table(read_parquet(paste0(data_files, "lung_raw.parquet")))
all(lung$medodeid %in% codes_lung$medcodeid)
condition_by_flu_season(2019,lung, "lung", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,lung, "lung", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,lung, "lung", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,lung, "lung", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,lung, "lung", "vacc_fluriskgroup_", NA )
rm(lung)

# chronic CNS disease
brain <- data.table(read_parquet(paste0(data_files, "cns_raw.parquet")))
all(brain$medodeid %in% codes_cns$medcodeid)
condition_by_flu_season(2019,brain, "cns", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2020,brain, "cns", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2021,brain, "cns", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2022,brain, "cns", "vacc_fluriskgroup_", NA )
condition_by_flu_season(2023,brain, "cns", "vacc_fluriskgroup_", NA )
rm(brain)


#conditions with more specific look back period
# -asthma (within the last five years before study entry)
asthma <- data.table(read_parquet(paste0(data_files, "asthma_raw.parquet")))
all(asthma$medodeid %in% codes_asthma$medcodeid)
condition_by_flu_season(2019,asthma, "asthma", "vacc_fluriskgroup_", 5 )
condition_by_flu_season(2020,asthma, "asthma", "vacc_fluriskgroup_", 5 )
condition_by_flu_season(2021,asthma, "asthma", "vacc_fluriskgroup_", 5 )
condition_by_flu_season(2022,asthma, "asthma", "vacc_fluriskgroup_", 5 )
condition_by_flu_season(2023,asthma, "asthma", "vacc_fluriskgroup_", 5 )
rm(asthma)


# -suppression (one year with cancer, other conditions life long) plus medication
immuno <- data.table(read_parquet(paste0(data_files, "immunosupp_med_raw.parquet")))
all(immuno$medodeid %in% codes_im$medcodeid)
codes_im<-data.table(read.delim2(paste0(codelist_clinical, "immunosuppression_med.txt"), sep = "\t"))
codes_im[, medcodeid := as.character(medcodeid)]
codes_im <- codes_im[, list(medcodeid, immuno_cat)]
immuno <- merge(immuno, codes_im, by = "medcodeid", all.x = T)


#divide into categories
#live long
livelong_is <- immuno[immuno_cat == "haema" |
                     immuno_cat == "SOT" |
                     immuno_cat == "stemcell" |
                     immuno_cat == "hiv" |
                   immuno_cat == "other_cond"]

condition_by_flu_season(2019, livelong_is, "med_IS", "vacc_fluriskgroup_", NA  )
condition_by_flu_season(2020, livelong_is, "med_IS", "vacc_fluriskgroup_", NA  )
condition_by_flu_season(2021, livelong_is, "med_IS", "vacc_fluriskgroup_", NA  )
condition_by_flu_season(2022, livelong_is, "med_IS", "vacc_fluriskgroup_", NA  )
condition_by_flu_season(2023, livelong_is, "med_IS", "vacc_fluriskgroup_", NA  )
rm(livelong_is)
#1 year
cancer <- immuno[immuno_cat == "cancer" ]
condition_by_flu_season(2019, cancer, "cancer", "vacc_fluriskgroup_", 1 )
condition_by_flu_season(2020, cancer, "cancer", "vacc_fluriskgroup_", 1 )
condition_by_flu_season(2021, cancer, "cancer", "vacc_fluriskgroup_", 1 )
condition_by_flu_season(2022, cancer, "cancer", "vacc_fluriskgroup_", 1 )
condition_by_flu_season(2023, cancer, "cancer", "vacc_fluriskgroup_", 1 )

rm(cancer)

#last medication
im_tar <- data.table(read_parquet(paste0(data_files, "immuno_targette_raw.parquet")))
all(im_tar$medodeid %in% codes_tar$medcodeid)
im_std <- data.table(read_parquet(paste0(data_files, "immuno_stand_prod_raw.parquet")))
all(im_std$medodeid %in% codes_std$medcodeid)
all_im_prod <- rbind(im_tar, im_std)
condition_by_flu_season_prod(2019, all_im_prod, "prod_IS", "vacc_fluriskgroup_", 0.5 )
condition_by_flu_season_prod(2020, all_im_prod, "prod_IS", "vacc_fluriskgroup_", 0.5 )
condition_by_flu_season_prod(2021, all_im_prod, "prod_IS", "vacc_fluriskgroup_", 0.5 )
condition_by_flu_season_prod(2022, all_im_prod, "prod_IS", "vacc_fluriskgroup_", 0.5 )
condition_by_flu_season_prod(2023, all_im_prod, "prod_IS", "vacc_fluriskgroup_", 0.5 )

#combine the different immunosuppression measures
years <- c(2019, 2020, 2021, 2022, 2023)
for(i in 1:length(years)){
  
  tmp <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_", years[i], ".parquet")))
  colnames(tmp)
  tmp[ cancer ==1 | med_IS == 1 | prod_IS == 1, immuno_sup := 1]
  tmp[, immuno_date := min(cancer_date, med_IS_date, prod_IS_date, na.rm = T)]
  #remove columns
  tmp[, cancer := NULL]
  tmp[, med_IS := NULL]
  tmp[, prod_IS := NULL]
  tmp[, cancer_date := NULL]
  tmp[, med_IS_date := NULL]
  tmp[, prod_IS_date := NULL]
  
  write_parquet(tmp, paste0(data_files, "vacc_fluriskgroup_", years[i], ".parquet"))
  rm(tmp)
  gc()
}
