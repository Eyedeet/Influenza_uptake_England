****************************************************************************
* Name: 		2_1_3_tab_Table1_eligible
* Date created: 25/09/2025
*  
* Description:   
* 	
* 		- Tabulates sociodemographic variables and exports them to excel (Table 1) for age eligible
*
* Notes:  This do file is called by a master do file (00_master2_Table1)
*
* Last updated: 25/09/2025
*****************************************************************************

*****************************************************************************

*** Table 1: Sociodemographic characteristics by vaccination status

** Column and row names
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


putexcel P2 = ("Total") 
putexcel R2 = ("Unvaccinated") 
putexcel T2 = ("Vaccinated") 

putexcel P3 = ("N") 
putexcel Q3 = ("%") 
putexcel R3 = ("n") 
putexcel S3 = ("%") 
putexcel T3 = ("n") 
putexcel U3 = ("%") 


putexcel save


* Tabulation totals and percentages
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 
matrix list mymat

putexcel P4 = matrix(r(N)), nformat("#,##0")
putexcel R4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel T4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel S4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel U4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab gender if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab age_cat if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P10 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P11 = matrix(mymat[3,1]), nformat("#,##0")

putexcel Q9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q11 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")

tab ethnicity_5 if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P16 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P17 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P18 = matrix(mymat[4,1]), nformat("#,##0")
putexcel P19 = matrix(mymat[5,1]), nformat("#,##0")
putexcel P20 = matrix(mymat[6,1]), nformat("#,##0")

putexcel Q15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q17 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q18 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel Q19 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel Q20 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")


tab imd_5 if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat)

putexcel P22 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P23 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P24 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P25 = matrix(mymat[4,1]), nformat("#,##0")
putexcel P26 = matrix(mymat[5,1]), nformat("#,##0")

putexcel Q22 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q23 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q24 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q25 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel Q26 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
 
tab region if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P28 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P29 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P30 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P31 = matrix(mymat[4,1]), nformat("#,##0")
putexcel P32 = matrix(mymat[5,1]), nformat("#,##0")
putexcel P33 = matrix(mymat[6,1]), nformat("#,##0")
putexcel P34 = matrix(mymat[7,1]), nformat("#,##0")
putexcel P35 = matrix(mymat[8,1]), nformat("#,##0")
putexcel P36 = matrix(mymat[9,1]), nformat("#,##0")

putexcel Q28 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q29 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q30 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q31 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel Q32 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel Q33 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")
putexcel Q34 = matrix(mymat[7,1]/r(N)*100), nformat("#,##0.0")
putexcel Q35 = matrix(mymat[8,1]/r(N)*100), nformat("#,##0.0")
putexcel Q36 = matrix(mymat[9,1]/r(N)*100), nformat("#,##0.0")


tab morb_grp if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat)

putexcel P38 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P39 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P40 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P41 = matrix(mymat[4,1]), nformat("#,##0")
putexcel P42 = matrix(mymat[5,1]), nformat("#,##0")

putexcel Q38 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q39 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q40 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q41 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel Q42 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab hosp_bin if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P44 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P45 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q44 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q45 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab ARI_bin if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


putexcel save

* Cross-tabulation totals 
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


tab gender vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab age_cat vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T10 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R11 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T11 = matrix(mymat[3,2]), nformat("#,##0") 


tab ethnicity_5 vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T16 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R17 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T17 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R18 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T18 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel R19 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel T19 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel R20 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel T20 = matrix(mymat[6,2]), nformat("#,##0") 

tab imd_5 vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R22 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T22 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R23 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T23 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R24 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T24 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R25 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T25 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel R26 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel T26 = matrix(mymat[5,2]), nformat("#,##0") 

tab region vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R28 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T28 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R29 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T29 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R30 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T30 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R31 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T31 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel R32 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel T32 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel R33 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel T33 = matrix(mymat[6,2]), nformat("#,##0") 

putexcel R34 = matrix(mymat[7,1]), nformat("#,##0")  
putexcel T34 = matrix(mymat[7,2]), nformat("#,##0") 

putexcel R35 = matrix(mymat[8,1]), nformat("#,##0")  
putexcel T35 = matrix(mymat[8,2]), nformat("#,##0") 

putexcel R36 = matrix(mymat[9,1]), nformat("#,##0")  
putexcel T36 = matrix(mymat[9,2]), nformat("#,##0") 

tab morb_grp vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R38 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T38 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R39 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T39 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R40 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T40 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R41 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T41 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel R42 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel T42 = matrix(mymat[5,2]), nformat("#,##0") 

tab hosp_bin vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R44 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T44 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R45 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T45 = matrix(mymat[2,2]), nformat("#,##0") 

tab ARI_bin vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel R47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T48 = matrix(mymat[2,2]), nformat("#,##0") 


putexcel save

