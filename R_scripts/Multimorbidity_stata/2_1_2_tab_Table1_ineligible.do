****************************************************************************
* Name: 		2_1_2_tab_Table1_ineligible
* Date created: 25/09/2025
*  
* Description:   
* 		
* 		- Tabulates sociodemographic variables and exports them to excel (Table 1) for age ineligible
*
* Notes:  This do file is called by a master do file (00_master2_Table1)
*
* Last updated: 25/09/2025
****************************************************************************

*****************************************************************************

*** Table 1: Sociodemographic characteristics by vaccination status

** Column and row names
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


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
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 
matrix list mymat

putexcel I4 = matrix(r(N)), nformat("#,##0")
putexcel K4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel M4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel L4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel N4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab gender if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab age_cat if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I10 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I11 = matrix(mymat[3,1]), nformat("#,##0")

putexcel J9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J11 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")

tab ethnicity_5 if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I16 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I17 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I18 = matrix(mymat[4,1]), nformat("#,##0")
putexcel I19 = matrix(mymat[5,1]), nformat("#,##0")
putexcel I20 = matrix(mymat[6,1]), nformat("#,##0")

putexcel J15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J17 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J18 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel J19 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel J20 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")


tab imd_5 if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat)

putexcel I22 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I23 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I24 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I25 = matrix(mymat[4,1]), nformat("#,##0")
putexcel I26 = matrix(mymat[5,1]), nformat("#,##0")

putexcel J22 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J23 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J24 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J25 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel J26 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
 
tab region if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I28 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I29 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I30 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I31 = matrix(mymat[4,1]), nformat("#,##0")
putexcel I32 = matrix(mymat[5,1]), nformat("#,##0")
putexcel I33 = matrix(mymat[6,1]), nformat("#,##0")
putexcel I34 = matrix(mymat[7,1]), nformat("#,##0")
putexcel I35 = matrix(mymat[8,1]), nformat("#,##0")
putexcel I36 = matrix(mymat[9,1]), nformat("#,##0")

putexcel J28 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J29 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J30 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J31 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel J32 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")
putexcel J33 = matrix(mymat[6,1]/r(N)*100), nformat("#,##0.0")
putexcel J34 = matrix(mymat[7,1]/r(N)*100), nformat("#,##0.0")
putexcel J35 = matrix(mymat[8,1]/r(N)*100), nformat("#,##0.0")
putexcel J36 = matrix(mymat[9,1]/r(N)*100), nformat("#,##0.0")


tab morb_grp if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat)

putexcel I38 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I39 = matrix(mymat[2,1]), nformat("#,##0")
putexcel I40 = matrix(mymat[3,1]), nformat("#,##0")
putexcel I41 = matrix(mymat[4,1]), nformat("#,##0")
putexcel I42 = matrix(mymat[5,1]), nformat("#,##0")

putexcel J38 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J39 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel J40 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel J41 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel J42 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab hosp_bin if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I44 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I45 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J44 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J45 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab ARI_bin if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel I47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel I48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel J47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel J48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


putexcel save

* Cross-tabulation totals 
putexcel set "${myresults}Tables.xlsx", sheet(Table1_$my_year) modify /* Saves results to Excel spreadsheet */


tab gender vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel K6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab age_cat vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M10 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K11 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M11 = matrix(mymat[3,2]), nformat("#,##0") 


tab ethnicity_5 vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M16 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K17 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M17 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K18 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M18 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel K19 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel M19 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel K20 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel M20 = matrix(mymat[6,2]), nformat("#,##0") 

tab imd_5 vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K22 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M22 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K23 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M23 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K24 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M24 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K25 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M25 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel K26 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel M26 = matrix(mymat[5,2]), nformat("#,##0") 

tab region vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K28 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M28 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K29 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M29 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K30 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M30 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K31 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M31 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel K32 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel M32 = matrix(mymat[5,2]), nformat("#,##0") 

putexcel K33 = matrix(mymat[6,1]), nformat("#,##0")  
putexcel M33 = matrix(mymat[6,2]), nformat("#,##0") 

putexcel K34 = matrix(mymat[7,1]), nformat("#,##0")  
putexcel M34 = matrix(mymat[7,2]), nformat("#,##0") 

putexcel K35 = matrix(mymat[8,1]), nformat("#,##0")  
putexcel M35 = matrix(mymat[8,2]), nformat("#,##0") 

putexcel K36 = matrix(mymat[9,1]), nformat("#,##0")  
putexcel M36 = matrix(mymat[9,2]), nformat("#,##0") 

tab morb_grp vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K38 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M38 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K39 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M39 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel K40 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel M40 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel K41 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel M41 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel K42 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel M42 = matrix(mymat[5,2]), nformat("#,##0") 

tab hosp_bin vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K44 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M44 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K45 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M45 = matrix(mymat[2,2]), nformat("#,##0") 

tab ARI_bin vac_status if gender<3 & age_eligible==0 & followup_time!=0, m matcell(mymat) 

putexcel K47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel M47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel K48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel M48 = matrix(mymat[2,2]), nformat("#,##0") 


putexcel save

