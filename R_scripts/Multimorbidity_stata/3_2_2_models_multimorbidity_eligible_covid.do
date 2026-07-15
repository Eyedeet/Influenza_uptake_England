****************************************************************************
* Name: 		3_2_2_models_multimorbidity_eligible_covid
* Date created: 16/10/2025
*  
* Description:    
*
*  Fits multi-morbidity GLM models for age eligible (during covid) accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master4_run models)
*
* Last updated: 20/10/2025
****************************************************************************

*****************************************************************************

*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Models_$my_year.xlsx", sheet(multi_age_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Model 1 (+ Age)") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value") 

putexcel F2 = ("Model 2 (+ Age, sex, IMD, region)") 
putexcel F3 = ("Coefficient") 
putexcel G3 = ("Lower CI") 
putexcel H3 = ("Upper CI")
putexcel I3 = ("P-value") 

putexcel J2 = ("Model 3 (+ Age, sex, IMD, region, ethnicity)") 
putexcel J3 = ("Coefficient") 
putexcel K3 = ("Lower CI") 
putexcel L3 = ("Upper CI")
putexcel M3 = ("P-value") 

putexcel N2 = ("Model 4 (Model 2 (ethnicity recorded only))") 
putexcel N3 = ("Coefficient") 
putexcel O3 = ("Lower CI") 
putexcel P3 = ("Upper CI")
putexcel Q3 = ("P-value") 

putexcel A4 = ("Multi-morbidity") 
putexcel A5 = ("0 condition") 
putexcel A6 = ("1 condition") 
putexcel A7 = ("2 conditions") 
putexcel A8 = ("3 conditions")
putexcel A9 = ("4+ conditions") 

putexcel A10 = ("Age") 
putexcel A11 = ("50-64") 
putexcel A12 = ("65-69") 
putexcel A13 = ("70+")

putexcel A14 = ("Gender") 
putexcel A15 = ("Male") 
putexcel A16 = ("Female")

putexcel A17 = ("IMD quintile") 
putexcel A18 = ("1 (Most deprived)") 
putexcel A19 = ("2") 
putexcel A20 = ("3")
putexcel A21 = ("4") 
putexcel A22 = ("5 (Least deprived)") 

putexcel A23 = ("Region") 
putexcel A24 = ("North East") 
putexcel A25 = ("North West") 
putexcel A26 = ("Yorkshire & Humber")
putexcel A27 = ("East Midlands") 
putexcel A28 = ("West Midlands") 
putexcel A29 = ("East of England")
putexcel A30 = ("London") 
putexcel A31 = ("South East") 
putexcel A32 = ("South West") 

putexcel A33 = ("Ethnicity")
putexcel A34 = ("White") 
putexcel A35 = ("Asian") 
putexcel A36 = ("Black")
putexcel A37 = ("Other") 
putexcel A38 = ("Mixed") 
*putexcel A39 = ("Unknown") 


putexcel B6 = ("Reference") 
putexcel F6 = ("Reference") 
putexcel J6 = ("Reference") 
putexcel N6 = ("Reference") 

putexcel B11 = ("Reference") 
putexcel F11 = ("Reference") 
putexcel J11 = ("Reference") 
putexcel N11 = ("Reference") 

putexcel F15 = ("Reference") 
putexcel J15 = ("Reference") 
putexcel N15 = ("Reference") 

putexcel F18 = ("Reference") 
putexcel J18 = ("Reference") 
putexcel N18 = ("Reference") 
 
putexcel F24 = ("Reference") 
putexcel J24 = ("Reference") 
putexcel N24 = ("Reference") 
 
putexcel J34 = ("Reference") 

putexcel save


***Run GLM Model 1 (multimorbidity + age) for those age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(multi_age_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.morb_grp i.age_cat if age_eligible==1 & gender<3 & morb_grp>0, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Multi-morbidity
putexcel B7 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel B8 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel B9 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel C7 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel C8 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel C9 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel D7 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel D8 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel D9 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel E7 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel E8 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel E9 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel B12 = matrix(myres[1,6]), nformat("#,##0.00")
putexcel B13 = matrix(myres[1,7]), nformat("#,##0.00") 

putexcel C12 = matrix(myres[5,6]), nformat("#,##0.00")
putexcel C13 = matrix(myres[5,7]), nformat("#,##0.00") 

putexcel D12 = matrix(myres[6,6]), nformat("#,##0.00")
putexcel D13 = matrix(myres[6,7]), nformat("#,##0.00") 

putexcel E12 = matrix(myres[4,6]), nformat("#,##0.0000")
putexcel E13 = matrix(myres[4,7]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 2 (multimorbidity + age + sex + IMD + region) for those age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(multi_age_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.morb_grp i.age_cat i.gender i.imd_5 i.region if age_eligible==1 & gender<3 & morb_grp>0, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Multi-morbidity
putexcel F7 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel F8 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel F9 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel G7 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel G8 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel G9 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel H7 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel H8 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel H9 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel I7 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel I8 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel I9 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel F12 = matrix(myres[1,6]), nformat("#,##0.00")
putexcel F13 = matrix(myres[1,7]), nformat("#,##0.00") 

putexcel G12 = matrix(myres[5,6]), nformat("#,##0.00")
putexcel G13 = matrix(myres[5,7]), nformat("#,##0.00") 

putexcel H12 = matrix(myres[6,6]), nformat("#,##0.00")
putexcel H13 = matrix(myres[6,7]), nformat("#,##0.00") 

putexcel I12 = matrix(myres[4,6]), nformat("#,##0.0000")
putexcel I13 = matrix(myres[4,7]), nformat("#,##0.0000") 

*** Gender
putexcel F16 = matrix(myres[1,9]), nformat("#,##0.00")

putexcel G16 = matrix(myres[5,9]), nformat("#,##0.00")

putexcel H16 = matrix(myres[6,9]), nformat("#,##0.00")

putexcel I16 = matrix(myres[4,9]), nformat("#,##0.0000")

*** IMD
putexcel F19 = matrix(myres[1,11]), nformat("#,##0.00")
putexcel F20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel F21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel F22 = matrix(myres[1,14]), nformat("#,##0.00") 

putexcel G19 = matrix(myres[5,11]), nformat("#,##0.00")
putexcel G20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel G21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel G22 = matrix(myres[5,14]), nformat("#,##0.00") 

putexcel H19 = matrix(myres[6,11]), nformat("#,##0.00")
putexcel H20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel H21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel H22 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel I19 = matrix(myres[4,11]), nformat("#,##0.0000")
putexcel I20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel I21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel I22 = matrix(myres[4,14]), nformat("#,##0.0000") 

*** Region
putexcel F25 = matrix(myres[1,16]), nformat("#,##0.00")
putexcel F26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel F27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel F28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel F29 = matrix(myres[1,20]), nformat("#,##0.00")
putexcel F30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel F31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel F32 = matrix(myres[1,23]), nformat("#,##0.00") 

putexcel G25 = matrix(myres[5,16]), nformat("#,##0.00")
putexcel G26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel G27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel G28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel G29 = matrix(myres[5,20]), nformat("#,##0.00")
putexcel G30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel G31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel G32 = matrix(myres[5,23]), nformat("#,##0.00") 

putexcel H25 = matrix(myres[6,16]), nformat("#,##0.00")
putexcel H26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel H27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel H28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel H29 = matrix(myres[6,20]), nformat("#,##0.00")
putexcel H30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel H31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel H32 = matrix(myres[6,23]), nformat("#,##0.00") 

putexcel I25 = matrix(myres[4,16]), nformat("#,##0.0000")
putexcel I26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel I27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel I28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel I29 = matrix(myres[4,20]), nformat("#,##0.0000")
putexcel I30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel I31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel I32 = matrix(myres[4,23]), nformat("#,##0.0000") 

putexcel save



***Run GLM Model 3 (multimorbidity + age + sex + IMD + region + ethnicity) for those age eligible

putexcel set "${myresults}Models_$my_year.xlsx", sheet(multi_age_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.morb_grp i.age_cat i.gender i.imd_5 i.region i.ethnicity_5 if age_eligible==1 & gender<3 & ethnicity_5<6 & morb_grp>0, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Multi-morbidity
putexcel J7 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel J8 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel J9 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel K7 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel K8 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel K9 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel L7 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel L8 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel L9 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel M7 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel M8 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel M9 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel J12 = matrix(myres[1,6]), nformat("#,##0.00")
putexcel J13 = matrix(myres[1,7]), nformat("#,##0.00") 

putexcel K12 = matrix(myres[5,6]), nformat("#,##0.00")
putexcel K13 = matrix(myres[5,7]), nformat("#,##0.00") 

putexcel L12 = matrix(myres[6,6]), nformat("#,##0.00")
putexcel L13 = matrix(myres[6,7]), nformat("#,##0.00") 

putexcel M12 = matrix(myres[4,6]), nformat("#,##0.0000")
putexcel M13 = matrix(myres[4,7]), nformat("#,##0.0000") 

*** Gender
putexcel J16 = matrix(myres[1,9]), nformat("#,##0.00")

putexcel K16 = matrix(myres[5,9]), nformat("#,##0.00")

putexcel L16 = matrix(myres[6,9]), nformat("#,##0.00")

putexcel M16 = matrix(myres[4,9]), nformat("#,##0.0000")

*** IMD
putexcel J19 = matrix(myres[1,11]), nformat("#,##0.00")
putexcel J20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel J21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel J22 = matrix(myres[1,14]), nformat("#,##0.00") 

putexcel K19 = matrix(myres[5,11]), nformat("#,##0.00")
putexcel K20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel K21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel K22 = matrix(myres[5,14]), nformat("#,##0.00") 

putexcel L19 = matrix(myres[6,11]), nformat("#,##0.00")
putexcel L20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel L21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel L22 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel M19 = matrix(myres[4,11]), nformat("#,##0.0000")
putexcel M20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel M21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel M22 = matrix(myres[4,14]), nformat("#,##0.0000") 

*** Region
putexcel J25 = matrix(myres[1,16]), nformat("#,##0.00")
putexcel J26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel J27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel J28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel J29 = matrix(myres[1,20]), nformat("#,##0.00")
putexcel J30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel J31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel J32 = matrix(myres[1,23]), nformat("#,##0.00") 

putexcel K25 = matrix(myres[5,16]), nformat("#,##0.00")
putexcel K26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel K27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel K28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel K29 = matrix(myres[5,20]), nformat("#,##0.00")
putexcel K30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel K31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel K32 = matrix(myres[5,23]), nformat("#,##0.00") 

putexcel L25 = matrix(myres[6,16]), nformat("#,##0.00")
putexcel L26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel L27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel L28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel L29 = matrix(myres[6,20]), nformat("#,##0.00")
putexcel L30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel L31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel L32 = matrix(myres[6,23]), nformat("#,##0.00") 

putexcel M25 = matrix(myres[4,16]), nformat("#,##0.0000")
putexcel M26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel M27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel M28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel M29 = matrix(myres[4,20]), nformat("#,##0.0000")
putexcel M30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel M31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel M32 = matrix(myres[4,23]), nformat("#,##0.0000") 

*** Ethnicity
putexcel J35 = matrix(myres[1,25]), nformat("#,##0.00")
putexcel J36 = matrix(myres[1,26]), nformat("#,##0.00") 
putexcel J37 = matrix(myres[1,27]), nformat("#,##0.00") 
putexcel J38 = matrix(myres[1,28]), nformat("#,##0.00") 
putexcel J39 = matrix(myres[1,29]), nformat("#,##0.00")

putexcel K35 = matrix(myres[5,25]), nformat("#,##0.00")
putexcel K36 = matrix(myres[5,26]), nformat("#,##0.00") 
putexcel K37 = matrix(myres[5,27]), nformat("#,##0.00") 
putexcel K38 = matrix(myres[5,28]), nformat("#,##0.00") 
putexcel K39 = matrix(myres[5,29]), nformat("#,##0.00")

putexcel L35 = matrix(myres[6,25]), nformat("#,##0.00")
putexcel L36 = matrix(myres[6,26]), nformat("#,##0.00") 
putexcel L37 = matrix(myres[6,27]), nformat("#,##0.00") 
putexcel L38 = matrix(myres[6,28]), nformat("#,##0.00") 
putexcel L39 = matrix(myres[6,29]), nformat("#,##0.00")

putexcel M35 = matrix(myres[4,25]), nformat("#,##0.0000")
putexcel M36 = matrix(myres[4,26]), nformat("#,##0.0000") 
putexcel M37 = matrix(myres[4,27]), nformat("#,##0.0000") 
putexcel M38 = matrix(myres[4,28]), nformat("#,##0.0000") 
putexcel M39 = matrix(myres[4,29]), nformat("#,##0.0000")

putexcel save


***Run GLM Model 4 (multimorbidity + age + sex + IMD + region) for those age eligible (only those with ethnicity recorded)

putexcel set "${myresults}Models_$my_year.xlsx", sheet(multi_age_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.morb_grp i.age_cat i.gender i.imd_5 i.region if age_eligible==1 & gender<3 & ethnicity_5<6 & morb_grp>0, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Multi-morbidity
putexcel N7 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel N8 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel N9 = matrix(myres[1,4]), nformat("#,##0.00") 

putexcel O7 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel O8 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel O9 = matrix(myres[5,4]), nformat("#,##0.00") 

putexcel P7 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel P8 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel P9 = matrix(myres[6,4]), nformat("#,##0.00") 

putexcel Q7 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel Q8 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel Q9 = matrix(myres[4,4]), nformat("#,##0.0000") 

*** Age
putexcel N12 = matrix(myres[1,6]), nformat("#,##0.00")
putexcel N13 = matrix(myres[1,7]), nformat("#,##0.00") 

putexcel O12 = matrix(myres[5,6]), nformat("#,##0.00")
putexcel O13 = matrix(myres[5,7]), nformat("#,##0.00") 

putexcel P12 = matrix(myres[6,6]), nformat("#,##0.00")
putexcel P13 = matrix(myres[6,7]), nformat("#,##0.00") 

putexcel Q12 = matrix(myres[4,6]), nformat("#,##0.0000")
putexcel Q13 = matrix(myres[4,7]), nformat("#,##0.0000") 

*** Gender
putexcel N16 = matrix(myres[1,9]), nformat("#,##0.00")

putexcel O16 = matrix(myres[5,9]), nformat("#,##0.00")

putexcel P16 = matrix(myres[6,9]), nformat("#,##0.00")

putexcel Q16 = matrix(myres[4,9]), nformat("#,##0.0000")

*** IMD
putexcel N19 = matrix(myres[1,11]), nformat("#,##0.00")
putexcel N20 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel N21 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel N22 = matrix(myres[1,14]), nformat("#,##0.00") 

putexcel O19 = matrix(myres[5,11]), nformat("#,##0.00")
putexcel O20 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel O21 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel O22 = matrix(myres[5,14]), nformat("#,##0.00") 

putexcel P19 = matrix(myres[6,11]), nformat("#,##0.00")
putexcel P20 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel P21 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel P22 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel Q19 = matrix(myres[4,11]), nformat("#,##0.0000")
putexcel Q20 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel Q21 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel Q22 = matrix(myres[4,14]), nformat("#,##0.0000") 

*** Region
putexcel N25 = matrix(myres[1,16]), nformat("#,##0.00")
putexcel N26 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel N27 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel N28 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel N29 = matrix(myres[1,20]), nformat("#,##0.00")
putexcel N30 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel N31 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel N32 = matrix(myres[1,23]), nformat("#,##0.00") 

putexcel O25 = matrix(myres[5,16]), nformat("#,##0.00")
putexcel O26 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel O27 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel O28 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel O29 = matrix(myres[5,20]), nformat("#,##0.00")
putexcel O30 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel O31 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel O32 = matrix(myres[5,23]), nformat("#,##0.00") 

putexcel P25 = matrix(myres[6,16]), nformat("#,##0.00")
putexcel P26 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel P27 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel P28 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel P29 = matrix(myres[6,20]), nformat("#,##0.00")
putexcel P30 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel P31 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel P32 = matrix(myres[6,23]), nformat("#,##0.00") 

putexcel Q25 = matrix(myres[4,16]), nformat("#,##0.0000")
putexcel Q26 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel Q27 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel Q28 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel Q29 = matrix(myres[4,20]), nformat("#,##0.0000")
putexcel Q30 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel Q31 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel Q32 = matrix(myres[4,23]), nformat("#,##0.0000") 

putexcel save

