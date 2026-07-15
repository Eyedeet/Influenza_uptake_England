
****************************************************************************
* Name: 		1_4_define_hospitalisation variables 
* Date created: 23/09/2025
*  
* Description:   Generate a variable that defines previous hospital admissions
*  
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 23/09/2025
****************************************************************************

*****************************************************************************
* Generate binary variable for acute respiratory infection (ARI) admission in last 10 years
gen ARI_bin = 0
replace ARI_bin = 1 if ARI_10y==2

label values ARI_bin clbl

label variable ARI_bin "ARI admission in past 10 years"

tab ARI_bin


* Generate binary variable for any hospital admission in last year
gen hosp_bin = 0
replace hosp_bin = 1 if hosp_adm_ly==2

label values hosp_bin clbl

label variable hosp_bin "Hospital admission in last year"

tab hosp_bin

