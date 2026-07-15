****************************************************************************
* Name: 		14_sens_models_diabins
* Date created: 23/03/2026
*  
* Description:    
*
*  Fits diabetes (insulin use) GLM model (final) for the 50-64 year-old age group accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master6_run_sens_models)
*
* Last updated: 23/03/2026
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

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabins_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Diabetes Insulin Model") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value")

putexcel A4 = ("Insulin use (Type II diabetes)") 
putexcel A5 = ("No") 
putexcel A6 = ("Yes") 

putexcel A7 = ("Other clinical morbidity") 
putexcel A8 = ("No") 
putexcel A9 = ("Yes")

putexcel A10 = ("Gender") 
putexcel A11 = ("Male") 
putexcel A12 = ("Female")

putexcel A13 = ("IMD quintile") 
putexcel A14 = ("1 (Most deprived)") 
putexcel A15 = ("2") 
putexcel A16 = ("3")
putexcel A17 = ("4") 
putexcel A18 = ("5 (Least deprived)") 

putexcel A19 = ("Region") 
putexcel A20 = ("North East") 
putexcel A21 = ("North West") 
putexcel A22 = ("Yorkshire & Humber")
putexcel A23 = ("East Midlands") 
putexcel A24 = ("West Midlands") 
putexcel A25 = ("East of England")
putexcel A26 = ("London") 
putexcel A27 = ("South East") 
putexcel A28 = ("South West") 

putexcel A29 = ("Ethnicity")
putexcel A30 = ("White") 
putexcel A31 = ("Asian") 
putexcel A32 = ("Black")
putexcel A33 = ("Other") 
putexcel A34 = ("Mixed") 


putexcel B5 = ("Reference") 

putexcel B8 = ("Reference") 

putexcel B11 = ("Reference") 

putexcel B14 = ("Reference") 

putexcel B20 = ("Reference") 

putexcel B30 = ("Reference") 

putexcel save


***Run GLM Model 4 (Diabetes insulin use + other clinical morbidity + sex + IMD + region + ethnicity) for 50-64-year-olds

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabins_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_ins i.other_morb_diabins i.gender i.imd_5 i.region i.ethnicity_5 if age_cat==2 & gender<3 & t2==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes (insulin use)
putexcel B6 = matrix(myres[1,2]), nformat("#,##0.00")

putexcel C6 = matrix(myres[5,2]), nformat("#,##0.00")

putexcel D6 = matrix(myres[6,2]), nformat("#,##0.00")

putexcel E6 = matrix(myres[4,2]), nformat("#,##0.0000")

*** Other clinical morbidity 
putexcel B9 = matrix(myres[1,4]), nformat("#,##0.00")

putexcel C9 = matrix(myres[5,4]), nformat("#,##0.00")

putexcel D9 = matrix(myres[6,4]), nformat("#,##0.00")

putexcel E9 = matrix(myres[4,4]), nformat("#,##0.0000")

*** Gender
putexcel B12 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel C12 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel D12 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel E12 = matrix(myres[4,6]), nformat("#,##0.0000")

*** IMD
putexcel B15 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel B16 = matrix(myres[1,9]), nformat("#,##0.00") 
putexcel B17 = matrix(myres[1,10]), nformat("#,##0.00") 
putexcel B18 = matrix(myres[1,11]), nformat("#,##0.00") 

putexcel C15 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel C16 = matrix(myres[5,9]), nformat("#,##0.00") 
putexcel C17 = matrix(myres[5,10]), nformat("#,##0.00") 
putexcel C18 = matrix(myres[5,11]), nformat("#,##0.00") 

putexcel D15 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel D16 = matrix(myres[6,9]), nformat("#,##0.00") 
putexcel D17 = matrix(myres[6,10]), nformat("#,##0.00") 
putexcel D18 = matrix(myres[6,11]), nformat("#,##0.00") 

putexcel E15 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel E16 = matrix(myres[4,9]), nformat("#,##0.0000") 
putexcel E17 = matrix(myres[4,10]), nformat("#,##0.0000") 
putexcel E18 = matrix(myres[4,11]), nformat("#,##0.0000") 

*** Region
putexcel B21 = matrix(myres[1,13]), nformat("#,##0.00")
putexcel B22 = matrix(myres[1,14]), nformat("#,##0.00") 
putexcel B23 = matrix(myres[1,15]), nformat("#,##0.00") 
putexcel B24 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel B25 = matrix(myres[1,17]), nformat("#,##0.00")
putexcel B26 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel B27 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel B28 = matrix(myres[1,20]), nformat("#,##0.00") 

putexcel C21 = matrix(myres[5,13]), nformat("#,##0.00")
putexcel C22 = matrix(myres[5,14]), nformat("#,##0.00") 
putexcel C23 = matrix(myres[5,15]), nformat("#,##0.00") 
putexcel C24 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel C25 = matrix(myres[5,17]), nformat("#,##0.00")
putexcel C26 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel C27 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel C28 = matrix(myres[5,20]), nformat("#,##0.00") 

putexcel D21 = matrix(myres[6,13]), nformat("#,##0.00")
putexcel D22 = matrix(myres[6,14]), nformat("#,##0.00") 
putexcel D23 = matrix(myres[6,15]), nformat("#,##0.00") 
putexcel D24 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel D25 = matrix(myres[6,17]), nformat("#,##0.00")
putexcel D26 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel D27 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel D28 = matrix(myres[6,20]), nformat("#,##0.00") 

putexcel E21 = matrix(myres[4,13]), nformat("#,##0.0000")
putexcel E22 = matrix(myres[4,14]), nformat("#,##0.0000") 
putexcel E23 = matrix(myres[4,15]), nformat("#,##0.0000") 
putexcel E24 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel E25 = matrix(myres[4,17]), nformat("#,##0.0000")
putexcel E26 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel E27 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel E28 = matrix(myres[4,20]), nformat("#,##0.0000") 


*** Ethnicity
putexcel B31 = matrix(myres[1,22]), nformat("#,##0.00")
putexcel B32 = matrix(myres[1,23]), nformat("#,##0.00") 
putexcel B33 = matrix(myres[1,24]), nformat("#,##0.00") 
putexcel B34 = matrix(myres[1,25]), nformat("#,##0.00") 

putexcel C31 = matrix(myres[5,22]), nformat("#,##0.00")
putexcel C32 = matrix(myres[5,23]), nformat("#,##0.00") 
putexcel C33 = matrix(myres[5,24]), nformat("#,##0.00") 
putexcel C34 = matrix(myres[5,25]), nformat("#,##0.00") 

putexcel D31 = matrix(myres[6,22]), nformat("#,##0.00")
putexcel D32 = matrix(myres[6,23]), nformat("#,##0.00") 
putexcel D33 = matrix(myres[6,24]), nformat("#,##0.00") 
putexcel D34 = matrix(myres[6,25]), nformat("#,##0.00") 

putexcel E31 = matrix(myres[4,22]), nformat("#,##0.0000")
putexcel E32 = matrix(myres[4,23]), nformat("#,##0.0000") 
putexcel E33 = matrix(myres[4,24]), nformat("#,##0.0000") 
putexcel E34 = matrix(myres[4,25]), nformat("#,##0.0000") 

putexcel save

