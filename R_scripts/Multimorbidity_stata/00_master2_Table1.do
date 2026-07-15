****************************************************************************
* Name: 		00_master2_Table 1
* Date created: 25/09/2025
*  
* Description:  Tabulates sociodemographic variables and exports them to excel (Table 1) for each flu season (2019-2023) using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet of vaccination counts and rates by sociodemographic, multimorbidity, and hospitalisations for each season. 
* This table includes the full cohort and a breakdown by vaccine eligibility (age vs long-term health conditions)
* 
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
	
	do "${mydofiles}2_1_1_tab_Table1_full"
	
	do "${mydofiles}2_1_2_tab_Table1_ineligible"
	
	do "${mydofiles}2_1_3_tab_Table1_eligible"
	
	clear
	
}
	
