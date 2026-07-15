****************************************************************************
* Name: 		00_master3_Table 2
* Date created: 25/09/2025
*  
* Description:  Tabulate multi-morbidity and export to excel spreadsheet (Table 2) for each flu season (2019-2023) using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet of vaccination counts and rates by each long-term health condition, and diabetes severity measures for each season. 
* This table includes the full cohort and a breakdown by vaccine eligibility (age vs long-term health conditions)

* Last updated: 25/09/2025
****************************************************************************

*****************************************************************************

*** Define important global folders
global mydata "file path for data"
global myresults "file path to save results"
global mydofiles "file path for do files"

*** Set up the loop to run for the different flu seasons

forvalues i = 2019/2023 {
	
	global my_year = `i'
	
	use "${mydata}flu_vacc_severity_edit`i'.dta"

	
	**** Run the required do files
	
	do "${mydofiles}2_2_1_tab_Table2_full"
	
	do "${mydofiles}2_2_2_tab_Table2_ineligible"
	
	do "${mydofiles}2_2_3_tab_Table2_eligible"
	
	clear
	
}
	
