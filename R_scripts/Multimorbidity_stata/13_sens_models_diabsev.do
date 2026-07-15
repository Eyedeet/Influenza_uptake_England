****************************************************************************
* Name: 		13_sens_models_diabsev
* Date created: 23/03/2026
*  
* Description:    
*
*  Fits diabetes severity GLM model (final) for the 50-64 year-old age group accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master6_run_sens_models)
*
* Last updated: 23/03/2026
****************************************************************************

*****************************************************************************

/***** Generate binary variable for other clinical morbidity i.e. has at least one of heart, liver, lung, kidney 
asplenia, cns, asthma, or immuno-suppression */

gen other_morb_diabhba1c = 0 if diabetes_new==1

replace other_morb_diabhba1c = 1 if (heart_new + liver_new + lung_new + kidney_new + asplenia_new + cns_new + asthma_new + immuno_sup_new)>0 & diabetes_new==1

label values other_morb_diabhba1c clbl

tab other_morb_diabhba1c


*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabsev_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Diabetes severity Model") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value")

putexcel A4 = ("Diabetes severity (HbA1c)") 
putexcel A5 = ("Good (<7)") 
putexcel A6 = ("Moderate (7-10)") 
putexcel A7 = ("Bad (>10)")
putexcel A8 = ("Ambiguous") 
putexcel A9 = ("Unknown") 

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


putexcel B5 = ("Reference") 

putexcel B11 = ("Reference") 

putexcel B14 = ("Reference") 

putexcel B17 = ("Reference") 

putexcel B23 = ("Reference") 

putexcel B33 = ("Reference") 

putexcel save



***Run GLM Model 4 (Diabetes severity (HbA1c) + other clinical morbidity + sex + IMD + region + ethnicity) for 50-64-year-olds

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(diabsev_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.diabetes_hba1c i.other_morb_diabhba1c i.gender i.imd_5 i.region i.ethnicity_5 if age_cat==2 & gender<3 & diabetes_new==1 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Diabetes severity (HbA1c)
putexcel B6 = matrix(myres[1,2]), nformat("#,##0.00")
putexcel B7 = matrix(myres[1,3]), nformat("#,##0.00") 
putexcel B8 = matrix(myres[1,4]), nformat("#,##0.00") 
putexcel B9 = matrix(myres[1,5]), nformat("#,##0.00") 

putexcel C6 = matrix(myres[5,2]), nformat("#,##0.00")
putexcel C7 = matrix(myres[5,3]), nformat("#,##0.00") 
putexcel C8 = matrix(myres[5,4]), nformat("#,##0.00") 
putexcel C9 = matrix(myres[5,5]), nformat("#,##0.00") 

putexcel D6 = matrix(myres[6,2]), nformat("#,##0.00")
putexcel D7 = matrix(myres[6,3]), nformat("#,##0.00") 
putexcel D8 = matrix(myres[6,4]), nformat("#,##0.00") 
putexcel D9 = matrix(myres[6,5]), nformat("#,##0.00") 

putexcel E6 = matrix(myres[4,2]), nformat("#,##0.0000")
putexcel E7 = matrix(myres[4,3]), nformat("#,##0.0000") 
putexcel E8 = matrix(myres[4,4]), nformat("#,##0.0000")  
putexcel E9 = matrix(myres[4,5]), nformat("#,##0.0000")  

*** Other clinical morbidity 
putexcel B12 = matrix(myres[1,7]), nformat("#,##0.00")

putexcel C12 = matrix(myres[5,7]), nformat("#,##0.00")

putexcel D12 = matrix(myres[6,7]), nformat("#,##0.00")

putexcel E12 = matrix(myres[4,7]), nformat("#,##0.0000")

*** Gender
putexcel B15 = matrix(myres[1,9]), nformat("#,##0.00")

putexcel C15 = matrix(myres[5,9]), nformat("#,##0.00")

putexcel D15 = matrix(myres[6,9]), nformat("#,##0.00")

putexcel E15 = matrix(myres[4,9]), nformat("#,##0.0000")

*** IMD
putexcel B18 = matrix(myres[1,11]), nformat("#,##0.00")
putexcel B19 = matrix(myres[1,12]), nformat("#,##0.00") 
putexcel B20 = matrix(myres[1,13]), nformat("#,##0.00") 
putexcel B21 = matrix(myres[1,14]), nformat("#,##0.00") 

putexcel C18 = matrix(myres[5,11]), nformat("#,##0.00")
putexcel C19 = matrix(myres[5,12]), nformat("#,##0.00") 
putexcel C20 = matrix(myres[5,13]), nformat("#,##0.00") 
putexcel C21 = matrix(myres[5,14]), nformat("#,##0.00") 

putexcel D18 = matrix(myres[6,11]), nformat("#,##0.00")
putexcel D19 = matrix(myres[6,12]), nformat("#,##0.00") 
putexcel D20 = matrix(myres[6,13]), nformat("#,##0.00") 
putexcel D21 = matrix(myres[6,14]), nformat("#,##0.00") 

putexcel E18 = matrix(myres[4,11]), nformat("#,##0.0000")
putexcel E19 = matrix(myres[4,12]), nformat("#,##0.0000") 
putexcel E20 = matrix(myres[4,13]), nformat("#,##0.0000") 
putexcel E21 = matrix(myres[4,14]), nformat("#,##0.0000") 

*** Region
putexcel B24 = matrix(myres[1,16]), nformat("#,##0.00")
putexcel B25 = matrix(myres[1,17]), nformat("#,##0.00") 
putexcel B26 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel B27 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel B28 = matrix(myres[1,20]), nformat("#,##0.00")
putexcel B29 = matrix(myres[1,21]), nformat("#,##0.00") 
putexcel B30 = matrix(myres[1,22]), nformat("#,##0.00") 
putexcel B31 = matrix(myres[1,23]), nformat("#,##0.00") 

putexcel C24 = matrix(myres[5,16]), nformat("#,##0.00")
putexcel C25 = matrix(myres[5,17]), nformat("#,##0.00") 
putexcel C26 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel C27 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel C28 = matrix(myres[5,20]), nformat("#,##0.00")
putexcel C29 = matrix(myres[5,21]), nformat("#,##0.00") 
putexcel C30 = matrix(myres[5,22]), nformat("#,##0.00") 
putexcel C31 = matrix(myres[5,23]), nformat("#,##0.00") 

putexcel D24 = matrix(myres[6,16]), nformat("#,##0.00")
putexcel D25 = matrix(myres[6,17]), nformat("#,##0.00") 
putexcel D26 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel D27 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel D28 = matrix(myres[6,20]), nformat("#,##0.00")
putexcel D29 = matrix(myres[6,21]), nformat("#,##0.00") 
putexcel D30 = matrix(myres[6,22]), nformat("#,##0.00") 
putexcel D31 = matrix(myres[6,23]), nformat("#,##0.00") 

putexcel E24 = matrix(myres[4,16]), nformat("#,##0.0000")
putexcel E25 = matrix(myres[4,17]), nformat("#,##0.0000") 
putexcel E26 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel E27 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel E28 = matrix(myres[4,20]), nformat("#,##0.0000")
putexcel E29 = matrix(myres[4,21]), nformat("#,##0.0000") 
putexcel E30 = matrix(myres[4,22]), nformat("#,##0.0000") 
putexcel E31 = matrix(myres[4,23]), nformat("#,##0.0000") 


*** Ethnicity
putexcel B34 = matrix(myres[1,25]), nformat("#,##0.00")
putexcel B35 = matrix(myres[1,26]), nformat("#,##0.00") 
putexcel B36 = matrix(myres[1,27]), nformat("#,##0.00") 
putexcel B37 = matrix(myres[1,28]), nformat("#,##0.00") 

putexcel C34 = matrix(myres[5,25]), nformat("#,##0.00")
putexcel C35 = matrix(myres[5,26]), nformat("#,##0.00") 
putexcel C36 = matrix(myres[5,27]), nformat("#,##0.00") 
putexcel C37 = matrix(myres[5,28]), nformat("#,##0.00") 

putexcel D34 = matrix(myres[6,25]), nformat("#,##0.00")
putexcel D35 = matrix(myres[6,26]), nformat("#,##0.00") 
putexcel D36 = matrix(myres[6,27]), nformat("#,##0.00") 
putexcel D37 = matrix(myres[6,28]), nformat("#,##0.00") 

putexcel E34 = matrix(myres[4,25]), nformat("#,##0.0000")
putexcel E35 = matrix(myres[4,26]), nformat("#,##0.0000") 
putexcel E36 = matrix(myres[4,27]), nformat("#,##0.0000") 
putexcel E37 = matrix(myres[4,28]), nformat("#,##0.0000") 

putexcel save
