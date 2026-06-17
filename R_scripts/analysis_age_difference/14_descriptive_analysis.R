###############################################################################
#Descriptive analysis
################################################################################
all_cohorts <- list.files(data_files, pattern = "study_pop_agediff")
years <- c(2019, 2020, 2021, 2022, 2023)

###Summary table for study cohort
summary_table <- function(data, cols){
  
  final_tab <- data.frame()
  
  for(i in 1:length(cols)){
    
    tab <- data %>%
      tabyl(cols[i])%>%
      dplyr::mutate(percent = round((percent*100), digits = 1))
    
    if(any(colnames(tab)== "valid_percent")){
      tab <- tab %>%
        dplyr::mutate(valid_percent = round((valid_percent*100), digits = 1))
    } else{
      tab$valid_percent <-  rep(NA, times= nrow(tab))
    }
    
    tab$cat <- rep(colnames(tab)[1], times = nrow(tab))
    colnames(tab) <- c("var", "n", "per", "per_NA_removed", "cat")
    
    final_tab <- rbind(final_tab, tab)}
  
  final_tab <- cbind(cat = final_tab[, 5], final_tab[, 1:4])
  return(final_tab)
}

for(i in 1:length(years)){
  print(years[i])
  df <- data.table(read_parquet(paste0(data_files, "study_pop_agediff", years[i], ".parquet")))
  df$imd_5 <-factor(df$imd_5, levels = c(1:5), labels = c("1 (least deprived)", "2", "3", "4", "5 (most deprived)"))
  df<- data.table(df)
  
  #print follow up time overall
  print(nrow(df))
  df[, fu_time := as.double(difftime( end_fu,start_fu, units = "days"))]
  print(summary(df$fu_time))
  
  #print follow up time accounting for vaccination
  print(summary(df$fu_vac_days))

  # proportion censored unvaccinated
  max_date <- max(df$end_fu_vac)
  print(nrow(df))
  print(nrow(df[vac_status=="unvaccinated"]))
  print("N censored before end of follow-up unvaccinated")
  print(nrow(df[vac_status=="unvaccinated" & end_fu_vac<max_date]))
  
  tab1 <- summary_table(df, cols = c("vac_status", "gender", "age_group", "region", "ethnicity_5", 
                                     "imd_5", "diabetes", "heart", "liver",
                                    "lung", "kidney", "asplenia", "cns", "asthma",
                                    "immuno_sup", "sev_obesity"))
  tab1 <- data.table(tab1)[var != "No"]
  tab1[, N_per:= paste0(n, " (", per, ")")]
  
  N <- data.table(cat = NA, var = "N", n = NA, per = NA, per_NA_removed = NA, 
                  N_per = as.character(nrow(df)))
  fu <- data.table(cat = NA, var = "median FU (IQR)", n = NA, per = NA, per_NA_removed = NA, 
                   N_per = paste0(summary(df$fu_vac_days)[[3]], " (", summary(df$fu_vac_days)[[2]], "-",
                                                           summary(df$fu_vac_days)[[5]], ")"))
  tab1 <- rbind(N, fu, tab1)

  write.csv2(tab1, paste0(result_files, "summary_tab_", years[i], ".csv"), dec = ".")

}

#get a nicer table
tabs <- list.files(result_files, pattern = "summary_tab")
t1 <- data.table(vroom(paste0(result_files, tabs[1])))
t1<- t1[var != "Male" & var != "Indetermined"]
t1<- t1[, list(var, N_per)]

for(i in 2:length(tabs)){
  t <- data.table(vroom(paste0(result_files, tabs[i])))
  t<- t[var != "Male" & var != "Indetermined"]
  t<- t[, list(var, N_per)]
  t1 <- cbind(t1, t)
  fin <- rbind(N, fu, tab1)
}
colnames(t1) <- c("2019", "2019", "2020", "2020", "2021", "2021", "2022", "2022", "2023", "2023")
write.csv(t1, paste0(result_files, "Table1.csv"), dec = ".")

#create summary table by cohort and age group
for(i in 1:length(years)){
  
  ages <- c("40-49", "50-64", "65-69")
  tables <- list()
  
  df <- data.table(read_parquet(paste0(data_files, "study_pop_agediff", years[i], ".parquet")))
  df$imd_5 <-factor(df$imd_5, levels = c(1:5), labels = c("1 (least deprived)", "2", "3", "4", "5 (most deprived)"))
  df<- data.table(df)
  
  #print follow up time
  print(nrow(df))

  for(j in 1:length(ages)){
    
    tmp <- df[age_group == ages[j]]
    tab1 <- summary_table(tmp, cols = c("vac_status", "gender", "region", "ethnicity_5", 
                                       "imd_5", "diabetes", "heart", "liver",
                                       "lung", "kidney", "asplenia", "cns", "asthma",
                                       "immuno_sup", "sev_obesity"))
    tab1 <- data.table(tab1)[var != "No"]
    tab1[, N_per:= paste0(n, " (", per, ")")]
    tab1<- tab1[var != "Male" & var != "Indetermined"]
    tab1<- tab1[, list(var, N_per)]
    tab1[, var := as.character(var)]
    ind = tab1$var=="Yes"
    tab1$var[ind] <- c("diabetes", "heart", "liver",
                         "lung", "kidney", "asplenia", "cns", "asthma",
                         "immuno_sup", "sev_obesity")
    N <- data.table(var = "N", N_per = as.character(nrow(tmp)))
    fu <- data.table(var = "median FU (IQR)", N_per = paste0(summary(tmp$fu_vac_days)[[3]], " (", summary(tmp$fu_vac_days)[[2]], "-",
                                                             summary(tmp$fu_vac_days)[[5]], ")"))
    fin <- rbind(N, fu, tab1)
    tables[[j]] <- fin
    rm(fin)
  }

  age_tab <- cbind(tables[[1]], tables[[2]], tables[[3]])
  age_tab <- age_tab[, c(1, 2, 4, 6)]
  names(age_tab) = c("variable", "age40_49", "age50_64", "age_65_69")
  write.csv(age_tab, paste0(result_files, "Table1_agesplit_", years[i], ".csv"), dec = ".")
}

###############################################################################
# summarise flu uptake per year
library(dplyr)
source('calc_ir.R')

# function to collate flu uptake by year
summary_coverage = function(group) {
  tmp1 = tmp
  group_name = group
    if (group != "All") { 
      tmp1$group = tmp1[, get(group)]
      tmp1 = subset(tmp1, group=="Yes")
    }
  
  summary = tmp1 %>% 
    summarise(age_group = "All",
              year = years[i],
              group = group_name,
              N = length(patid),
              N_vax = sum(vac_status=="vaccinated"),
              exposure = sum(fu_vac_days)) %>%
    mutate(
      prop_vax = round(N_vax/N*100,1),
      ir_py = round(calc_ir(N_vax, exposure)$ir/1000,2),
      ir_py_lower = round(calc_ir(N_vax, exposure)$ir_lower_ci/1000,2),
      ir_py_upper = round(calc_ir(N_vax, exposure)$ir_upper_ci/1000,2)
    )
  
  summary_age = tmp1 %>% 
    group_by(age_group) %>%
    summarise(year = years[i],
              group = group_name,
              N = length(patid),
              N_vax = sum(vac_status=="vaccinated"),
              exposure = sum(fu_vac_days)) %>%
    mutate(
      prop_vax = round(N_vax/N*100,1),
      ir_py = round(calc_ir(N_vax, exposure)$ir/1000,2),
      ir_py_lower = round(calc_ir(N_vax, exposure)$ir_lower_ci/1000,2),
      ir_py_upper = round(calc_ir(N_vax, exposure)$ir_upper_ci/1000,2)
    )
  
  summary = rbind(summary, summary_age)
  return(summary)
}

for(i in 1:length(all_cohorts)){
  tmp <- data.table(read_parquet(paste0(data_files, all_cohorts[i])))
  summary_year = rbind(
    summary_coverage("All"),
    summary_coverage("diabetes"),
    summary_coverage("heart"),
    summary_coverage("liver"),
    summary_coverage("lung"),
    summary_coverage("kidney"),
    summary_coverage("asplenia"),
    summary_coverage("cns"),
    summary_coverage("asthma"),
    summary_coverage("immuno_sup"),
    summary_coverage("sev_obesity")
  )
  if (i==1) { 
    summary_collated = summary_year 
    } else {
    summary_collated = rbind(summary_collated, summary_year)
  }
}

write.table(summary_collated, paste0(result_files, "yearly_uptake_by_group.csv"), dec = ".", sep = "\t", row.names = F)