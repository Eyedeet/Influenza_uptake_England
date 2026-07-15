****************************************************************************
* Name: 		2_3_tab_Table3_50_64
* Date created: 20/04/2026
*  
* Description:   
* 	
* 		- Tabulates sociodemographic and clinical variables and exports them to excel for 50-64-year-old cohort
*
* Notes:  This do file is called by a master do file (00_master5_Table3)
*
* Last updated: 20/04/2026
****************************************************************************

*****************************************************************************


putexcel set "${myresults}Tables_50_64.xlsx", sheet(Table_$my_year) modify /* Saves results to Excel spreadsheet */


putexcel B2 = ("Total") 
putexcel D2 = ("Unvaccinated") 
putexcel F2 = ("Vaccinated") 
putexcel A3 = ("Characteristics") 
putexcel B3 = ("N") 
putexcel C3 = ("%") 
putexcel D3 = ("n") 
putexcel E3 = ("%") 
putexcel F3 = ("n") 
putexcel G3 = ("%") 
putexcel A4 = ("All") 

putexcel A5 =("Gender")
putexcel A6 =("Male")
putexcel A7 =("Female")

putexcel A8 =("Age group")
putexcel A9 =("<40")
putexcel A10 =("40-49")
putexcel A11 =("50-64")
putexcel A12 =("65-69")
putexcel A13 =(">=70")

putexcel A14 =("Ethnicity")
putexcel A15 =("White")
putexcel A16 =("Asian")
putexcel A17 =("Black")
putexcel A18 =("Other")
putexcel A19 =("Mixed")
putexcel A20 =("Unknown")

putexcel A21 =("IMD quintile")
putexcel A22 =("1 (Most deprived)")
putexcel A23 =("2")
putexcel A24 =("3")
putexcel A25 =("4")
putexcel A26 =("5 (Least deprived)")

putexcel A27 =("Region")
putexcel A28 =("North East")
putexcel A29 =("North West")
putexcel A30 =("Yorkshire & Humber")
putexcel A31 =("East Midlands")
putexcel A32 =("West Midlands")
putexcel A33 =("East of England")
putexcel A34 =("London")
putexcel A35 =("South East")
putexcel A36 =("South West")

putexcel A37 =("Number of conditions")
putexcel A38 =("None")
putexcel A39 =("1 condition")
putexcel A40 =("2 conditions")
putexcel A41 =("3 conditions")
putexcel A42 =("4+ conditions")

putexcel A43 =("Any hospitalisations in the past year")
putexcel A44 =("No")
putexcel A45 =("Yes")

putexcel A46 =("ARI hospitalisations in past 10 years")
putexcel A47 =("No")
putexcel A48 =("Yes")

putexcel A49 =("Diabetes severity (HbA1c)")
putexcel A50 =("Good (<7)")
putexcel A51 =("Moderate (7-10)")
putexcel A52 =("Bad (10)")
putexcel A53 =("Ambiguous")
putexcel A54 =("Unknown")

putexcel A55 =("Diabetes complication (count)")
putexcel A56 =("None")
putexcel A57 =("One")
putexcel A58 =("Two")
putexcel A59 =("Three")

putexcel A60 =("Diabetes complication (Insulin use)")
putexcel A61 =("No")
putexcel A62 =("Yes")


putexcel save


putexcel set "${myresults}Tables_50_64.xlsx", sheet(Table_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 
matrix list mymat

putexcel B4 = matrix(r(N)), nformat("#,##0")
putexcel D4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel F4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel E4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel G4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab gender if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab age_cat if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B10 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B11 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B12 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B13 = matrix(mymat[5,1]), nformat("#,##0")

putexcel C9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C11 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C12 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C13 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")

tab ethnicity_5 if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B16 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B17 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B18 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B19 = matrix(mymat[5,1]), nformat("#,##0")
putexcel B20 = matrix(mymat[6,1]), nformat("#,##0")

putexcel C15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C17 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C18 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C19 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel C20 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")


tab imd_5 if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel B22 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B23 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B24 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B25 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B26 = matrix(mymat[5,1]), nformat("#,##0")

putexcel C22 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C23 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C24 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C25 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C26 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
 
tab region if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B28 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B29 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B30 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B31 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B32 = matrix(mymat[5,1]), nformat("#,##0")
putexcel B33 = matrix(mymat[6,1]), nformat("#,##0")
putexcel B34 = matrix(mymat[7,1]), nformat("#,##0")
putexcel B35 = matrix(mymat[8,1]), nformat("#,##0")
putexcel B36 = matrix(mymat[9,1]), nformat("#,##0")

putexcel C28 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C29 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C30 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C31 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C32 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel C33 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")
putexcel C34 = matrix(mymat[7,1]/r(N)*100), nformat("#,##0.0")
putexcel C35 = matrix(mymat[8,1]/r(N)*100), nformat("#,##0.0")
putexcel C36 = matrix(mymat[9,1]/r(N)*100), nformat("#,##0.0")


tab morb_grp if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel B38 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B39 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B40 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B41 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B42 = matrix(mymat[5,1]), nformat("#,##0")

putexcel C38 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C39 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C40 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C41 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C42 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab hosp_bin if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B44 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B45 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C44 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C45 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab ARI_bin if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) 

putexcel B47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


putexcel save

* Cross-tabulation totals 
putexcel set "${myresults}Tables_50_64.xlsx", sheet(Table_$my_year) modify /* Saves results to Excel spreadsheet */


tab gender vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab age_cat vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F10 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D11 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F11 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D12 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F12 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D13 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F13 = matrix(mymat[5,2]), nformat("#,##0") 

tab ethnicity_5 vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F16 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D17 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F17 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D18 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F18 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D19 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F19 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel D20 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel F20 = matrix(mymat[6,2]), nformat("#,##0") 

tab imd_5 vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D22 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F22 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D23 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F23 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D24 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F24 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D25 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F25 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D26 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F26 = matrix(mymat[5,2]), nformat("#,##0") 

tab region vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D28 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F28 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D29 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F29 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D30 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F30 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D31 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F31 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D32 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F32 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel D33 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel F33 = matrix(mymat[6,2]), nformat("#,##0") 

putexcel D34 = matrix(mymat[7,1]), nformat("#,##0")  
putexcel F34 = matrix(mymat[7,2]), nformat("#,##0") 

putexcel D35 = matrix(mymat[8,1]), nformat("#,##0")  
putexcel F35 = matrix(mymat[8,2]), nformat("#,##0") 

putexcel D36 = matrix(mymat[9,1]), nformat("#,##0")  
putexcel F36 = matrix(mymat[9,2]), nformat("#,##0") 

tab morb_grp vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D38 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F38 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D39 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F39 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D40 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F40 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D41 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F41 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D42 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F42 = matrix(mymat[5,2]), nformat("#,##0") 

tab hosp_bin vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D44 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F44 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D45 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F45 = matrix(mymat[2,2]), nformat("#,##0") 

tab ARI_bin vac_status if gender<3 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F48 = matrix(mymat[2,2]), nformat("#,##0") 


putexcel save

*****************************************
***** Clinical variables

* Tabulation totals and percentages
putexcel set "${myresults}Tables_50_64.xlsx", sheet(Table_$my_year) modify /* Saves results to Excel spreadsheet */


tab diabetes_hba1c if gender<3 & diabetes==2 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel B50 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B51 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B52 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B53 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B54 = matrix(mymat[5,1]), nformat("#,##0")

putexcel C50 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C51 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C52 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C53 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C54 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_count if gender<3 & diabetes==2 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel B56 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B57 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B58 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B59 = matrix(mymat[4,1]), nformat("#,##0")

putexcel C56 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C57 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C58 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C59 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_ins if gender<3 & diabetes==2 & t2==1 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel B61 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B62 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C61 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C62 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")



putexcel save


* Cross-tabulation totals 
putexcel set "${myresults}Tables_50_64.xlsx", sheet(Table_$my_year) modify /* Saves results to Excel spreadsheet */


tab diabetes_hba1c vac_status if gender<3 & diabetes==2 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D50 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F50 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D51 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F51 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D52 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F52 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D53 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F53 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D54 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F54 = matrix(mymat[5,2]), nformat("#,##0") 

tab diabetes_count vac_status if gender<3 & diabetes==2 & followup_time!=0 & age_cat==2, m matcell(mymat) matrow(names)

putexcel D56 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F56 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D57 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F57 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D58 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F58 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D59 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F59 = matrix(mymat[4,2]), nformat("#,##0") 


tab diabetes_ins vac_status if gender<3 & diabetes==2 & t2==1 & followup_time!=0 & age_cat==2, m matcell(mymat)

putexcel D61 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F61 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D62 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F62 = matrix(mymat[2,2]), nformat("#,##0") 


putexcel save


