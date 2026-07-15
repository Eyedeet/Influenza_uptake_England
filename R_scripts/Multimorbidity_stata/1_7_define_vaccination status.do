****************************************************************************
* Name: 		1_7_define_vaccination status
* Date created: 10/02/2026
*  
* Description:   Make sure only those vaccinated upto 28 February are considered as vaccinated
*  
* 
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 10/02/2026
****************************************************************************

*****************************************************************************
	
rename vac_status vac_status_str

generate vac_status = 0
replace vac_status =1 if vac_status_str=="vaccinated" & vac_date<=d(28feb${end_year})

label define vclbl 0 "Unvaccinated" 1 "Vaccinated"

label values vac_status vclbl 


