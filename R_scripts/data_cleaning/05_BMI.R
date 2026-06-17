####Defining severe obesity
unit_lookup <- data.table(vroom(bmi_lookup))

bmi <- data.table(read_parquet(paste0(data_files, "bmi_raw.parquet")))
codes_obesity <- data.table(vroom(paste0(codelist_clinical, "BMI.txt"), col_types = c(medcodeid = "c")))
codes_obesity[, medcodeid := as.character(medcodeid)]
bmi <- merge(bmi, codes_obesity, by  = "medcodeid")
bmi <- merge(bmi, unit_lookup, by = "numunitid")
bmi[, value := as.numeric(value)]

#dropp missing observation date or missing value
bmi <- bmi[!is.na(obsdate)]
bmi <- bmi[!is.na(value)]

#keep the weight measurements which are in the right unit
height_in_cm <- bmi[numunitid == 122 & value >100 & value <250]
#transform into meters
height_in_cm <- height_in_cm[, value := value/100]


height_in_m <- bmi[ numunitid == 173 & value >1 & value <2.5]
weight_in_kg <- bmi[(numunitid %in% c(156, 827)) & value >30 & value <300]
bmi_data <- bmi[(numunitid %in% c(157, 657, 907, 108, 568, 1309)) & value >10 & value <60]

summary(bmi_data$value)
summary(weight_in_kg$value)

#sort by latest date
bmi_data <- bmi_data[order(-obsdate)]
height <- rbind(height_in_cm, height_in_m)[order(-obsdate)]
weight_in_kg <- weight_in_kg[order(-obsdate)]
rm(bmi)
gc()

write_parquet(bmi_data, paste0(data_files, "bmi_part.parquet"))
write_parquet(height, paste0(data_files, "height_part.parquet"))
write_parquet(weight_in_kg, paste0(data_files, "weight_part.parquet"))

#calculating the BMI by study cohort
BMI_by_cohort <- function(year, height, weight, bmi){

  height <- height[obsdate < as.Date(paste0("01/09/", year), format =  "%d/%m/%Y")]
  weight <- weight[obsdate < as.Date(paste0("01/09/", year), format  = "%d/%m/%Y")]
  bmi <- bmi[obsdate < as.Date(paste0("01/09/", year), format  = "%d/%m/%Y")] 
  
  
  #remove codes older than five years
  height <- height[obsdate >= (as.Date(paste0("01/09/", year), format=  "%d/%m/%Y") - years(5))]
  weight <- weight[obsdate >= (as.Date(paste0("01/09/", year), format = "%d/%m/%Y")- years(5))]
  bmi <- bmi[obsdate >= (as.Date(paste0("01/09/", year), format ="%d/%m/%Y")- years(5))]
  
  bmi <- bmi[, last := seq_len(.N), by = "patid"]
  height <- height[, last := seq_len(.N),  by = "patid"]
  weight <- weight[, last := seq_len(.N), by = "patid"]
  
  bmi <- bmi[last == 1, list(patid, obsdate, value)]
  height <- height[last == 1, list(patid, obsdate, value)]
  height[, height := value]
  height[, value := NULL]
  height <- height[, date_height := obsdate]
  height <- height[, obsdate := NULL]
  weight <- weight[last == 1, list(patid, obsdate, value)]
  weight <- weight[, date_weight := obsdate]
  weight <- weight[, obsdate := NULL]
  weight[, weight := value]
  weight[, value := NULL]
  
  bmi[, patid := as.character(patid)]
  weight[, patid := as.character(patid)]
  height[, patid := as.character(patid)]
  
  
  
  pop <- data.table(read_parquet(paste0(data_files, "pop_denom_", year, ".parquet")))
  
  tmp <- pop[, list(patid)]
  tmp[, patid := as.character(patid)]
  rm(pop)
  gc()
  
  tmp <- merge(tmp, bmi, by = "patid")
  tmp <- merge(tmp, height, by = "patid")
  tmp <- merge(tmp, weight, by = "patid")
  
  #calculate BMI
  tmp[!is.na(weight)& !is.na(height), bmi_calc := weight/(height^2)]
  #remove unrealistic BMI values
  tmp[bmi_calc <10 | bmi_calc>60, bmi_calc := NA]
  #pick the last record
  tmp <- tmp[!is.na(bmi_calc) & !is.na(value), last := obsdate >= date_height, by = "patid"]
  tmp[last == FALSE, BMI := bmi_calc]
  tmp[last == TRUE, BMI := value]
  tmp[is.na(last) & !is.na(obsdate), BMI := value]
  tmp[is.na(last) & !is.na(bmi_calc), BMI := bmi_calc]
  tmp <- tmp[, list(patid, BMI)]
  tmp[BMI >=40, sev_obesity := 1]
  

  write_parquet(tmp, paste0(data_files, "BMI_", year, ".parquet"))
  return(summary(tmp$BMI))
  
}


weight_in_kg <- read_parquet(paste0(data_files, "weight_part.parquet"))
height <- read_parquet(paste0(data_files, "height_part.parquet"))
bmi_data <- read_parquet(paste0(data_files, "bmi_part.parquet"))

weight_in_kg[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
weight_in_kg <- weight_in_kg[order(-obsdate)]
height[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]
bmi_data[, obsdate := as.Date(obsdate, format = "%d/%m/%Y")]

t1 <- BMI_by_cohort(2019, weight_in_kg, height, bmi_data)
t2 <- BMI_by_cohort(2020, weight_in_kg, height, bmi_data)
t3 <- BMI_by_cohort(2021, weight_in_kg, height, bmi_data)
t4 <- BMI_by_cohort(2022, weight_in_kg, height, bmi_data)
t5 <- BMI_by_cohort(2023, weight_in_kg, height, bmi_data)

