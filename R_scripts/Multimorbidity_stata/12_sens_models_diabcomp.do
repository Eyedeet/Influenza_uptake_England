****************************************************************************
* Name: 		12_sens_models_diabcomp
* Date created: 23/03/2026
*  
* Description:    
*
*  Fits  diabetes complications GLM model (final) for the 50-64 year-old age group accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master6_run_sens_models)
*
* Last updated: 23/03/2026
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

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabcomp_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Diabetes complications Model") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value")

putexcel A4 = ("Diabetes complications") 
putexcel A5 = ("None") 
putexcel A6 = ("1 complication") 
putexcel A7 = ("2 complications")
putexcel A8 = ("3 complications") 

putexcel A9 = ("Other clinical morbidity") 
putexcel A10 = ("No") 
putexcel A11 = ("Yes")

putexcel A12 = ("Gender") 
putexcel A13 = ("Male") 
putexcel A14 = ("Female")

putexcel A15 = ("IMD quintile") 
putexcel A16 = ("1 (Most deprived)") 
putexcel A17 = ("2") 
putexcel A18 = ("3")
putexcel A19 = ("4") 
putexcel A20 = ("5 (Least deprived)") 

putexcel A21 = ("Region") 
putexcel A22 = ("North East") 
putexcel A23 = ("North West") 
putexcel A24 = ("Yorkshire & Humber")
putexcel A25 = ("East Midlands") 
putexcel A26 = ("West Midlands") 
putexcel A27 = ("East of England")
putexcel A28 = ("London") 
putexcel A29 = ("South East") 
putexcel A30 = ("South West") 

putexcel A31 = ("Ethnicity")
putexcel A32 = ("White") 
putexcel A33 = ("Asian") 
putexcel A34 = ("Black")
putexcel A35 = ("Other") 
putexcel A36 = ("Mixed") 


putexcel B5 = ("Reference") 

putexcel B10 = ("Reference") 

putexcel B13 = ("Reference") 

putexcel B16 = ("Reference") 

putexcel B22 = ("Reference") 

putexcel B32 = ("Reference") 

putexcel save


***Run GLM Model 4 (Diabetes complications + other clinical morbidity + sex + IMD + region + ethnicity) for 50-64-year-olds

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabcomp_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_count i.other_morb_diabcomp i.gender i.imd_5 i.region i.ethnicity_5 if age_cat==2 & gender<3 & diabetes_new==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes complications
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

*** Other clinical morbidity 
putexcel B11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel C11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel D11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel E11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** Gender
putexcel B14 = matrix(myres[1,8]), nformat("#,##0.00")

putexcel C14 = matrix(myres[5,8]), nformat("#,##0.00")

putexcel D14 = matrix(myres[6,8]), nformat("#,##0.00")

putexcel E14 = matrix(myres[4,8]), nformat("#,##0.0000")

*** IMD
putexcel B17 = matrix(myres[1,10]), nformat("#,##0.00")
putexcel B18 = matrix(myres[1,11]), nformat("#,##0.00") 
putexcel B19 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel B20 = matrix(myres[1,13]), nformat("#,##0.00") 

putexcel C17 = matrix(myres[5,10]), nformat("#,##0.00")
putexcel C18 = matrix(myres[5,11]), nformat("#,##0.00") 
putexcel C19 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel C20 = matrix(myres[5,13]), nformat("#,##0.00") 

putexcel D17 = matrix(myres[6,10]), nformat("#,##0.00")
putexcel D18 = matrix(myres[6,11]), nformat("#,##0.00") 
putexcel D19 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel D20 = matrix(myres[6,13]), nformat("#,##0.00") 

putexcel E17 = matrix(myres[4,10]), nformat("#,##0.0000")
putexcel E18 = matrix(myres[4,11]), nformat("#,##0.0000") 
putexcel E19 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel E20 = matrix(myres[4,13]), nformat("#,##0.0000") 

*** Region
putexcel B23 = matrix(myres[1,15]), nformat("#,##0.00")
putexcel B24 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel B25 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel B26 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel B27 = matrix(myres[1,19]), nformat("#,##0.00")
putexcel B28 = matrix(myres[1,20]), nformat("#,##0.00") 
putexcel B29 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel B30 = matrix(myres[1,22]), nformat("#,##0.00") 

putexcel C23 = matrix(myres[5,15]), nformat("#,##0.00")
putexcel C24 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel C25 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel C26 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel C27 = matrix(myres[5,19]), nformat("#,##0.00")
putexcel C28 = matrix(myres[5,20]), nformat("#,##0.00") 
putexcel C29 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel C30 = matrix(myres[5,22]), nformat("#,##0.00") 

putexcel D23 = matrix(myres[6,15]), nformat("#,##0.00")
putexcel D24 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel D25 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel D26 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel D27 = matrix(myres[6,19]), nformat("#,##0.00")
putexcel D28 = matrix(myres[6,20]), nformat("#,##0.00") 
putexcel D29 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel D30 = matrix(myres[6,22]), nformat("#,##0.00") 

putexcel E23 = matrix(myres[4,15]), nformat("#,##0.0000")
putexcel E24 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel E25 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel E26 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel E27 = matrix(myres[4,19]), nformat("#,##0.0000")
putexcel E28 = matrix(myres[4,20]), nformat("#,##0.0000") 
putexcel E29 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel E30 = matrix(myres[4,22]), nformat("#,##0.0000") 


*** Ethnicity
putexcel B33 = matrix(myres[1,24]), nformat("#,##0.00")
putexcel B34 = matrix(myres[1,25]), nformat("#,##0.00") 
putexcel B35 = matrix(myres[1,26]), nformat("#,##0.00") 
putexcel B36 = matrix(myres[1,27]), nformat("#,##0.00") 

putexcel C33 = matrix(myres[5,24]), nformat("#,##0.00")
putexcel C34 = matrix(myres[5,25]), nformat("#,##0.00") 
putexcel C35 = matrix(myres[5,26]), nformat("#,##0.00") 
putexcel C36 = matrix(myres[5,27]), nformat("#,##0.00") 

putexcel D33 = matrix(myres[6,24]), nformat("#,##0.00")
putexcel D34 = matrix(myres[6,25]), nformat("#,##0.00") 
putexcel D35 = matrix(myres[6,26]), nformat("#,##0.00") 
putexcel D36 = matrix(myres[6,27]), nformat("#,##0.00") 

putexcel E33 = matrix(myres[4,24]), nformat("#,##0.0000")
putexcel E34 = matrix(myres[4,25]), nformat("#,##0.0000") 
putexcel E35 = matrix(myres[4,26]), nformat("#,##0.0000") 
putexcel E36 = matrix(myres[4,27]), nformat("#,##0.0000") 

putexcel save


