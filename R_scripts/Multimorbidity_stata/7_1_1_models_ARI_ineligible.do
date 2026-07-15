****************************************************************************
* Name: 		7_1_models_ARI_ineligible
* Date created: 08/10/2025
*  
* Description:    
*
*  Fits ARI hospitalisation in the past 10 years measures GLM models for age ineligible accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master4_run models)
*
* Last updated: 20/10/2025
****************************************************************************

*****************************************************************************

*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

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

putexcel A4 = ("ARI hospitalisation in last 10 years") 
putexcel A5 = ("No") 
putexcel A6 = ("Yes") 

putexcel A7 = ("Age") 
putexcel A8 = ("<40") 
putexcel A9 = ("40-49") 
putexcel A10 = ("50-64")

putexcel A11 = ("Multi-morbidity count") 
putexcel A12 = ("None") 
putexcel A13 = ("1 condition")
putexcel A14 = ("2 conditions")
putexcel A15 = ("3 conditions")
putexcel A16 = ("4+ conditions")

putexcel A17 = ("Gender") 
putexcel A18 = ("Male") 
putexcel A19 = ("Female")

putexcel A20 = ("IMD quintile") 
putexcel A21 = ("1 (Most deprived)") 
putexcel A22 = ("2") 
putexcel A23 = ("3")
putexcel A24 = ("4") 
putexcel A25 = ("5 (Least deprived)") 

putexcel A26 = ("Region") 
putexcel A27 = ("North East") 
putexcel A28 = ("North West") 
putexcel A29 = ("Yorkshire & Humber")
putexcel A30 = ("East Midlands") 
putexcel A31 = ("West Midlands") 
putexcel A32 = ("East of England")
putexcel A33 = ("London") 
putexcel A34 = ("South East") 
putexcel A35 = ("South West") 

putexcel A36 = ("Ethnicity")
putexcel A37 = ("White") 
putexcel A38 = ("Asian") 
putexcel A39 = ("Black")
putexcel A40 = ("Other") 
putexcel A41 = ("Mixed") 
*putexcel A42 = ("Unknown") 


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
 
putexcel F12 = ("Reference") 
putexcel J12 = ("Reference") 
putexcel N12 = ("Reference") 
putexcel R12 = ("Reference") 

putexcel J18 = ("Reference") 
putexcel N18 = ("Reference") 
putexcel R18 = ("Reference") 
 
putexcel J21 = ("Reference") 
putexcel N21 = ("Reference") 
putexcel R21 = ("Reference") 

putexcel J27 = ("Reference") 
putexcel N27 = ("Reference") 
putexcel R27 = ("Reference") 
 
putexcel N37 = ("Reference") 

putexcel save


***Run GLM Model 1 (ARI hospitalisation + age) for those not age eligible

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.ARI_bin i.age_cat if age_eligible==0 & gender<3, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** ARI hospitalisation
putexcel B6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel C6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel D6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel E6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel B9 = matrix(myres[1,4]), nformat("#,##0.00")
putexcel B10 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel C9 = matrix(myres[5,4]), nformat("#,##0.00")
putexcel C10 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel D9 = matrix(myres[6,4]), nformat("#,##0.00")
putexcel D10 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel E9 = matrix(myres[4,4]), nformat("#,##0.0000")
putexcel E10 = matrix(myres[4,5]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 2 (ARI hospitalisation + age + multi-morbidity) for those not age eligible

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.ARI_bin i.age_cat i.morb_grp if age_eligible==0 & gender<3, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** ARI hospitalisation
putexcel F6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel G6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel H6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel I6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel F9 = matrix(myres[1,4]), nformat("#,##0.00")
putexcel F10 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel G9 = matrix(myres[5,4]), nformat("#,##0.00")
putexcel G10 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel H9 = matrix(myres[6,4]), nformat("#,##0.00")
putexcel H10 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel I9 = matrix(myres[4,4]), nformat("#,##0.0000")
putexcel I10 = matrix(myres[4,5]), nformat("#,##0.0000") 

*** Multi-morbidity
putexcel F13 = matrix(myres[1,7]), nformat("#,##0.00")
putexcel F14 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel F15 = matrix(myres[1,9]), nformat("#,##0.00")
putexcel F16 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel G13 = matrix(myres[5,7]), nformat("#,##0.00")
putexcel G14 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel G15 = matrix(myres[5,9]), nformat("#,##0.00")
putexcel G16 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel H13 = matrix(myres[6,7]), nformat("#,##0.00")
putexcel H14 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel H15 = matrix(myres[6,9]), nformat("#,##0.00")
putexcel H16 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel I13 = matrix(myres[4,7]), nformat("#,##0.0000")
putexcel I14 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel I15 = matrix(myres[4,9]), nformat("#,##0.0000")
putexcel I16 = matrix(myres[4,10]), nformat("#,##0.0000")


putexcel save


***Run GLM Model 3 (ARI hospitalisation + age + multi-morbidity + sex + IMD + region) for those not age eligible

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.ARI_bin i.age_cat i.morb_grp i.gender i.imd_5 i.region if age_eligible==0 & gender<3, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** ARI hospitalisation
putexcel J6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel K6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel L6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel M6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel J9 = matrix(myres[1,4]), nformat("#,##0.00")
putexcel J10 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel K9 = matrix(myres[5,4]), nformat("#,##0.00")
putexcel K10 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel L9 = matrix(myres[6,4]), nformat("#,##0.00")
putexcel L10 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel M9 = matrix(myres[4,4]), nformat("#,##0.0000")
putexcel M10 = matrix(myres[4,5]), nformat("#,##0.0000") 

*** Multi-morbidity 
putexcel J13 = matrix(myres[1,7]), nformat("#,##0.00")
putexcel J14 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel J15 = matrix(myres[1,9]), nformat("#,##0.00")
putexcel J16 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel K13 = matrix(myres[5,7]), nformat("#,##0.00")
putexcel K14 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel K15 = matrix(myres[5,9]), nformat("#,##0.00")
putexcel K16 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel L13 = matrix(myres[6,7]), nformat("#,##0.00")
putexcel L14 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel L15 = matrix(myres[6,9]), nformat("#,##0.00")
putexcel L16 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel M13 = matrix(myres[4,7]), nformat("#,##0.0000")
putexcel M14 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel M15 = matrix(myres[4,9]), nformat("#,##0.0000")
putexcel M16 = matrix(myres[4,10]), nformat("#,##0.0000")

*** Gender
putexcel J19 = matrix(myres[1,12]), nformat("#,##0.00")

putexcel K19 = matrix(myres[5,12]), nformat("#,##0.00")

putexcel L19 = matrix(myres[6,12]), nformat("#,##0.00")

putexcel M19 = matrix(myres[4,12]), nformat("#,##0.0000")

*** IMD
putexcel J22 = matrix(myres[1,14]), nformat("#,##0.00")
putexcel J23 = matrix(myres[1,15]), nformat("#,##0.00") 
putexcel J24 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel J25 = matrix(myres[1,17]), nformat("#,##0.00") 

putexcel K22 = matrix(myres[5,14]), nformat("#,##0.00")
putexcel K23 = matrix(myres[5,15]), nformat("#,##0.00") 
putexcel K24 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel K25 = matrix(myres[5,17]), nformat("#,##0.00") 

putexcel L22 = matrix(myres[6,14]), nformat("#,##0.00")
putexcel L23 = matrix(myres[6,15]), nformat("#,##0.00") 
putexcel L24 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel L25 = matrix(myres[6,17]), nformat("#,##0.00") 

putexcel M22 = matrix(myres[4,14]), nformat("#,##0.0000")
putexcel M23 = matrix(myres[4,15]), nformat("#,##0.0000") 
putexcel M24 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel M25 = matrix(myres[4,17]), nformat("#,##0.0000") 

*** Region
putexcel J28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel J29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel J30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel J31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel J32 = matrix(myres[1,23]), nformat("#,##0.00")
putexcel J33 = matrix(myres[1,24]), nformat("#,##0.00") 
putexcel J34 = matrix(myres[1,25]), nformat("#,##0.00") 
putexcel J35 = matrix(myres[1,26]), nformat("#,##0.00") 

putexcel K28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel K29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel K30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel K31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel K32 = matrix(myres[5,23]), nformat("#,##0.00")
putexcel K33 = matrix(myres[5,24]), nformat("#,##0.00") 
putexcel K34 = matrix(myres[5,25]), nformat("#,##0.00") 
putexcel K35 = matrix(myres[5,26]), nformat("#,##0.00") 

putexcel L28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel L29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel L30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel L31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel L32 = matrix(myres[6,23]), nformat("#,##0.00")
putexcel L33 = matrix(myres[6,24]), nformat("#,##0.00") 
putexcel L34 = matrix(myres[6,25]), nformat("#,##0.00") 
putexcel L35 = matrix(myres[6,26]), nformat("#,##0.00") 

putexcel M28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel M29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel M30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel M31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel M32 = matrix(myres[4,23]), nformat("#,##0.0000")
putexcel M33 = matrix(myres[4,24]), nformat("#,##0.0000") 
putexcel M34 = matrix(myres[4,25]), nformat("#,##0.0000") 
putexcel M35 = matrix(myres[4,26]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 4 (ARI hospitalisation + age + multi-morbidity + sex + IMD + region + ethnicity) for those not age eligible

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.ARI_bin i.age_cat i.morb_grp i.gender i.imd_5 i.region i.ethnicity_5 if age_eligible==0 & gender<3 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** ARI hospitalisation
putexcel N6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel O6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel P6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel Q6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel N9 = matrix(myres[1,4]), nformat("#,##0.00")
putexcel N10 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel O9 = matrix(myres[5,4]), nformat("#,##0.00")
putexcel O10 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel P9 = matrix(myres[6,4]), nformat("#,##0.00")
putexcel P10 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel Q9 = matrix(myres[4,4]), nformat("#,##0.0000")
putexcel Q10 = matrix(myres[4,5]), nformat("#,##0.0000") 

*** Multi-morbidity 
putexcel N13 = matrix(myres[1,7]), nformat("#,##0.00")
putexcel N14 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel N15 = matrix(myres[1,9]), nformat("#,##0.00")
putexcel N16 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel O13 = matrix(myres[5,7]), nformat("#,##0.00")
putexcel O14 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel O15 = matrix(myres[5,9]), nformat("#,##0.00")
putexcel O16 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel P13 = matrix(myres[6,7]), nformat("#,##0.00")
putexcel P14 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel P15 = matrix(myres[6,9]), nformat("#,##0.00")
putexcel P16 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel Q13 = matrix(myres[4,7]), nformat("#,##0.0000")
putexcel Q14 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel Q15 = matrix(myres[4,9]), nformat("#,##0.0000")
putexcel Q16 = matrix(myres[4,10]), nformat("#,##0.0000")

*** Gender
putexcel N19 = matrix(myres[1,12]), nformat("#,##0.00")

putexcel O19 = matrix(myres[5,12]), nformat("#,##0.00")

putexcel P19 = matrix(myres[6,12]), nformat("#,##0.00")

putexcel Q19 = matrix(myres[4,12]), nformat("#,##0.0000")

*** IMD
putexcel N22 = matrix(myres[1,14]), nformat("#,##0.00")
putexcel N23 = matrix(myres[1,15]), nformat("#,##0.00") 
putexcel N24 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel N25 = matrix(myres[1,17]), nformat("#,##0.00") 

putexcel O22 = matrix(myres[5,14]), nformat("#,##0.00")
putexcel O23 = matrix(myres[5,15]), nformat("#,##0.00") 
putexcel O24 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel O25 = matrix(myres[5,17]), nformat("#,##0.00") 

putexcel P22 = matrix(myres[6,14]), nformat("#,##0.00")
putexcel P23 = matrix(myres[6,15]), nformat("#,##0.00") 
putexcel P24 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel P25 = matrix(myres[6,17]), nformat("#,##0.00") 

putexcel Q22 = matrix(myres[4,14]), nformat("#,##0.0000")
putexcel Q23 = matrix(myres[4,15]), nformat("#,##0.0000") 
putexcel Q24 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel Q25 = matrix(myres[4,17]), nformat("#,##0.0000") 

*** Region
putexcel N28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel N29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel N30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel N31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel N32 = matrix(myres[1,23]), nformat("#,##0.00")
putexcel N33 = matrix(myres[1,24]), nformat("#,##0.00") 
putexcel N34 = matrix(myres[1,25]), nformat("#,##0.00") 
putexcel N35 = matrix(myres[1,26]), nformat("#,##0.00") 

putexcel O28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel O29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel O30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel O31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel O32 = matrix(myres[5,23]), nformat("#,##0.00")
putexcel O33 = matrix(myres[5,24]), nformat("#,##0.00") 
putexcel O34 = matrix(myres[5,25]), nformat("#,##0.00") 
putexcel O35 = matrix(myres[5,26]), nformat("#,##0.00") 

putexcel P28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel P29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel P30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel P31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel P32 = matrix(myres[6,23]), nformat("#,##0.00")
putexcel P33 = matrix(myres[6,24]), nformat("#,##0.00") 
putexcel P34 = matrix(myres[6,25]), nformat("#,##0.00") 
putexcel P35 = matrix(myres[6,26]), nformat("#,##0.00") 

putexcel Q28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel Q29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel Q30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel Q31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel Q32 = matrix(myres[4,23]), nformat("#,##0.0000")
putexcel Q33 = matrix(myres[4,24]), nformat("#,##0.0000") 
putexcel Q34 = matrix(myres[4,25]), nformat("#,##0.0000") 
putexcel Q35 = matrix(myres[4,26]), nformat("#,##0.0000") 

*** Ethnicity
putexcel N38 = matrix(myres[1,28]), nformat("#,##0.00")
putexcel N39 = matrix(myres[1,29]), nformat("#,##0.00") 
putexcel N40 = matrix(myres[1,30]), nformat("#,##0.00") 
putexcel N41 = matrix(myres[1,31]), nformat("#,##0.00") 
putexcel N42 = matrix(myres[1,32]), nformat("#,##0.00")

putexcel O38 = matrix(myres[5,28]), nformat("#,##0.00")
putexcel O39 = matrix(myres[5,29]), nformat("#,##0.00") 
putexcel O40 = matrix(myres[5,30]), nformat("#,##0.00") 
putexcel O41 = matrix(myres[5,31]), nformat("#,##0.00") 
putexcel O42 = matrix(myres[5,32]), nformat("#,##0.00")

putexcel P38 = matrix(myres[6,28]), nformat("#,##0.00")
putexcel P39 = matrix(myres[6,29]), nformat("#,##0.00") 
putexcel P40 = matrix(myres[6,30]), nformat("#,##0.00") 
putexcel P41 = matrix(myres[6,31]), nformat("#,##0.00") 
putexcel P42 = matrix(myres[6,32]), nformat("#,##0.00")

putexcel Q38 = matrix(myres[4,28]), nformat("#,##0.0000")
putexcel Q39 = matrix(myres[4,29]), nformat("#,##0.0000") 
putexcel Q40 = matrix(myres[4,30]), nformat("#,##0.0000") 
putexcel Q41 = matrix(myres[4,31]), nformat("#,##0.0000") 
putexcel Q42 = matrix(myres[4,32]), nformat("#,##0.0000")

putexcel save


***Run GLM Model 5 (ARI hospitalisation + age + multi-morbidity + sex + IMD + region) for those not age eligible (only those with ethnicity recorded)

putexcel set "${myresults}Secondary Models_$my_year.xlsx", sheet(ari_noage_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.ARI_bin i.age_cat i.morb_grp i.gender i.imd_5 i.region if age_eligible==0 & gender<3 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** ARI hospitalisation
putexcel R6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel S6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel T6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel U6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Age
putexcel R9 = matrix(myres[1,4]), nformat("#,##0.00")
putexcel R10 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel S9 = matrix(myres[5,4]), nformat("#,##0.00")
putexcel S10 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel T9 = matrix(myres[6,4]), nformat("#,##0.00")
putexcel T10 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel U9 = matrix(myres[4,4]), nformat("#,##0.0000")
putexcel U10 = matrix(myres[4,5]), nformat("#,##0.0000") 

*** Multi-morbidity 
putexcel R13 = matrix(myres[1,7]), nformat("#,##0.00")
putexcel R14 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel R15 = matrix(myres[1,9]), nformat("#,##0.00")
putexcel R16 = matrix(myres[1,10]), nformat("#,##0.00")

putexcel S13 = matrix(myres[5,7]), nformat("#,##0.00")
putexcel S14 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel S15 = matrix(myres[5,9]), nformat("#,##0.00")
putexcel S16 = matrix(myres[5,10]), nformat("#,##0.00")

putexcel T13 = matrix(myres[6,7]), nformat("#,##0.00")
putexcel T14 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel T15 = matrix(myres[6,9]), nformat("#,##0.00")
putexcel T16 = matrix(myres[6,10]), nformat("#,##0.00")

putexcel U13 = matrix(myres[4,7]), nformat("#,##0.0000")
putexcel U14 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel U15 = matrix(myres[4,9]), nformat("#,##0.0000")
putexcel U16 = matrix(myres[4,10]), nformat("#,##0.0000")

*** Gender
putexcel R19 = matrix(myres[1,12]), nformat("#,##0.00")

putexcel S19 = matrix(myres[5,12]), nformat("#,##0.00")

putexcel T19 = matrix(myres[6,12]), nformat("#,##0.00")

putexcel U19 = matrix(myres[4,12]), nformat("#,##0.0000")

*** IMD
putexcel R22 = matrix(myres[1,14]), nformat("#,##0.00")
putexcel R23 = matrix(myres[1,15]), nformat("#,##0.00") 
putexcel R24 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel R25 = matrix(myres[1,17]), nformat("#,##0.00") 

putexcel S22 = matrix(myres[5,14]), nformat("#,##0.00")
putexcel S23 = matrix(myres[5,15]), nformat("#,##0.00") 
putexcel S24 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel S25 = matrix(myres[5,17]), nformat("#,##0.00") 

putexcel T22 = matrix(myres[6,14]), nformat("#,##0.00")
putexcel T23 = matrix(myres[6,15]), nformat("#,##0.00") 
putexcel T24 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel T25 = matrix(myres[6,17]), nformat("#,##0.00") 

putexcel U22 = matrix(myres[4,14]), nformat("#,##0.0000")
putexcel U23 = matrix(myres[4,15]), nformat("#,##0.0000") 
putexcel U24 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel U25 = matrix(myres[4,17]), nformat("#,##0.0000") 

*** Region
putexcel R28 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel R29 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel R30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel R31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel R32 = matrix(myres[1,23]), nformat("#,##0.00")
putexcel R33 = matrix(myres[1,24]), nformat("#,##0.00") 
putexcel R34 = matrix(myres[1,25]), nformat("#,##0.00") 
putexcel R35 = matrix(myres[1,26]), nformat("#,##0.00") 

putexcel S28 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel S29 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel S30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel S31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel S32 = matrix(myres[5,23]), nformat("#,##0.00")
putexcel S33 = matrix(myres[5,24]), nformat("#,##0.00") 
putexcel S34 = matrix(myres[5,25]), nformat("#,##0.00") 
putexcel S35 = matrix(myres[5,26]), nformat("#,##0.00") 

putexcel T28 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel T29 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel T30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel T31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel T32 = matrix(myres[6,23]), nformat("#,##0.00")
putexcel T33 = matrix(myres[6,24]), nformat("#,##0.00") 
putexcel T34 = matrix(myres[6,25]), nformat("#,##0.00") 
putexcel T35 = matrix(myres[6,26]), nformat("#,##0.00") 

putexcel U28 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel U29 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel U30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel U31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel U32 = matrix(myres[4,23]), nformat("#,##0.0000")
putexcel U33 = matrix(myres[4,24]), nformat("#,##0.0000") 
putexcel U34 = matrix(myres[4,25]), nformat("#,##0.0000") 
putexcel U35 = matrix(myres[4,26]), nformat("#,##0.0000") 

putexcel save


