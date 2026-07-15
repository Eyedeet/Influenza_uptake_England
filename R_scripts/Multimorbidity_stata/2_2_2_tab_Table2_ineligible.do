****************************************************************************
* Name: 		2_2_2_tab_Table2_ineligible
* Date created: 25/09/2025
*  
* Description:   Tabulate multi-morbidity and export to excel spreadsheet (Table 2 for age ineligible)
*  
* Notes:  This do file is called by a master do file (00_master3_Table2)
*
* Last updated: 25/09/2025
*****************************************************************************

*****************************************************************************

*** Table 2: Multi-morbidity by vaccination status

** Column and row names
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


putexcel I2 = ("Total") 
putexcel K2 = ("Unvaccinated") 
putexcel M2 = ("Vaccinated") 

putexcel I3 = ("N") 
putexcel J3 = ("%") 
putexcel K3 = ("n") 
putexcel L3 = ("%") 
putexcel M3 = ("n") 
putexcel N3 = ("%") 

putexcel save


* Tabulation totals and percentages
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 
matrix list mymat

putexcel I4 = matrix(r(N)), nformat("#,##0")
putexcel K4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel M4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel L4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel N4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab heart if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I10 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab liver if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I12 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I13 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J12 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J13 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab lung if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I16 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab kidney if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I18 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I19 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J18 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J19 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asplenia if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I21 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I22 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J21 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J22 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab cns if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I24 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I25 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J24 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J25 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asthma if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I27 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I28 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J27 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J28 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab immuno_sup if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I30 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I31 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J30 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J31 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_comp if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I33 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I34 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J33 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J34 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

tab diabetes_hba1c if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat)

putexcel I36 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I37 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I38 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I39 = matrix(mymat[4,1]), nformat("#,##0")
putexcel I40 = matrix(mymat[5,1]), nformat("#,##0")

putexcel J36 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J37 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J38 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J39 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel J40 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_count if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat)

putexcel I42 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I43 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I44 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I45 = matrix(mymat[4,1]), nformat("#,##0")

putexcel J42 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J43 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J44 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J45 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_ins if gender<3 & diabetes==2 & t2==1 & age_eligible==0 & followup_time!=0, m matcell(mymat)

putexcel I47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab sev_obesity if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I50 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I51 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J50 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J51 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

putexcel save


* Cross-tabulation totals 
putexcel set "${myresults}Tables.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tab diabetes vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab heart vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M10 = matrix(mymat[2,2]), nformat("#,##0") 


tab liver vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K12 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M12 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K13 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M13 = matrix(mymat[2,2]), nformat("#,##0") 


tab lung vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M16 = matrix(mymat[2,2]), nformat("#,##0") 


tab kidney vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K18 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M18 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K19 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M19 = matrix(mymat[2,2]), nformat("#,##0") 


tab asplenia vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K21 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M21 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K22 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M22 = matrix(mymat[2,2]), nformat("#,##0") 


tab cns vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K24 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M24 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K25 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M25 = matrix(mymat[2,2]), nformat("#,##0") 


tab asthma vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K27 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M27 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K28 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M28 = matrix(mymat[2,2]), nformat("#,##0") 


tab immuno_sup vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K30 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M30 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K31 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M31 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_comp vac_status if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K33 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M33 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K34 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M34 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_hba1c vac_status if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K36 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M36 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K37 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M37 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K38 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M38 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K39 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M39 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel K40 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel M40 = matrix(mymat[5,2]), nformat("#,##0") 


tab diabetes_count vac_status if gender<3 & diabetes==2 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K42 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M42 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K43 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M43 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K44 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M44 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K45 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M45 = matrix(mymat[4,2]), nformat("#,##0") 


tab diabetes_ins vac_status if gender<3 & diabetes==2 & t2==1 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M48 = matrix(mymat[2,2]), nformat("#,##0") 


tab sev_obesity vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K50 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M50 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K51 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M51 = matrix(mymat[2,2]), nformat("#,##0")

putexcel save
