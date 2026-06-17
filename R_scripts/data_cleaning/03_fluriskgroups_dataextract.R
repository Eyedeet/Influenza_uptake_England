#Step 1: merge all the uptake data

#get all the code lists ready
codes_asthma<-data.table(vroom(paste0(codelist_clinical, "asthma.txt"), col_types = c(medcodeid = "c")))
codes_lung<-data.table(vroom(paste0(codelist_clinical, "chroniclung .txt"), col_types = c(medcodeid = "c")))
codes_diab<-data.table(vroom(paste0(codelist_clinical, "diabetes .txt"), col_types = c(medcodeid = "c")))
codes_kid<-data.table(vroom(paste0(codelist_clinical, "chronickidney.txt"), col_types = c(medcodeid = "c")))
codes_im<-data.table(vroom(paste0(codelist_clinical, "immunosuppression_med.txt"), col_types = c(medcodeid = "c")))
codes_heart<-data.table(vroom(paste0(codelist_clinical, "chronicheart.txt"), col_types = c(medcodeid = "c")))
codes_spleen<-data.table(vroom(paste0(codelist_clinical, "asplenia.txt"), col_types = c(medcodeid = "c")))
codes_liver<-data.table(vroom(paste0(codelist_clinical, "chronic_liver_updated.csv"), col_types = c(medcodeid = "c")))
codes_cns <- data.table(vroom(paste0(codelist_clinical, "CNS.txt"), col_types = c(medcodeid = "c")))
codes_obesity <- data.table(vroom(paste0(codelist_clinical, "BMI.txt"), col_types = c(medcodeid = "c")))
 

#other outcomes
codes_hba1c  <- data.table(vroom(paste0(codelist_clinical, "hba1c.txt"), col_types = c(medcodeid = "c")))
codes_retinopathy <- data.table(vroom(paste0(codelist_clinical, "retinopathy.txt"), col_types = c(medcodeid = "c")))
codes_neuropathy <- data.table(vroom(paste0(codelist_clinical, "neuropathy.csv"), col_types = c(medcodeid = "c")))
codes_transplant <-  data.table(vroom(paste0(codelist_clinical, "livertransplant.csv"), col_types = c(medcodeid = "c")))
codes_cirrhosis <-  data.table(vroom(paste0(codelist_clinical, "cirrhosis.csv"), col_types = c(medcodeid = "c")))
codes_varices <-  data.table(vroom(paste0(codelist_clinical, "varices.csv"), col_types = c(medcodeid = "c")))
codes_steatosis <-  data.table(vroom(paste0(codelist_clinical, "steatosis.csv"), col_types = c(medcodeid = "c")))
codes_ethnicity <-  data.table(vroom(paste0(codelist_clinical, "ethnicity.csv"), col_types = c(medcodeid = "c")))


all_medcodelists <- list(codes_asthma, codes_lung, codes_diab, 
                        codes_kid,codes_im,
                        codes_heart, codes_spleen, 
                        codes_liver, 
                        codes_cns, codes_obesity,  
                        codes_hba1c, codes_retinopathy, codes_neuropathy, 
                        codes_transplant,
                        codes_cirrhosis,codes_varices, codes_steatosis,
                        codes_ethnicity
                        )

all_patterns <- c("asthma", "lung", "diabetes", 
                  "kidney", "immunosupp_med",
                  "heart", "asplenia", 
                  "chronic_liver",
                  "cns", "bmi", 
                  "hba1c","retinopathy", "neuropathy", 
                  "liver_transplant",
                  "cirrhosis", "varices", "steatosis", "ethnicity"
                 )

  
#---DRUGS
codes_std<-data.table(vroom(paste0(codelist_product, "immuno_standard_prod.txt"), col_types = c(prodcodeid = "c")))
codes_tar<-data.table(vroom(paste0(codelist_product, "immuno_targeted_prod.txt"), col_types = c(prodcodeid = "c")))
codes_insulin <- data.table(vroom(paste0(codelist_product, "insulin_prod.txt"), col_types = c(prodcodeid = "c")))

all_prodlists <- list(codes_std, codes_tar, codes_insulin)
prod_patterns <- c("immuno_stand_prod", "immuno_targette", "insulin")



#extracting the data for all the medcodes
cli_progress_bar("Merging Defines", total = length(all_medcodelists))
for(i in 1:length(all_medcodelists)){
  
  comorb_extract(codelist = all_medcodelists[[i]], 
                 pattern_name = all_patterns[i])
  Sys.sleep(5/100)
  cli_progress_update()
  
}


#extracting the data for the prodcodes
cli_progress_bar("Merging Defines", total = length(all_prodlists))
for(i in 1:length(all_prodlists)){
  
  prod_extract(codelist = all_prodlists[[i]], 
                 pattern_name = prod_patterns[i])
  Sys.sleep(5/100)
  cli_progress_update()
  
}


####add aetiology codes
codes_alc_1 <-  data.table(vroom(paste0(codelist_clinical, "liver_aetiology.txt"), col_types = c(medcodeid = "c")))
codes_alc_1 <- codes_alc_1[alcohol == 1]
codes_alc_2 <-  data.table(vroom(paste0(codelist_clinical, "liver_aetiology.txt"), col_types = c(medcodeid = "c")))
codes_alc_2 <- codes_alc_2[alcohol == 2]
codes_viral_1 <-  data.table(vroom(paste0(codelist_clinical, "liver_aetiology.txt"), col_types = c(medcodeid = "c")))
codes_viral_1 <- codes_viral_1[viralhepatitis == 1]
codes_viral_2 <-  data.table(vroom(paste0(codelist_clinical, "liver_aetiology.txt"), col_types = c(medcodeid = "c")))
codes_viral_2 <- codes_viral_2[viralhepatitis == 2]
codes_greenB <-  data.table(vroom(paste0(codelist_clinical, "liver_aetiology.txt"), col_types = c(medcodeid = "c")))
codes_greenB <- codes_greenB[greenbook == 1]

sev_lists <- list(codes_alc_1, codes_alc_2, codes_viral_1, codes_viral_2, 
                  codes_greenB)
names <- c("Alc_1", "Alc_2", "Viral_1", "Viral_2", "GreenBook")

cli_progress_bar("Merging Defines", total = length(sev_lists))
for(i in 1:length(sev_lists)){
  
  comorb_extract_aet(codelist = sev_lists[[i]], 
                 name = names[i])
  Sys.sleep(5/100)
  cli_progress_update()
  
}
