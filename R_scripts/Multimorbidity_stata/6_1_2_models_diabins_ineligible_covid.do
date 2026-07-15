****************************************************************************
* Name: 		6_1_2_models_diabetes_ins_ineligible_covid
* Date created: 16/10/2025
*  
* Description:    
*
*  Fits diabetes severity (insulin use) measures GLM models for age ineligible accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master4_run models)
*
* Last updated: 20/10/2025
****************************************************************************

*****************************************************************************

/***** Generate binary variable for other clinical morbidity (including chronic kidney disease) i.e. has at least one of heart, liver, lung, 
asplenia, cns, asthma, or immuno-suppression */

gen other_morb_diabins = 0 if diabetes_new==1

replace other_morb_diabins = 1 if (heart_new + liver_new + lung_new + kidney_new + asplenia_new + cns_new + asthma_new + immuno_sup_new)>0 & diabetes_new==1

label values other_morb_diabins clbl

tab other_morb_diabins


*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Model 1 (+ Age)") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value")

putexcel F2 = ("Model 2 (+ Age, morbidity)") 
putexcel F3 = ("Coefficient") 
putexcel G3 = ("Lower CI") 
putexcel H3 = ("Upper CI")
putexcel I3 = ("P-value")  

putexcel J2 = ("Model 3 (+ Age, morbidity, sex, IMD, region)") 
putexcel J3 = ("Coefficient") 
putexcel K3 = ("Lower CI") 
putexcel L3 = ("Upper CI")
putexcel M3 = ("P-value") 

putexcel N2 = ("Model 4 (+ Age, morbidity, sex, IMD, region, ethnicity)") 
putexcel N3 = ("Coefficient") 
putexcel O3 = ("Lower CI") 
putexcel P3 = ("Upper CI")
putexcel Q3 = ("P-value") 

putexcel R2 = ("Model 5 (Model 3 (ethnicity recorded only))") 
putexcel R3 = ("Coefficient") 
putexcel S3 = ("Lower CI") 
putexcel T3 = ("Upper CI")
putexcel U3 = ("P-value") 

putexcel A4 = ("Insulin use (Type II diabetes)") 
putexcel A5 = ("No") 
putexcel A6 = ("Yes") 

putexcel A7 = ("Age") 
putexcel A8 = ("<40") 
putexcel A9 = ("40-49") 

putexcel A10 = ("Other clinical morbidity") 
putexcel A11 = ("No") 
putexcel A12 = ("Yes")

putexcel A13 = ("Gender") 
putexcel A14 = ("Male") 
putexcel A15 = ("Female")

putexcel A16 = ("IMD quintile") 
putexcel A17 = ("1 (Most deprived)") 
putexcel A18 = ("2") 
putexcel A19 = ("3")
putexcel A20 = ("4") 
putexcel A21 = ("5 (Least deprived)") 

putexcel A22 = ("Region") 
putexcel A23 = ("North East") 
putexcel A24 = ("North West") 
putexcel A25 = ("Yorkshire & Humber")
putexcel A26 = ("East Midlands") 
putexcel A27 = ("West Midlands") 
putexcel A28 = ("East of England")
putexcel A29 = ("London") 
putexcel A30 = ("South East") 
putexcel A31 = ("South West") 

putexcel A32 = ("Ethnicity")
putexcel A33 = ("White") 
putexcel A34 = ("Asian") 
putexcel A35 = ("Black")
putexcel A36 = ("Other") 
putexcel A37 = ("Mixed") 
*putexcel A38 = ("Unknown") 


putexcel B5 = ("Reference") 
putexcel F5 = ("Reference") 
putexcel J5 = ("Reference") 
putexcel N5 = ("Reference") 
putexcel R5 = ("Reference") 

putexcel B8 = ("Reference") 
putexcel F8 = ("Reference") 
putexcel J8 = ("Reference") 
putexcel N8 = ("Reference") 
putexcel R8 = ("Reference") 
 
putexcel F11 = ("Reference") 
putexcel J11 = ("Reference") 
putexcel N11 = ("Reference") 
putexcel R11 = ("Reference") 

putexcel J14 = ("Reference") 
putexcel N14 = ("Reference") 
putexcel R14 = ("Reference") 
 
putexcel J17 = ("Reference") 
putexcel N17 = ("Reference") 
putexcel R17 = ("Reference") 

putexcel J23 = ("Reference") 
putexcel N23 = ("Reference") 
putexcel R23 = ("Reference") 
 
putexcel N33 = ("Reference") 

putexcel save


***Run GLM Model 1 (diabetes insulin use + age) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.age_cat if age_eligible==0 & gender<3 & t2==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel B6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel C6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel D6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel E6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel B9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel C9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel D9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel E9 = matrix(myres[4,4]), nformat("#,##0.0000")

putexcel save



***Run GLM Model 2 (diabetes insulin use + age + other clinical morbidity) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.age_cat i.other_morb_diabins if age_eligible==0 & gender<3 & t2==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel F6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel G6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel H6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel I6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel F9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel G9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel H9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel I9 = matrix(myres[4,4]), nformat("#,##0.0000")

*** Other clinical morbidity
putexcel F12 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel G12 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel H12 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel I12 = matrix(myres[4,6]), nformat("#,##0.0000")


putexcel save


***Run GLM Model 3 (Diabetes insulin use + age + other clinical morbidity + sex + IMD + region) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.age_cat i.other_morb_diabins i.gender i.imd_5 i.region if age_eligible==0 & gender<3 & t2==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel J6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel K6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel L6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel M6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel J9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel K9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel L9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel M9 = matrix(myres[4,4]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel J12 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel K12 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel L12 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel M12 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Gender
putexcel J15 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel K15 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel L15 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel M15 = matrix(myres[4,8]), nformat("#,##0.0000")

*** IMD
putexcel J18 = matrix(myres[1,10]), nformat("#,##0.00")
putexcel J19 = matrix(myres[1,11]), nformat("#,##0.00") 
putexcel J20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel J21 = matrix(myres[1,13]), nformat("#,##0.00") 

putexcel K18 = matrix(myres[5,10]), nformat("#,##0.00")
putexcel K19 = matrix(myres[5,11]), nformat("#,##0.00") 
putexcel K20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel K21 = matrix(myres[5,13]), nformat("#,##0.00") 

putexcel L18 = matrix(myres[6,10]), nformat("#,##0.00")
putexcel L19 = matrix(myres[6,11]), nformat("#,##0.00") 
putexcel L20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel L21 = matrix(myres[6,13]), nformat("#,##0.00") 

putexcel M18 = matrix(myres[4,10]), nformat("#,##0.0000")
putexcel M19 = matrix(myres[4,11]), nformat("#,##0.0000") 
putexcel M20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel M21 = matrix(myres[4,13]), nformat("#,##0.0000") 

*** Region
putexcel J24 = matrix(myres[1,15]), nformat("#,##0.00")
putexcel J25 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel J26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel J27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel J28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel J29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel J30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel J31 = matrix(myres[1,22]), nformat("#,##0.00") 

putexcel K24 = matrix(myres[5,15]), nformat("#,##0.00")
putexcel K25 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel K26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel K27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel K28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel K29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel K30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel K31 = matrix(myres[5,22]), nformat("#,##0.00") 

putexcel L24 = matrix(myres[6,15]), nformat("#,##0.00")
putexcel L25 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel L26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel L27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel L28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel L29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel L30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel L31 = matrix(myres[6,22]), nformat("#,##0.00") 

putexcel M24 = matrix(myres[4,15]), nformat("#,##0.0000")
putexcel M25 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel M26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel M27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel M28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel M29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel M30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel M31 = matrix(myres[4,22]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 4 (Diabetes insulin use + age + other clinical morbidity + sex + IMD + region + ethnicity) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.age_cat i.other_morb_diabins i.gender i.imd_5 i.region i.ethnicity_5 if age_eligible==0 & gender<3 & t2==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel N6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel O6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel P6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel Q6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel N9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel O9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel P9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel Q9 = matrix(myres[4,4]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel N12 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel O12 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel P12 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel Q12 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Gender
putexcel N15 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel O15 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel P15 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel Q15 = matrix(myres[4,8]), nformat("#,##0.0000")

*** IMD
putexcel N18 = matrix(myres[1,10]), nformat("#,##0.00")
putexcel N19 = matrix(myres[1,11]), nformat("#,##0.00") 
putexcel N20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel N21 = matrix(myres[1,13]), nformat("#,##0.00") 

putexcel O18 = matrix(myres[5,10]), nformat("#,##0.00")
putexcel O19 = matrix(myres[5,11]), nformat("#,##0.00") 
putexcel O20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel O21 = matrix(myres[5,13]), nformat("#,##0.00") 

putexcel P18 = matrix(myres[6,10]), nformat("#,##0.00")
putexcel P19 = matrix(myres[6,11]), nformat("#,##0.00") 
putexcel P20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel P21 = matrix(myres[6,13]), nformat("#,##0.00") 

putexcel Q18 = matrix(myres[4,10]), nformat("#,##0.0000")
putexcel Q19 = matrix(myres[4,11]), nformat("#,##0.0000") 
putexcel Q20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel Q21 = matrix(myres[4,13]), nformat("#,##0.0000") 

*** Region
putexcel N24 = matrix(myres[1,15]), nformat("#,##0.00")
putexcel N25 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel N26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel N27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel N28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel N29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel N30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel N31 = matrix(myres[1,22]), nformat("#,##0.00") 

putexcel O24 = matrix(myres[5,15]), nformat("#,##0.00")
putexcel O25 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel O26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel O27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel O28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel O29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel O30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel O31 = matrix(myres[5,22]), nformat("#,##0.00") 

putexcel P24 = matrix(myres[6,15]), nformat("#,##0.00")
putexcel P25 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel P26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel P27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel P28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel P29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel P30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel P31 = matrix(myres[6,22]), nformat("#,##0.00") 

putexcel Q24 = matrix(myres[4,15]), nformat("#,##0.0000")
putexcel Q25 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel Q26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel Q27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel Q28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel Q29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel Q30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel Q31 = matrix(myres[4,22]), nformat("#,##0.0000") 

*** Ethnicity
putexcel N34 = matrix(myres[1,24]), nformat("#,##0.00")
putexcel N35 = matrix(myres[1,25]), nformat("#,##0.00") 
putexcel N36 = matrix(myres[1,26]), nformat("#,##0.00") 
putexcel N37 = matrix(myres[1,27]), nformat("#,##0.00") 
putexcel N38 = matrix(myres[1,28]), nformat("#,##0.00")

putexcel O34 = matrix(myres[5,24]), nformat("#,##0.00")
putexcel O35 = matrix(myres[5,25]), nformat("#,##0.00") 
putexcel O36 = matrix(myres[5,26]), nformat("#,##0.00") 
putexcel O37 = matrix(myres[5,27]), nformat("#,##0.00") 
putexcel O38 = matrix(myres[5,28]), nformat("#,##0.00")

putexcel P34 = matrix(myres[6,24]), nformat("#,##0.00")
putexcel P35 = matrix(myres[6,25]), nformat("#,##0.00") 
putexcel P36 = matrix(myres[6,26]), nformat("#,##0.00") 
putexcel P37 = matrix(myres[6,27]), nformat("#,##0.00") 
putexcel P38 = matrix(myres[6,28]), nformat("#,##0.00")

putexcel Q34 = matrix(myres[4,24]), nformat("#,##0.0000")
putexcel Q35 = matrix(myres[4,25]), nformat("#,##0.0000") 
putexcel Q36 = matrix(myres[4,26]), nformat("#,##0.0000") 
putexcel Q37 = matrix(myres[4,27]), nformat("#,##0.0000") 
putexcel Q38 = matrix(myres[4,28]), nformat("#,##0.0000")

putexcel save


***Run GLM Model 5 (Diabetes insulin use + age + other clinical morbidity + sex + IMD + region) for those who aren't age eligible (only those with ethnicity recorded)

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabins_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.age_cat i.other_morb_diabins i.gender i.imd_5 i.region if age_eligible==0 & gender<3 & t2==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel R6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel S6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel T6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel U6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel R9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel S9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel T9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel U9 = matrix(myres[4,4]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel R12 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel S12 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel T12 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel U12 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Gender
putexcel R15 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel S15 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel T15 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel U15 = matrix(myres[4,8]), nformat("#,##0.0000")

*** IMD
putexcel R18 = matrix(myres[1,10]), nformat("#,##0.00")
putexcel R19 = matrix(myres[1,11]), nformat("#,##0.00") 
putexcel R20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel R21 = matrix(myres[1,13]), nformat("#,##0.00") 

putexcel S18 = matrix(myres[5,10]), nformat("#,##0.00")
putexcel S19 = matrix(myres[5,11]), nformat("#,##0.00") 
putexcel S20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel S21 = matrix(myres[5,13]), nformat("#,##0.00") 

putexcel T18 = matrix(myres[6,10]), nformat("#,##0.00")
putexcel T19 = matrix(myres[6,11]), nformat("#,##0.00") 
putexcel T20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel T21 = matrix(myres[6,13]), nformat("#,##0.00") 

putexcel U18 = matrix(myres[4,10]), nformat("#,##0.0000")
putexcel U19 = matrix(myres[4,11]), nformat("#,##0.0000") 
putexcel U20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel U21 = matrix(myres[4,13]), nformat("#,##0.0000") 

*** Region
putexcel R24 = matrix(myres[1,15]), nformat("#,##0.00")
putexcel R25 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel R26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel R27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel R28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel R29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel R30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel R31 = matrix(myres[1,22]), nformat("#,##0.00") 

putexcel S24 = matrix(myres[5,15]), nformat("#,##0.00")
putexcel S25 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel S26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel S27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel S28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel S29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel S30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel S31 = matrix(myres[5,22]), nformat("#,##0.00") 

putexcel T24 = matrix(myres[6,15]), nformat("#,##0.00")
putexcel T25 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel T26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel T27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel T28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel T29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel T30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel T31 = matrix(myres[6,22]), nformat("#,##0.00") 

putexcel U24 = matrix(myres[4,15]), nformat("#,##0.0000")
putexcel U25 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel U26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel U27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel U28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel U29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel U30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel U31 = matrix(myres[4,22]), nformat("#,##0.0000") 

putexcel save

