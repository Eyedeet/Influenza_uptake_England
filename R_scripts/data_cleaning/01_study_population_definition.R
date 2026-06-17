####Defining the Study population denominator for every flu season
#read denominator file for June 24
pop <- data.table(read_dta(pop_denom))
nrow(pop) #47766944
 
#--- filter by age
#limit to patients born from 1903 to 2005
#(min age 18, max age 115)
pop <- pop[yob >=1903 & yob <2006]
nrow(pop) #

#remove patients that died before start of FU
pop[, cprd_ddate := as.Date(cprd_ddate, format = "%Y-%m-%d")] 
pop <- pop[cprd_ddate >= as.Date("01/09/2019", format = "%d/%m/%Y") | is.na(cprd_ddate)]
nrow(pop) #

#set bday to 1st of July 
pop[, dob := as.Date(paste0("01/07/", as.character(yob)), format = "%d/%m/%Y")]

#remove patients older than 115 on the 1st of September 2019
pop[, age_fustart := as.numeric(difftime(as.Date("01/09/2019", format = "%d/%m/%Y"), dob, units = "weeks"))/52.25]
pop <- pop[age_fustart <115]
nrow(pop) #

#remove patients younger than 18 on the 31st of March 2024
pop[, age_fuend := as.numeric(difftime(as.Date("31/03/2024", format = "%d/%m/%Y"), dob, units = "weeks"))/52.25]
pop <- pop[age_fuend >= 18] 
nrow(pop) #

#checks on dob
min(pop$dob) #1905-07-01 - 114.2y at start of follow-up
max(pop$dob) #2005-07-01 - 18.8y at end of follow-up

#----check registration dates
#remove patients who were not registered before that start of the study period
pop[, regenddate := as.Date(regenddate, format = "%Y-%m-%d")]
pop <-  pop[regenddate >= as.Date("01/09/2019", format = "%d/%m/%Y") | is.na(regenddate)]
nrow(pop) #

#min of one year registration before last flu season in the study
pop[, regstartdate := as.Date(regstartdate, format = "%Y-%m-%d")]
pop <- pop[regstartdate <= as.Date("01/09/2022", format = "%d/%m/%Y")]
nrow(pop) #

#check last collection date of the practice
pop[, lcd := as.Date(lcd, format = "%Y-%m-%d")]
pop <-  pop[lcd >= as.Date("01/09/2019", format = "%d/%m/%Y") | is.na(lcd)]
nrow(pop) #

#add in ONS & HES linkage
link <- data.table(read.delim(linkage))
link <- link[, list(patid, hes_apc_e, hes_op_e, ons_death_e)]
pop[, patid := as.character(patid)]
link[, patid := as.character(patid)]
pop <- merge(pop, link, by = "patid", all.x = T)
nrow(pop) #16675546

#keep only patients eligible for HES and ONS
pop <- pop[hes_apc_e ==1 & hes_op_e == 1 & ons_death_e == 1]
nrow(pop) #

#save min patient denominator file
write_parquet(pop, paste0(data_files, "min_pop_denom.parquet"))

#save patient file for linkage request
test <- read_parquet(paste0(data_files, "min_pop_denom.parquet"))
test <- test[, list(patid, hes_apc_e, hes_op_e, ons_death_e)]
test <- unique(test)
write.table(test, file = paste0(data_files, "Flu_pop_linkage_total.txt"), sep = "\t",
           row.names = F, quote = F)

# split into files of up to 1 million
nfiles = ceiling(nrow(test)/1e6)

for (i in 1:nfiles) {
  if (i < nfiles) { part_i  <- test[1:999999,] } else { part_i  <-  test }
  write.table(part_i, file = paste0(data_files, "Flu_pop_linkage_", i, ".txt"), sep = "\t",
              row.names = F, quote = F)
  if (i < nfiles) { test  <- test[1e6:nrow(test),] }
}


###############################################################################
#---save study populations specific for the different flu seasons
check_flu_season <- function(date_season, pop){
  #check age
  #min 18 at start of season
  df1 <- pop[(difftime(as.Date(date_season, format = "%d/%m/%Y"), dob, units = "weeks")/52.25) >=18]
  print(nrow(df1)) #
  #max 115
  df1 <- df1[(difftime(as.Date(date_season, format = "%d/%m/%Y"), dob, units = "weeks")/52.25) <= 115]
  print(nrow(df1)) #
  
  #check one year registration before start
  df1 <- df1[regstartdate <= (as.Date(date_season, format = "%d/%m/%Y")-years(1))]
  print(nrow(df1)) #
  
  #define the start of the follow up time
  #start fu
  df1[, start_fu := (as.Date(date_season, format = "%d/%m/%Y"))]
  #make sure that patient didn't die before start of FU
  df1 <- df1[is.na(cprd_ddate) | cprd_ddate >= start_fu]
  print(nrow(df1))
  #check lcd is after registration start
  df1 <- df1[start_fu <= lcd]
  #check regenddate is after registration start date
  df1 <- df1[start_fu <= (regenddate) | is.na(regenddate)]
  #check death date
  df1 <- df1[start_fu <= (cprd_ddate) | is.na(cprd_ddate)]
  
  ##define end date of follow up
  year_season = year(as.Date(date_season, format = "%d/%m/%Y"))
  max_date <- as.Date(paste0("28/02/", (year_season+1)), format = "%d/%m/%Y")
  df1[, end_fu:= max_date]
  df1[, end_fu := min(max_date, cprd_ddate, regenddate, lcd, na.rm = T), by = "patid"]

  df1 <- df1[, c( "patid",   "pracid",  "gender", "yob" , "dob", "region",
                   "lcd",  "regstartdate",  "regenddate" ,  "cprd_ddate", 
                   "start_fu",   "end_fu")]
  return(df1)
}

pop <- read_parquet(paste0(data_files, "min_pop_denom.parquet"))

#2019/20
tmp <- check_flu_season("01/09/2019", pop)
nrow(tmp) #
write_parquet(tmp, paste0(data_files, "pop_denom_2019.parquet"))
rm(tmp)

#2020/21
tmp <- check_flu_season("01/09/2020", pop)
nrow(tmp) 
write_parquet(tmp, paste0(data_files, "pop_denom_2020.parquet"))
rm(tmp) #

#2021/22
tmp <- check_flu_season("01/09/2021", pop)
nrow(tmp) #
write_parquet(tmp, paste0(data_files, "pop_denom_2021.parquet"))
rm(tmp)

#2022/23
tmp <- check_flu_season("01/09/2022", pop)
nrow(tmp) 
write_parquet(tmp, paste0(data_files, "pop_denom_2022.parquet"))
rm(tmp)#

#2023/24
tmp <- check_flu_season("01/09/2023", pop)
nrow(tmp) 
write_parquet(tmp, paste0(data_files, "pop_denom_2023.parquet"))
rm(tmp)#

