****************************************************************************
* Name: 		00_master7_Table_hba1c
* Date created: 26/05/2026
*  
* Description:  Tabulates sociodemographic variables and clinical variables against hba1c (for those with diabetes) and exports them to excel (Table 1) 
* for each flu season (2019-2023) using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet with cross-tabulation of glycaemic control (hba1c) result by sociodemographic, multimorbidity, and hospitalisations for each season. 
* This table only includes individuals with diabetes. 
*
* Last updated: 26/05/2026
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
	
	do "${mydofiles}17_1_tab_Table1_hba1c"
	
	do "${mydofiles}17_2_tab_Table2_hba1c"
	
	clear
	
}
	
