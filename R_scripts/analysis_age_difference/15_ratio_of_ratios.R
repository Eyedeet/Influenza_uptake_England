#####CRUDE ratios of ratios
library(glm2)
all_cohorts <- list.files(data_files, pattern = "study_pop_agediff")


ratio_of_ratios_crude <- function(n1, n2, year1, year2, age1, age2, phase){

  df1 <- data.table(read_parquet(paste0(data_files, all_cohorts[n1])))
  #assign one day of FU if censored on the same day
  df1[fu_vac_days == 0, fu_vac_days :=1]

  df1[, year := year1]
  df1 <- df1[age_group == age1 | age_group == age2]
  df1[vac_status == "unvaccinated", vac := 0]
  df1[vac_status == "vaccinated", vac := 1]

  df2 <- data.table(read_parquet(paste0(data_files, all_cohorts[n2])))
  #assign one day of FU if censored on the same day
  df2[fu_vac_days == 0, fu_vac_days :=1]
  
  df2[, year := year2]
  df2 <- df2[age_group == age1 | age_group == age2]
  df2[vac_status == "unvaccinated", vac := 0]
  df2[vac_status == "vaccinated", vac := 1]

  df<- rbind(df1, df2)
  mod1 <- glm(vac ~ year + offset(log(fu_vac_days)), family = poisson(link = "log"), data = df[age_group == age1])
  mod2 <- glm(vac ~ year + offset(log(fu_vac_days)), family = poisson(link = "log"), data = df[age_group == age2])

  irr1 <- exp(coef(mod1))
  irr2 <- exp(coef(mod2))
  
  rob_se1 <- sqrt(cluster.vcov(mod1, cluster = df[age_group == age1, {{patid}}])[[2,2]])
  rob_se2 <- sqrt(cluster.vcov(mod2, cluster = df[age_group == age2, {{patid}}])[[2,2]])
  
  lb1 <- exp(coef(mod1)[[2]] - 1.96*rob_se1)
  ub1 <- exp(coef(mod1)[[2]] + 1.96*rob_se1)
  
  lb2 <- exp(coef(mod2)[[2]] - 1.96*rob_se2)
  ub2 <- exp(coef(mod2)[[2]] + 1.96*rob_se2)
  
  ratio_irr <- irr2[[2]]/irr1[[2]]
  
  ratio_se <- sqrt(rob_se1^2 + rob_se2^2)
  lower_bound <- exp(log(ratio_irr) - 1.96 * ratio_se)
  upper_bound <- exp(log(ratio_irr) + 1.96 * ratio_se)
  age_comp <- paste0(age2, " vs. ", age1)
  
  res <- data.frame(ratio_of_ratios = c(ratio_irr, irr1[[2]], irr2[[2]]),
                    CI_lb = c(lower_bound, lb1, lb2),  
                    CI_ub = c(upper_bound, ub1, ub2), 
                    ages = c(paste0(age2, " vs. ", age1),  age1, age2),
                    years = rep(paste0(year1, " vs. ", year2), times = 3),
                    strata = rep("Overall", times = 3),
                    phase = rep(phase, times = 3))

  rm(df1)
  rm(df2)
  rm(ratio_se)
  rm(ratio_irr)
  rm(irr1)
  rm(irr2)
  rm(rob_se1)
  rm(rob_se2)
  rm(lower_bound)
  rm(upper_bound)
  return(res)
}

ratio_of_ratios_cond <- function(n1, n2, cond, year1, year2, age1, age2, phase){
  
  df1 <- data.table(read_parquet(paste0(data_files, all_cohorts[n1])))
  
  #assign one day of FU if censored on the same day
  df1[fu_vac_days == 0, fu_vac_days :=1]
  
  #limit to condition
  df1 <- df1[get(cond) == "Yes"]
  
  df1[, year := year1]
  df1 <- df1[age_group == age1 | age_group == age2]
  df1[vac_status == "unvaccinated", vac := 0]
  df1[vac_status == "vaccinated", vac := 1]

  df2 <- data.table(read_parquet(paste0(data_files, all_cohorts[n2])))
  #assign one day of FU if censored on the same day
  df2[fu_vac_days == 0, fu_vac_days :=1]
  
  #limit to condition
  df2 <- df2[get(cond) == "Yes"]
  
  df2[, year := year2]
  df2 <- df2[age_group == age1 | age_group == age2]
  df2[vac_status == "unvaccinated", vac := 0]
  df2[vac_status == "vaccinated", vac := 1]

  df<- rbind(df1, df2)
  mod1 <- glm(vac ~ year + offset(log(fu_vac_days)), family = poisson(link = "log"), data = df[age_group == age1])
  mod2 <- glm(vac ~ year + offset(log(fu_vac_days)), family = poisson(link = "log"), data = df[age_group == age2])
  
  irr1 <- exp(coef(mod1))
  irr2 <- exp(coef(mod2))
  
  rob_se1 <- sqrt(cluster.vcov(mod1, cluster = df[age_group == age1, {{patid}}])[[2,2]])
  rob_se2 <- sqrt(cluster.vcov(mod2, cluster = df[age_group == age2, {{patid}}])[[2,2]])
  
  lb1 <- exp(coef(mod1)[[2]] - 1.96*rob_se1)
  ub1 <- exp(coef(mod1)[[2]] + 1.96*rob_se1)
  
  lb2 <- exp(coef(mod2)[[2]] - 1.96*rob_se2)
  ub2 <- exp(coef(mod2)[[2]] + 1.96*rob_se2)
  
  ratio_irr <- irr2[[2]]/irr1[[2]]
  
  ratio_se <- sqrt(rob_se1^2 + rob_se2^2)
  lower_bound <- exp(log(ratio_irr) - 1.96 * ratio_se)
  upper_bound <- exp(log(ratio_irr) + 1.96 * ratio_se)
  age_comp <- paste0(age2, " vs. ", age1)
  
  res <- data.frame(ratio_of_ratios = c(ratio_irr, irr1[[2]], irr2[[2]]),
                    CI_lb = c(lower_bound, lb1, lb2),  
                    CI_ub = c(upper_bound, ub1, ub2), 
                    ages = c(paste0(age2, " vs. ", age1),  age1, age2),
                    years = rep(paste0(year1, " vs. ", year2), times = 3),
                    strata = rep(cond, times = 3),
                    phase = rep(phase, times = 3))
  rm(df1)
  rm(ratio_se)
  rm(ratio_irr)
  rm(irr1)
  rm(irr2)
  rm(rob_se1)
  rm(rob_se2)
  rm(lower_bound)
  rm(upper_bound)
  rm(df2)
  return(res)
}

#crude analysis

###2019/20 vs 2020/21
#50-64 vs 40-49
res1_crude <- ratio_of_ratios_crude(1, 2, year1 = "2019/20", year2 = "2020/21",
                                       age1 = "40-49", age2 = "50-64", phase = "increase")

#50-64 vs 65-69
res2_crude <- ratio_of_ratios_crude(1, 2, year1 = "2019/20", year2 = "2020/21",
                                       age1 = "65-69", age2 = "50-64", phase = "increase")

###2019/20 vs 2021/22
#50-64 vs 40-49
res3_crude <- ratio_of_ratios_crude(1, 3, year1 = "2019/20", year2 = "2021/22",
                                       age1 = "40-49", age2 = "50-64", phase = "increase")

#50-64 vs 65-69
res4_crude <- ratio_of_ratios_crude(1, 3, year1 = "2019/20", year2 = "2021/22",
                                       age1 = "65-69", age2 = "50-64", phase = "increase")

###2022/23 vs 2023/24
#50-64 vs 40-49
res5_crude <- ratio_of_ratios_crude(4, 5, year1 = "2022/23", year2 = "2023/24",
                                       age1 = "40-49", age2 = "50-64", phase = "decrease")

#50-64 vs 65-69
res6_crude <- ratio_of_ratios_crude(4, 5, year1 = "2022/23", year2 = "2023/24",
                                       age1 = "65-69", age2 = "50-64", phase = "decrease")



##2020/21 vs 2021/22
#50-64 vs 40-49
con1_cr <- ratio_of_ratios_crude(2, 3, year1 = "2020/21", year2 = "2021/22",
                                    age1 = "40-49", age2 = "50-64", phase = "no")

#50-64 vs 65-69
con2_cr <- ratio_of_ratios_crude(2, 3, year1 = "2020/21", year2 = "2021/22",
                                    age1 = "65-69", age2 = "50-64", phase = "no")

#2021/22 vs 2022/23
con3_cr <- ratio_of_ratios_crude(3, 4, year1 = "2021/22", year2 = "2022/23",
                                     age1 = "40-49", age2 = "50-64", phase = "no")

#50-64 vs 65-69
con4_cr <- ratio_of_ratios_crude(3, 4,  year1 = "2021/22", year2 = "2022/23",
                                    age1 = "65-69", age2 = "50-64", phase = "no")

summary_tab1 <- rbind(res1_crude, res2_crude, res3_crude, 
                      res4_crude, res5_crude, res6_crude)
summary_tab_contr <- rbind(con1_cr, con2_cr, con3_cr, con4_cr)
all <- rbind(summary_tab1,  summary_tab_contr)
all <- data.table(all)
all[, output := paste0(round(ratio_of_ratios, digits = 2),
                       " (", round(CI_lb, digits = 2), "-", round(CI_ub, digits = 2), ")")]
write.table(all, paste0(result_files, "Ratio_of_ratios_all.csv"), dec = ".", row.names = F)

################################################################################
all_cond <- c("diabetes", "heart", "liver", "lung", "kidney", "asplenia", "cns",
              "asthma", "immuno_sup", "sev_obesity")

for(i in 1:length(all_cond)){
  
  ###2019/20 vs 2020/21
  #50-64 vs 40-49
  res1_crude <- ratio_of_ratios_cond(1, 2, cond = all_cond[i], year1 = "2019/20", year2 = "2020/21",
                                        age1 = "40-49", age2 = "50-64", phase = "increase")
  
  #50-64 vs 65-69
  res2_crude <- ratio_of_ratios_cond(1, 2, cond = all_cond[i],year1 = "2019/20", year2 = "2020/21",
                                        age1 = "65-69", age2 = "50-64", phase = "increase")
  
  ###2019/20 vs 2021/22
  #50-64 vs 40-49
  res3_crude <- ratio_of_ratios_cond(1, 3, cond = all_cond[i],year1 = "2019/20", year2 = "2021/22",
                                        age1 = "40-49", age2 = "50-64", phase = "increase")
  
  #50-64 vs 65-69
  res4_crude <- ratio_of_ratios_cond(1, 3,cond = all_cond[i], year1 = "2019/20", year2 = "2021/22",
                                        age1 = "65-69", age2 = "50-64", phase = "increase")
  
  ###2022/23 vs 2023/24
  #50-64 vs 40-49
  res5_crude <- ratio_of_ratios_cond(4, 5,cond = all_cond[i], year1 = "2022/23", year2 = "2023/24",
                                        age1 = "40-49", age2 = "50-64", phase = "decrease")
  
  #50-64 vs 65-69
  res6_crude <- ratio_of_ratios_cond(4, 5,cond = all_cond[i], year1 = "2022/23", year2 = "2023/24",
                                        age1 = "65-69", age2 = "50-64", phase = "decrease")
  
  #crude
  ##2020/21 vs 2021/22
  #50-64 vs 40-49
  con1_cr <- ratio_of_ratios_cond(2, 3, cond = all_cond[i],year1 = "2020/21", year2 = "2021/22",
                                     age1 = "40-49", age2 = "50-64", phase = "no")
  
  #50-64 vs 65-69
  con2_cr <- ratio_of_ratios_cond(2, 3 ,cond = all_cond[i], year1 = "2020/21", year2 = "2021/22",
                                     age1 = "65-69", age2 = "50-64", phase = "no")
  
  #2021/22 vs 2022/23
  con3_cr <- ratio_of_ratios_cond(3, 4,  cond = all_cond[i],year1 = "2021/22", year2 = "2022/23",
                                      age1 = "40-49", age2 = "50-64", phase = "no")
  
  #50-64 vs 65-69
  con4_cr <- ratio_of_ratios_cond(3, 4, cond = all_cond[i], year1 = "2021/22", year2 = "2022/23",
                                     age1 = "65-69", age2 = "50-64", phase = "no")
  
  
  summary_tab1 <- rbind(res1_crude, res2_crude, res3_crude, 
                        res4_crude, res5_crude, res6_crude)
  summary_tab_contr <- rbind(con1_cr, con2_cr, con3_cr, con4_cr)
  all <- rbind(summary_tab1, summary_tab_contr)
  all <- data.table(all)
  all[, output := paste0(round(ratio_of_ratios, digits = 2),
                         " (", round(CI_lb, digits = 2), "-", round(CI_ub, digits = 2), ")")]
  write.table(all, paste0(result_files, "Ratio_of_ratios_", all_cond[i], ".csv"), dec = ".", row.names = F)
  print(paste0("Success", all_cond[i]))
}

# collate results
all_models <- list.files(result_files, pattern = "Ratio_of_ratios_")
dt <- data.table(vroom(paste0(result_files, all_models[1])))
for(i in 2:length(all_models)){
  tmp <- data.table(vroom(paste0(result_files, all_models[i])))
  tmp <- unique(tmp)
  dt <- rbind(dt, tmp)
}
dt <- unique(dt)
write.table(dt, paste0(result_files, "Ratio_of_ratios_collated.csv"), dec = ".", row.names = F)

