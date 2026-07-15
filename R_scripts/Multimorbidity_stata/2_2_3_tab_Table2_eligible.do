****************************************************************************
* Name: 		2_2_3_tab_Table2_eligible
* Date created: 25/09/2025
*  
* Description:   Tabulate multi-morbidity and export to excel spreadsheet (Table 2 for age eligible)
*  
* Notes:  This do file is called by a master do file (00_master3_Table2)
*
* Last updated: 25/09/2025
*****************************************************************************

*****************************************************************************

*** Table 2: Multi-morbidity by vaccination status

** Column and row names
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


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
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 
matrix list mymat

putexcel P4 = matrix(r(N)), nformat("#,##0")
putexcel R4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel T4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel S4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel U4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab heart if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P10 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab liver if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P12 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P13 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q12 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q13 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab lung if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P16 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab kidney if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P18 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P19 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q18 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q19 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asplenia if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P21 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P22 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q21 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q22 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab cns if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P24 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P25 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q24 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q25 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asthma if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P27 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P28 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q27 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q28 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab immuno_sup if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P30 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P31 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q30 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q31 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_comp if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P33 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P34 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q33 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q34 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

tab diabetes_hba1c if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat)

putexcel P36 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P37 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P38 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P39 = matrix(mymat[4,1]), nformat("#,##0")
putexcel P40 = matrix(mymat[5,1]), nformat("#,##0")

putexcel Q36 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q37 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q38 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q39 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel Q40 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_count if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat)

putexcel P42 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P43 = matrix(mymat[2,1]), nformat("#,##0")
putexcel P44 = matrix(mymat[3,1]), nformat("#,##0")
putexcel P45 = matrix(mymat[4,1]), nformat("#,##0")

putexcel Q42 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q43 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel Q44 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel Q45 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_ins if gender<3 & diabetes==2 & t2==1 & age_eligible==1 & followup_time!=0, m matcell(mymat)

putexcel P47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab sev_obesity if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) 

putexcel P50 = matrix(mymat[1,1]), nformat("#,##0")
putexcel P51 = matrix(mymat[2,1]), nformat("#,##0")

putexcel Q50 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel Q51 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

putexcel save


* Cross-tabulation totals 
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tab diabetes vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab heart vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T10 = matrix(mymat[2,2]), nformat("#,##0") 


tab liver vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R12 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T12 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R13 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T13 = matrix(mymat[2,2]), nformat("#,##0") 


tab lung vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T16 = matrix(mymat[2,2]), nformat("#,##0") 


tab kidney vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R18 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T18 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R19 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T19 = matrix(mymat[2,2]), nformat("#,##0") 


tab asplenia vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R21 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T21 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R22 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T22 = matrix(mymat[2,2]), nformat("#,##0") 


tab cns vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R24 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T24 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R25 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T25 = matrix(mymat[2,2]), nformat("#,##0") 


tab asthma vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R27 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T27 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R28 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T28 = matrix(mymat[2,2]), nformat("#,##0") 


tab immuno_sup vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R30 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T30 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R31 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T31 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_comp vac_status if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R33 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T33 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R34 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T34 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_hba1c vac_status if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R36 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T36 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R37 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T37 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R38 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T38 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R39 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T39 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel R40 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel T40 = matrix(mymat[5,2]), nformat("#,##0") 


tab diabetes_count vac_status if gender<3 & diabetes==2 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R42 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T42 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R43 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T43 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel R44 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel T44 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel R45 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel T45 = matrix(mymat[4,2]), nformat("#,##0") 


tab diabetes_ins vac_status if gender<3 & diabetes==2 & t2==1 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T48 = matrix(mymat[2,2]), nformat("#,##0") 


tab sev_obesity vac_status if gender<3 & age_eligible==1 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel R50 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel T50 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel R51 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel T51 = matrix(mymat[2,2]), nformat("#,##0")

putexcel save
