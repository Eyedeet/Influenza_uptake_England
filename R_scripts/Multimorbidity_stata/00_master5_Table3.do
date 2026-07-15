****************************************************************************
* Name: 		00_master5_Table 3
* Date created: 20/04/2026
*  
* Description:  Tabulates sociodemographic variables and exports them to excel (Table 1) for each flu season (2019-2023) for the 50-64-year-old age group using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet of vaccination counts and rates by sociodemographic, multimorbidity, and hospitalisations for each season. 
* This table only includes individuals aged 50-64-years-old in each season.
*
* Last updated: 20/04/2026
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
	
	do "${mydofiles}2_3_1_tab_Table3_50_64"
	

	
	clear
	
}
	
