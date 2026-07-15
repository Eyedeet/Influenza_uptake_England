****************************************************************************
* Name: 		11_sens_models_multimorbidity
* Date created: 23/03/2026
*  
* Description:    
*
*  Fits multi-morbidity, diabetes, and hospitalisation GLM model (final) for the 50-64 year-old age group accounting for clustering at the practice and exports results to excel
*
* Notes:  This do file is called by a master do file (00_master6_run_sens_models)
*
* Last updated: 23/03/2026
****************************************************************************

*****************************************************************************

*** Generate binary variable for vaccination status

gen vacc_bin = 0
replace vacc_bin = 1 if vac_status == 1


label variable vacc_bin "Flu vaccination"

label values vacc_bin clbl

tab vacc_bin vac_status


*** Generate a numeric variable for practice ID

destring pracid, generate(practice)



*** Table X: Model coefficients and confidence intervals

** Column and row names

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(multi_$my_year) modify /* Saves results to Excel spreadsheet */

putexcel B2 = ("Multimorbidity Model") 
putexcel B3 = ("Coefficient") 
putexcel C3 = ("Lower CI") 
putexcel D3 = ("Upper CI")
putexcel E3 = ("P-value") 

putexcel A4 = ("Multi-morbidity") 
putexcel A5 = ("1 condition") 
putexcel A6 = ("2 conditions") 
putexcel A7 = ("3 conditions")
putexcel A8 = ("4+ conditions") 

putexcel A9 = ("Gender") 
putexcel A10 = ("Male") 
putexcel A11 = ("Female")

putexcel A12 = ("IMD quintile") 
putexcel A13 = ("1 (Most deprived)") 
putexcel A14 = ("2") 
putexcel A15 = ("3")
putexcel A16 = ("4") 
putexcel A17 = ("5 (Least deprived)") 

putexcel A18 = ("Region") 
putexcel A19 = ("North East") 
putexcel A20 = ("North West") 
putexcel A21 = ("Yorkshire & Humber")
putexcel A22 = ("East Midlands") 
putexcel A23 = ("West Midlands") 
putexcel A24 = ("East of England")
putexcel A25 = ("London") 
putexcel A26 = ("South East") 
putexcel A27 = ("South West") 

putexcel A28 = ("Ethnicity")
putexcel A29 = ("White") 
putexcel A30 = ("Asian") 
putexcel A31 = ("Black")
putexcel A32 = ("Other") 
putexcel A33 = ("Mixed") 
 
putexcel B5 = ("Reference") 

putexcel B10 = ("Reference") 

putexcel B13 = ("Reference") 

putexcel B19 = ("Reference") 

putexcel B29 = ("Reference") 


putexcel save

***Run GLM Model 3 (multimorbidity + sex + IMD + region + ethnicity) for 50-64-year-olds

putexcel set "${myresults}Sensitivity_Models_$my_year.xlsx", sheet(multi_$my_year) modify /* Saves results to Excel spreadsheet */

glm vacc_bin i.morb_grp i.gender i.imd_5 i.region i.ethnicity_5 if age_cat==2 & gender<3 & morb_grp>0 & ethnicity_5<6, family(poisson) link(log) vce(cluster practice) offset(lntime) eform

matrix myres = r(table)

*** Multi-morbidity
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
 

*** Gender
putexcel B11 = matrix(myres[1,6]), nformat("#,##0.00")

putexcel C11 = matrix(myres[5,6]), nformat("#,##0.00")

putexcel D11 = matrix(myres[6,6]), nformat("#,##0.00")

putexcel E11 = matrix(myres[4,6]), nformat("#,##0.0000")

*** IMD
putexcel B14 = matrix(myres[1,8]), nformat("#,##0.00")
putexcel B15 = matrix(myres[1,9]), nformat("#,##0.00") 
putexcel B16 = matrix(myres[1,10]), nformat("#,##0.00") 
putexcel B17 = matrix(myres[1,11]), nformat("#,##0.00") 

putexcel C14 = matrix(myres[5,8]), nformat("#,##0.00")
putexcel C15 = matrix(myres[5,9]), nformat("#,##0.00") 
putexcel C16 = matrix(myres[5,10]), nformat("#,##0.00") 
putexcel C17 = matrix(myres[5,11]), nformat("#,##0.00") 

putexcel D14 = matrix(myres[6,8]), nformat("#,##0.00")
putexcel D15 = matrix(myres[6,9]), nformat("#,##0.00") 
putexcel D16 = matrix(myres[6,10]), nformat("#,##0.00") 
putexcel D17 = matrix(myres[6,11]), nformat("#,##0.00") 

putexcel E14 = matrix(myres[4,8]), nformat("#,##0.0000")
putexcel E15 = matrix(myres[4,9]), nformat("#,##0.0000") 
putexcel E16 = matrix(myres[4,10]), nformat("#,##0.0000") 
putexcel E17 = matrix(myres[4,11]), nformat("#,##0.0000") 

*** Region
putexcel B20 = matrix(myres[1,13]), nformat("#,##0.00")
putexcel B21 = matrix(myres[1,14]), nformat("#,##0.00") 
putexcel B22 = matrix(myres[1,15]), nformat("#,##0.00") 
putexcel B23 = matrix(myres[1,16]), nformat("#,##0.00") 
putexcel B24 = matrix(myres[1,17]), nformat("#,##0.00")
putexcel B25 = matrix(myres[1,18]), nformat("#,##0.00") 
putexcel B26 = matrix(myres[1,19]), nformat("#,##0.00") 
putexcel B27 = matrix(myres[1,20]), nformat("#,##0.00") 

putexcel C20 = matrix(myres[5,13]), nformat("#,##0.00")
putexcel C21 = matrix(myres[5,14]), nformat("#,##0.00") 
putexcel C22 = matrix(myres[5,15]), nformat("#,##0.00") 
putexcel C23 = matrix(myres[5,16]), nformat("#,##0.00") 
putexcel C24 = matrix(myres[5,17]), nformat("#,##0.00")
putexcel C25 = matrix(myres[5,18]), nformat("#,##0.00") 
putexcel C26 = matrix(myres[5,19]), nformat("#,##0.00") 
putexcel C27 = matrix(myres[5,20]), nformat("#,##0.00") 

putexcel D20 = matrix(myres[6,13]), nformat("#,##0.00")
putexcel D21 = matrix(myres[6,14]), nformat("#,##0.00") 
putexcel D22 = matrix(myres[6,15]), nformat("#,##0.00") 
putexcel D23 = matrix(myres[6,16]), nformat("#,##0.00") 
putexcel D24 = matrix(myres[6,17]), nformat("#,##0.00")
putexcel D25 = matrix(myres[6,18]), nformat("#,##0.00") 
putexcel D26 = matrix(myres[6,19]), nformat("#,##0.00") 
putexcel D27 = matrix(myres[6,20]), nformat("#,##0.00") 

putexcel E20 = matrix(myres[4,13]), nformat("#,##0.0000")
putexcel E21 = matrix(myres[4,14]), nformat("#,##0.0000") 
putexcel E22 = matrix(myres[4,15]), nformat("#,##0.0000") 
putexcel E23 = matrix(myres[4,16]), nformat("#,##0.0000") 
putexcel E24 = matrix(myres[4,17]), nformat("#,##0.0000")
putexcel E25 = matrix(myres[4,18]), nformat("#,##0.0000") 
putexcel E26 = matrix(myres[4,19]), nformat("#,##0.0000") 
putexcel E27 = matrix(myres[4,20]), nformat("#,##0.0000") 

*** Ethnicity
putexcel B30 = matrix(myres[1,22]), nformat("#,##0.00")
putexcel B31 = matrix(myres[1,23]), nformat("#,##0.00") 
putexcel B32 = matrix(myres[1,24]), nformat("#,##0.00") 
putexcel B33 = matrix(myres[1,25]), nformat("#,##0.00") 

putexcel C30 = matrix(myres[5,22]), nformat("#,##0.00")
putexcel C31 = matrix(myres[5,23]), nformat("#,##0.00") 
putexcel C32 = matrix(myres[5,24]), nformat("#,##0.00") 
putexcel C33 = matrix(myres[5,25]), nformat("#,##0.00") 

putexcel D30 = matrix(myres[6,22]), nformat("#,##0.00")
putexcel D31 = matrix(myres[6,23]), nformat("#,##0.00") 
putexcel D32 = matrix(myres[6,24]), nformat("#,##0.00") 
putexcel D33 = matrix(myres[6,25]), nformat("#,##0.00") 

putexcel E30 = matrix(myres[4,22]), nformat("#,##0.0000")
putexcel E31 = matrix(myres[4,23]), nformat("#,##0.0000") 
putexcel E32 = matrix(myres[4,24]), nformat("#,##0.0000") 
putexcel E33 = matrix(myres[4,25]), nformat("#,##0.0000") 

putexcel save
