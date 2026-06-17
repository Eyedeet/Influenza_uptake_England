###Ethnicity algorithm using med codes in CPRD Aurum to determine the ethnicity
####of the included patients

###---preparation
#reading in the existing code list for ethnicity
eth_codes <- data.table(vroom(paste0(codelist_clinical, "ethnicity.csv"), col_types = c(medcodeid = "c")))

#ethnicity_file
ethnicity_full <- data.table(read_parquet(paste0(data_files, "ethnicity_raw.parquet")))
ethnicity_full[, medcodeid := as.character(medcodeid)]
ethnicity_full <- merge(ethnicity_full, eth_codes, by = "medcodeid")
nrow(ethnicity_full)
rm(eth_codes)

#create an ethnicity file for each year
years <- c(2019, 2020, 2021, 2022, 2023)


for(i in 1: length(years)){
  
  ethnicity <- ethnicity_full
  nrow(ethnicity)
  length(unique(ethnicity$patid))
  
  #remove entries after index date
  ethnicity[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
  ethnicity <- ethnicity[!is.na(obsdate)]
  ethnicity <- ethnicity[obsdate <= as.Date(paste0("01/09/", years[i]), format = "%d/%m/%Y")]
  nrow(ethnicity)
  length(unique(ethnicity$patid))
  
  #tagging patients with the same ethnicity entry within the same year
  ethnicity<- ethnicity[order(patid)]
  ethnicity <- ethnicity[, sysyear := year(obsdate)]
  ethnicity[, duplicates := .N, by = c("patid", "sysyear", "medcodeid")]
  
  #keeping the first ethnicity entry per year if there is a duplicate
  ethnicity[duplicates > 1, first_entry := lapply(.SD, min), by = c("patid", "sysyear", "medcodeid"), .SDcols = "obsdate"]
  ethnicity[duplicates >1, keep_row := obsdate == first_entry]
  ethnicity[duplicates == 1, keep_row := TRUE]
  
  #if duplicates for patid, obsdate, and medcodeid, retain 1 before counting observations
  ethnicity[, duplicates_obsdate := seq_len(.N), by = c("patid", "obsdate", "medcodeid")]
  ethnicity[duplicates_obsdate >1, keep_row := FALSE]
  
  ethnicity <- ethnicity[keep_row == TRUE]
  
  ethnicity[, duplicates := NULL]
  ethnicity[, duplicates_obsdate := NULL]
  ethnicity[, first_entry := NULL]
  ethnicity[, keep_row := NULL]
  
  nrow(ethnicity)
  length(unique(ethnicity$patid))
  
  #count the observations of ethnicity by patient
  ethnicity <- ethnicity[, by = c("patid"), eth5_count := .N]
  
  tmp <- ethnicity[, list(patid, eth5_count)]
  tmp <- unique(tmp)
  janitor::tabyl(tmp$eth5_count) #
  
  #counting the number of ethnicity entries per person
  max_NA <- function(x){
    return(max(x, na.rm=T))
  }
  
  #five categories
  ethnicity[eth5 == "0. White", eth5whitecount := .N, by = "patid"]
  ethnicity[eth5 != "0. White", eth5whitecount := 0]
  ethnicity[, eth5whitecount := lapply(.SD, max_NA), .SDcols = c("eth5whitecount"), by="patid"]
  ethnicity[eth5 == "1. South Asian", eth5sacount := .N, by = "patid"]
  ethnicity[eth5 != "1. South Asian", eth5sacount := 0]
  ethnicity[, eth5sacount := lapply(.SD, max_NA), .SDcols = c("eth5sacount"), by="patid"]
  ethnicity[eth5 == "2. Black" , eth5blackcount := .N, by = "patid"]
  ethnicity[eth5 != "2. Black" , eth5blackcount := 0]
  ethnicity[, eth5blackcount := lapply(.SD, max_NA), .SDcols = c("eth5blackcount"), by="patid"]
  ethnicity[eth5 == "3. Other" , eth5othercount := .N, by = "patid"]
  ethnicity[eth5 != "3. Other" , eth5othercount := 0]
  ethnicity[, eth5othercount := lapply(.SD, max_NA), .SDcols = c("eth5othercount"), by="patid"]
  ethnicity[eth5 == "4. Mixed" , eth5mixedcount := .N, by = "patid"]
  ethnicity[eth5 != "4. Mixed" , eth5mixedcount := 0]
  ethnicity[, eth5mixedcount := lapply(.SD, max_NA), .SDcols = c("eth5mixedcount"), by="patid"]
  ethnicity[eth5 == "5. Not Stated", notstated5count := .N, by = "patid"]
  ethnicity[eth5 != "5. Not Stated", notstated5count := 0]
  ethnicity[, notstated5count := lapply(.SD, max_NA), .SDcols = c("notstated5count"), by="patid"]
  
  #flagging those patients who only have non stated ethnicity
  ethnicity<- ethnicity[,  nonstatedonly := (notstated5count > 0 &
                                         eth5whitecount == 0 &
                                         eth5sacount == 0 &
                                         eth5blackcount == 0 &
                                         eth5othercount == 0 &
                                         eth5mixedcount == 0)] 
  janitor::tabyl(ethnicity$nonstatedonly)
  
  ###finding the most common ethnicity, excluding ethnicity not stated
  # Get Row wise max in R
  ethnicity <- ethnicity[,eth5max_f :=  names(.SD)[max.col(.SD, ties.method = "first")], .SDcols = 21:25]
  ethnicity <- ethnicity[,eth5max_l :=  names(.SD)[max.col(.SD, ties.method = "last")], .SDcols = 21:25]
  
  #get the rows with equally common ethnicities, excluding non stated
  ethnicity <- ethnicity[, equaleth5 := eth5max_f != eth5max_l]
  janitor::tabyl(ethnicity$equaleth5) 
  
  ###---FINAL STEP - assigning ethnicity to patid
  #case 1: ethnicity is not stated - assign not stated
  eth <- ethnicity[nonstatedonly==T, ethnicity_5 := 5]
  
  ####case 2: assign the most common ethnicity
  # check max values agree if equaleth5==F & nonstatedonly==F 
  eth1 <- eth[equaleth5 == F & nonstatedonly == F]
  all(eth1$eth5max_f==eth1$eth5max_l)
  eth[equaleth5 == F & nonstatedonly == F, ethnicity_5c := eth5max_f]
  
  ###case 3: if equal common
  #finding the latest date of ethnicity record and using this record as eth5/16 code
  eth[equaleth5 == T & eth5 != "5. Not Stated", latestethdate := lapply(.SD, max), by = "patid", .SDcols = "obsdate"]
  eth[equaleth5 == T & eth5 != "5. Not Stated", eth_pick := obsdate == latestethdate]
  eth[equaleth5 == T & eth_pick == T & eth5 != "5. Not Stated", ethnicity_5c := eth5]
  
  #retain most recent record
  eth <- eth[eth_pick == T | is.na(eth_pick)]
  nrow(eth)
  length(unique(eth$patid)) # all preserved
  
  #cut records for Not Stated where assigned records are equally common for patid
  eth1 <- eth[(equaleth5 == T & eth5 == "5. Not Stated") & nonstatedonly!=T] #review subset to be cut
  eth <- eth[!(equaleth5 == T & eth5 == "5. Not Stated") | nonstatedonly==T]
  nrow(eth)
  length(unique(eth$patid)) # all preserved
  
  #translating the character back into ethnicity numbers
  eth[ethnicity_5c == "eth5whitecount", ethnicity_5 := 0]
  eth[ethnicity_5c == "eth5sacount", ethnicity_5 := 1]
  eth[ethnicity_5c == "eth5blackcount", ethnicity_5 := 2]
  eth[ethnicity_5c == "eth5othercount", ethnicity_5 := 3]
  eth[ethnicity_5c == "eth5mixedcount", ethnicity_5 := 4]
  
  eth[ethnicity_5c == "0. White", ethnicity_5 := 0]
  eth[ethnicity_5c == "1. South Asian", ethnicity_5 := 1]
  eth[ethnicity_5c == "2. Black", ethnicity_5 := 2]
  eth[ethnicity_5c == "3. Other", ethnicity_5 := 3]
  eth[ethnicity_5c == "4. Mixed", ethnicity_5 := 4]
  
  ###special cases that people received conflicting codes on the same day
  #set them to mixed
  sum(is.na(eth$ethnicity_5))
  eth <- unique(eth[, list(patid, pracid, obsdate, ethnicity_5)])
  eth[, same_entry := .N, by = c("patid", "obsdate")]
  
  ###setting people to mixed when they have more than one code
  eth[same_entry >1, ethnicity_5 := 4]
  nrow(eth)
  length(unique(eth$patid))
  
  ###--- creating a clean ethnicity file
  eth <- unique(eth[, list(patid, ethnicity_5)])
  nrow(eth)
  length(unique(eth$patid))
  
  janitor::tabyl(eth$ethnicity_5)
  #hist(eth$ethnicity_5)
  
  pop <-   data.table(read_parquet(paste0(data_files, "pop_denom_", years[i], ".parquet")))
  pop <- merge(pop, eth, by = "patid", all.x = T)
  write_parquet(pop, paste0(data_files, "ethnicity_", years[i], ".parquet"))
  gc()
}

