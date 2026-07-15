****************************************************************************
* Name: 		4_1_2_models_diabetes_comp_ineligible_covid
* Date created: 06/10/2025
*  
* Description:    
*
*  Fits diabetes severity complications measures GLM models for age ineligible (during covid) accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master4_run models)
*
* Last updated: 20/10/2025
****************************************************************************

*****************************************************************************

/***** Generate binary variable for other clinical morbidity (excluding chronic kidney disease) i.e. has at least one of heart, liver, lung, 
asplenia, cns, asthma, or immuno-suppression */

gen other_morb_diabcomp = 0 if diabetes_new==1

replace other_morb_diabcomp = 1 if (heart_new + liver_new + lung_new + asplenia_new + cns_new + asthma_new + immuno_sup_new)>0 & diabetes_new==1

label values other_morb_diabcomp clbl

tab other_morb_diabcomp


*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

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

putexcel A4 = ("Diabetes complications") 
putexcel A5 = ("None") 
putexcel A6 = ("1 complication") 
putexcel A7 = ("2 complications")
putexcel A8 = ("3 complications") 

putexcel A9 = ("Age") 
putexcel A10 = ("<40") 
putexcel A11 = ("40-49") 

putexcel A12 = ("Other clinical morbidity") 
putexcel A13 = ("No") 
putexcel A14 = ("Yes")

putexcel A15 = ("Gender") 
putexcel A16 = ("Male") 
putexcel A17 = ("Female")

putexcel A18 = ("IMD quintile") 
putexcel A19 = ("1 (Most deprived)") 
putexcel A20 = ("2") 
putexcel A21 = ("3")
putexcel A22 = ("4") 
putexcel A23 = ("5 (Least deprived)") 

putexcel A24 = ("Region") 
putexcel A25 = ("North East") 
putexcel A26 = ("North West") 
putexcel A27 = ("Yorkshire & Humber")
putexcel A28 = ("East Midlands") 
putexcel A29 = ("West Midlands") 
putexcel A30 = ("East of England")
putexcel A31 = ("London") 
putexcel A32 = ("South East") 
putexcel A33 = ("South West") 

putexcel A34 = ("Ethnicity")
putexcel A35 = ("White") 
putexcel A36 = ("Asian") 
putexcel A37 = ("Black")
putexcel A38 = ("Other") 
putexcel A39 = ("Mixed") 
*putexcel A40 = ("Unknown") 


putexcel B5 = ("Reference") 
putexcel F5 = ("Reference") 
putexcel J5 = ("Reference") 
putexcel N5 = ("Reference") 
putexcel R5 = ("Reference") 

putexcel B10 = ("Reference") 
putexcel F10 = ("Reference") 
putexcel J10 = ("Reference") 
putexcel N10 = ("Reference") 
putexcel R10 = ("Reference") 
 
putexcel F13 = ("Reference") 
putexcel J13 = ("Reference") 
putexcel N13 = ("Reference") 
putexcel R13 = ("Reference") 

putexcel J16 = ("Reference") 
putexcel N16 = ("Reference") 
putexcel R16 = ("Reference") 
 
putexcel J19 = ("Reference") 
putexcel N19 = ("Reference") 
putexcel R19 = ("Reference") 

putexcel J25 = ("Reference") 
putexcel N25 = ("Reference") 
putexcel R25 = ("Reference") 
 
putexcel N35 = ("Reference") 

putexcel save


***Run GLM Model 1 (diabetes complications + age) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.age_cat if age_eligible==0 & gender<3 & diabetes_new==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complication
putexcel B6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel B7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel B8 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel C6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel C7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel C8 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel D6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel D7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel D8 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel E6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel E7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel E8 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel B11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel C11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel D11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel E11 = matrix(myres[4,6]), nformat("#,##0.0000")

putexcel save



***Run GLM Model 2 (diabetes complications + age + other clinical morbidity) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.age_cat i.other_morb_diabcomp if age_eligible==0 & gender<3 & diabetes_new==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complications
putexcel F6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel F7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel F8 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel G6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel G7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel G8 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel H6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel H7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel H8 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel I6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel I7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel I8 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel F11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel G11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel H11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel I11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Other clinical morbidity
putexcel F14 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel G14 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel H14 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel I14 = matrix(myres[4,8]), nformat("#,##0.0000")


putexcel save


***Run GLM Model 3 (Diabetes complications + age + other clinical morbidity + sex + IMD + region) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.age_cat i.other_morb_diabcomp i.gender i.imd_5 i.region if age_eligible==0 & gender<3 & diabetes_new==1, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complications
putexcel J6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel J7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel J8 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel K6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel K7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel K8 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel L6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel L7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel L8 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel M6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel M7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel M8 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel J11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel K11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel L11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel M11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel J14 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel K14 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel L14 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel M14 = matrix(myres[4,8]), nformat("#,##0.0000")

*** Gender
putexcel J17 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel K17 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel L17 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel M17 = matrix(myres[4,10]), nformat("#,##0.0000")

*** IMD
putexcel J20 = matrix(myres[1,12]), nformat("#,##0.00")
putexcel J21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel J22 = matrix(myres[1,14]), nformat("#,##0.00") 
putexcel J23 = matrix(myres[1,15]), nformat("#,##0.00") 

putexcel K20 = matrix(myres[5,12]), nformat("#,##0.00")
putexcel K21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel K22 = matrix(myres[5,14]), nformat("#,##0.00") 
putexcel K23 = matrix(myres[5,15]), nformat("#,##0.00") 

putexcel L20 = matrix(myres[6,12]), nformat("#,##0.00")
putexcel L21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel L22 = matrix(myres[6,14]), nformat("#,##0.00") 
putexcel L23 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel M20 = matrix(myres[4,12]), nformat("#,##0.0000")
putexcel M21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel M22 = matrix(myres[4,14]), nformat("#,##0.0000") 
putexcel M23 = matrix(myres[4,15]), nformat("#,##0.0000") 

*** Region
putexcel J26 = matrix(myres[1,17]), nformat("#,##0.00")
putexcel J27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel J28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel J29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel J30 = matrix(myres[1,21]), nformat("#,##0.00")
putexcel J31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel J32 = matrix(myres[1,23]), nformat("#,##0.00") 
putexcel J33 = matrix(myres[1,24]), nformat("#,##0.00") 

putexcel K26 = matrix(myres[5,17]), nformat("#,##0.00")
putexcel K27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel K28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel K29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel K30 = matrix(myres[5,21]), nformat("#,##0.00")
putexcel K31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel K32 = matrix(myres[5,23]), nformat("#,##0.00") 
putexcel K33 = matrix(myres[5,24]), nformat("#,##0.00") 

putexcel L26 = matrix(myres[6,17]), nformat("#,##0.00")
putexcel L27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel L28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel L29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel L30 = matrix(myres[6,21]), nformat("#,##0.00")
putexcel L31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel L32 = matrix(myres[6,23]), nformat("#,##0.00") 
putexcel L33 = matrix(myres[6,24]), nformat("#,##0.00") 

putexcel M26 = matrix(myres[4,17]), nformat("#,##0.0000")
putexcel M27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel M28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel M29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel M30 = matrix(myres[4,21]), nformat("#,##0.0000")
putexcel M31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel M32 = matrix(myres[4,23]), nformat("#,##0.0000") 
putexcel M33 = matrix(myres[4,24]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 4 (Diabetes complications + age + other clinical morbidity + sex + IMD + region + ethnicity) for those who aren't age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.age_cat i.other_morb_diabcomp i.gender i.imd_5 i.region i.ethnicity_5 if age_eligible==0 & gender<3 & diabetes_new==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complications
putexcel N6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel N7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel N8 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel O6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel O7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel O8 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel P6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel P7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel P8 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel Q6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel Q7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel Q8 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel N11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel O11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel P11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel Q11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel N14 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel O14 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel P14 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel Q14 = matrix(myres[4,8]), nformat("#,##0.0000")

*** Gender
putexcel N17 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel O17 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel P17 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel Q17 = matrix(myres[4,10]), nformat("#,##0.0000")

*** IMD
putexcel N20 = matrix(myres[1,12]), nformat("#,##0.00")
putexcel N21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel N22 = matrix(myres[1,14]), nformat("#,##0.00") 
putexcel N23 = matrix(myres[1,15]), nformat("#,##0.00") 

putexcel O20 = matrix(myres[5,12]), nformat("#,##0.00")
putexcel O21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel O22 = matrix(myres[5,14]), nformat("#,##0.00") 
putexcel O23 = matrix(myres[5,15]), nformat("#,##0.00") 

putexcel P20 = matrix(myres[6,12]), nformat("#,##0.00")
putexcel P21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel P22 = matrix(myres[6,14]), nformat("#,##0.00") 
putexcel P23 = matrix(myres[6,15]), nformat("#,##0.00") 

putexcel Q20 = matrix(myres[4,12]), nformat("#,##0.0000")
putexcel Q21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel Q22 = matrix(myres[4,14]), nformat("#,##0.0000") 
putexcel Q23 = matrix(myres[4,15]), nformat("#,##0.0000") 

*** Region
putexcel N26 = matrix(myres[1,17]), nformat("#,##0.00")
putexcel N27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel N28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel N29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel N30 = matrix(myres[1,21]), nformat("#,##0.00")
putexcel N31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel N32 = matrix(myres[1,23]), nformat("#,##0.00") 
putexcel N33 = matrix(myres[1,24]), nformat("#,##0.00") 

putexcel O26 = matrix(myres[5,17]), nformat("#,##0.00")
putexcel O27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel O28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel O29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel O30 = matrix(myres[5,21]), nformat("#,##0.00")
putexcel O31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel O32 = matrix(myres[5,23]), nformat("#,##0.00") 
putexcel O33 = matrix(myres[5,24]), nformat("#,##0.00") 

putexcel P26 = matrix(myres[6,17]), nformat("#,##0.00")
putexcel P27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel P28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel P29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel P30 = matrix(myres[6,21]), nformat("#,##0.00")
putexcel P31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel P32 = matrix(myres[6,23]), nformat("#,##0.00") 
putexcel P33 = matrix(myres[6,24]), nformat("#,##0.00") 

putexcel Q26 = matrix(myres[4,17]), nformat("#,##0.0000")
putexcel Q27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel Q28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel Q29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel Q30 = matrix(myres[4,21]), nformat("#,##0.0000")
putexcel Q31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel Q32 = matrix(myres[4,23]), nformat("#,##0.0000") 
putexcel Q33 = matrix(myres[4,24]), nformat("#,##0.0000") 

*** Ethnicity
putexcel N36 = matrix(myres[1,26]), nformat("#,##0.00")
putexcel N37 = matrix(myres[1,27]), nformat("#,##0.00") 
putexcel N38 = matrix(myres[1,28]), nformat("#,##0.00") 
putexcel N39 = matrix(myres[1,29]), nformat("#,##0.00") 
putexcel N40 = matrix(myres[1,30]), nformat("#,##0.00")

putexcel O36 = matrix(myres[5,26]), nformat("#,##0.00")
putexcel O37 = matrix(myres[5,27]), nformat("#,##0.00") 
putexcel O38 = matrix(myres[5,28]), nformat("#,##0.00") 
putexcel O39 = matrix(myres[5,29]), nformat("#,##0.00") 
putexcel O40 = matrix(myres[5,30]), nformat("#,##0.00")

putexcel P36 = matrix(myres[6,26]), nformat("#,##0.00")
putexcel P37 = matrix(myres[6,27]), nformat("#,##0.00") 
putexcel P38 = matrix(myres[6,28]), nformat("#,##0.00") 
putexcel P39 = matrix(myres[6,29]), nformat("#,##0.00") 
putexcel P40 = matrix(myres[6,30]), nformat("#,##0.00")

putexcel Q36 = matrix(myres[4,26]), nformat("#,##0.0000")
putexcel Q37 = matrix(myres[4,27]), nformat("#,##0.0000") 
putexcel Q38 = matrix(myres[4,28]), nformat("#,##0.0000") 
putexcel Q39 = matrix(myres[4,29]), nformat("#,##0.0000") 
putexcel Q40 = matrix(myres[4,30]), nformat("#,##0.0000")

putexcel save


***Run GLM Model 5 (Diabetes complications + age + other clinical morbidity + sex + IMD + region) for those who aren't age eligible (only those with ethnicity recorded)

putexcel set "${myresults}Models_$my_year.xlsx", sheet(diabcomp_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.age_cat i.other_morb_diabcomp i.gender i.imd_5 i.region if age_eligible==0 & gender<3 & diabetes_new==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complications
putexcel R6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel R7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel R8 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel S6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel S7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel S8 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel T6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel T7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel T8 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel U6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel U7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel U8 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel R11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel S11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel T11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel U11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel R14 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel S14 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel T14 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel U14 = matrix(myres[4,8]), nformat("#,##0.0000")

*** Gender
putexcel R17 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel S17 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel T17 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel U17 = matrix(myres[4,10]), nformat("#,##0.0000")

*** IMD
putexcel R20 = matrix(myres[1,12]), nformat("#,##0.00")
putexcel R21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel R22 = matrix(myres[1,14]), nformat("#,##0.00") 
putexcel R23 = matrix(myres[1,15]), nformat("#,##0.00") 

putexcel S20 = matrix(myres[5,12]), nformat("#,##0.00")
putexcel S21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel S22 = matrix(myres[5,14]), nformat("#,##0.00") 
putexcel S23 = matrix(myres[5,15]), nformat("#,##0.00") 

putexcel T20 = matrix(myres[6,12]), nformat("#,##0.00")
putexcel T21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel T22 = matrix(myres[6,14]), nformat("#,##0.00") 
putexcel T23 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel U20 = matrix(myres[4,12]), nformat("#,##0.0000")
putexcel U21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel U22 = matrix(myres[4,14]), nformat("#,##0.0000") 
putexcel U23 = matrix(myres[4,15]), nformat("#,##0.0000") 

*** Region
putexcel R26 = matrix(myres[1,17]), nformat("#,##0.00")
putexcel R27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel R28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel R29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel R30 = matrix(myres[1,21]), nformat("#,##0.00")
putexcel R31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel R32 = matrix(myres[1,23]), nformat("#,##0.00") 
putexcel R33 = matrix(myres[1,24]), nformat("#,##0.00") 

putexcel S26 = matrix(myres[5,17]), nformat("#,##0.00")
putexcel S27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel S28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel S29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel S30 = matrix(myres[5,21]), nformat("#,##0.00")
putexcel S31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel S32 = matrix(myres[5,23]), nformat("#,##0.00") 
putexcel S33 = matrix(myres[5,24]), nformat("#,##0.00") 

putexcel T26 = matrix(myres[6,17]), nformat("#,##0.00")
putexcel T27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel T28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel T29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel T30 = matrix(myres[6,21]), nformat("#,##0.00")
putexcel T31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel T32 = matrix(myres[6,23]), nformat("#,##0.00") 
putexcel T33 = matrix(myres[6,24]), nformat("#,##0.00") 

putexcel U26 = matrix(myres[4,17]), nformat("#,##0.0000")
putexcel U27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel U28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel U29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel U30 = matrix(myres[4,21]), nformat("#,##0.0000")
putexcel U31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel U32 = matrix(myres[4,23]), nformat("#,##0.0000") 
putexcel U33 = matrix(myres[4,24]), nformat("#,##0.0000") 

putexcel save


