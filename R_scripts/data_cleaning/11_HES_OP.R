#outpatient attendance in the previous flu season, describing the specialties

hes_app <- list.files(hes_op, pattern = "hesop_appointment")
hes_clinical <- list.files(hes_op, pattern = "hesop_clinical")
hosp <- list.files(data_files, pattern = "vacc_fluriskgroup_HES_")

#descriptive analysis
#first file - keep records of the last year
app <-  data.table(vroom(paste0(hes_op, hes_app[1]), col_types = c(patid = "c")))
app <- app[, list(patid, attendkey, apptdate, attended )]
#keep only those who attended (flag 5 or 6)
app <- app[attended == 5 | attended == 6]
nrow(app)
#last date recorded
max(app$apptdate) #31-03-2023
min(app$apptdate) #01-04-2003

# add remaining HES OP inputs
for(j in 2:length(hes_app)) { 
  print(j)
  tmp <-  data.table(vroom(paste0(hes_op, hes_app[j]), col_types = c(patid = "c")))
  tmp <- tmp[, list(patid, attendkey, apptdate, attended )]
  tmp <- tmp[attended == 5 | attended == 6]
  app <- rbind(app, tmp)
  rm(tmp)
}

#filter appointments by season
app18 <- app[apptdate >= as.Date(paste0("01/09/", 2018), format = "%d/%m/%Y") & apptdate <= as.Date(paste0("28/02/", 2019), format = "%d/%m/%Y") ]
app19 <- app[apptdate >= as.Date(paste0("01/09/", 2019), format = "%d/%m/%Y") & apptdate <= as.Date(paste0("28/02/", 2020), format = "%d/%m/%Y") ]
app20 <- app[apptdate >= as.Date(paste0("01/09/", 2020), format = "%d/%m/%Y") & apptdate <= as.Date(paste0("28/02/", 2021), format = "%d/%m/%Y") ]
app21 <- app[apptdate >= as.Date(paste0("01/09/", 2021), format = "%d/%m/%Y") & apptdate <= as.Date(paste0("28/02/", 2022), format = "%d/%m/%Y") ]
app22 <- app[apptdate >= as.Date(paste0("01/09/", 2022), format = "%d/%m/%Y") & apptdate <= as.Date(paste0("28/02/", 2023), format = "%d/%m/%Y") ]
gc()


##count the numbers of patients
seasons <- list(app18, app19, app20, app21, app22)
for(i in 1:length(seasons)){
  print(length(unique(seasons[[i]]$patid)))
}
# [1] 3576349
# [1] 3597377
# [1] 3195999
# [1] 3448406
# [1] 3522333
# 


for(i in 1:length(seasons)){
  tmp <- seasons[[i]]
  tmp[, HES_OP_count := .N, by = "patid"]
  tmp[, HES_OP_binary := 1]
  tmp<- unique(tmp[, list(patid, HES_OP_count, HES_OP_binary)])
  
  seasons[[i]] <- tmp
  rm(tmp)
}

for(i in 1:length(seasons)){
  print(length(unique(seasons[[i]]$patid)))
}

# [1] 3576349
# [1] 3597377
# [1] 3195999
# [1] 3448406
# [1] 3522333


#merge data sets
input <- list.files(data_files, "vacc_fluriskgroup_HES_")
years <- c(2019, 2020, 2021, 2022, 2023)
gc()

#rename columns 
colnames(seasons[[1]]) <- c("patid", "HES_OP_1819_count",  "HES_OP_1819_binary")
colnames(seasons[[2]]) <- c("patid", "HES_OP_1920_count",  "HES_OP_1920_binary")
colnames(seasons[[3]]) <- c("patid", "HES_OP_2021_count",  "HES_OP_2021_binary")
colnames(seasons[[4]]) <- c("patid", "HES_OP_2122_count",  "HES_OP_2122_binary")
colnames(seasons[[5]]) <- c("patid", "HES_OP_2223_count",  "HES_OP_2223_binary")


# merge annual HES OP data into each population file
for(i in 1:length(years)){
  tmp <- data.table(read_parquet(paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet")))
  tmp <- merge(tmp, seasons[[1]], by = "patid", all.x = T)
  tmp <- merge(tmp, seasons[[2]], by = "patid", all.x = T)
  tmp <- merge(tmp, seasons[[3]], by = "patid", all.x = T)
  tmp <- merge(tmp, seasons[[4]], by = "patid", all.x = T)
  tmp <- merge(tmp, seasons[[5]], by = "patid", all.x = T)
  cols <- c("HES_OP_1819_count" , "HES_OP_1819_binary",
            "HES_OP_1920_count" , "HES_OP_1920_binary", 
            "HES_OP_2021_count" , "HES_OP_2021_binary",
            "HES_OP_2122_count"  ,"HES_OP_2122_binary",
            "HES_OP_2223_count", "HES_OP_2223_binary")
  tmp[ , (cols) := lapply(.SD,
                          function(x) {ifelse(is.na(x), 0, x)}),
       .SDcols = cols]
  write_parquet(tmp, paste0(data_files, "vacc_fluriskgroup_HES_", years[i], ".parquet"))
  rm(tmp)
}
