****************************************************************************
* Name: 		00_master1_ define variables
* Date created: 25/09/2025
*  
* Description:  Defines important variables for each flu season (2019-2023) using other do files and saves the dataset with new definitions separately
*  
* Input: Stata Dataset with sociodemographic, morbidity and flu vaccine uptake data for each season (e.g., flu_vacc_severity2019)
*
* Output: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Last updated: 10/02/2026
****************************************************************************

*****************************************************************************

*** Define important global folders
global mydata "file path for data"
global myresults "file path to save results"
global mydofiles "file path for do files"

*** Set up the loop to run for the different flu seasons

forvalues i = 2019/2023 {
	
	global my_year = `i'
	
	global end_year = `i' + 1
	
	use "${mydata}flu_vacc_severity`i'.dta"
	
	
	**** Run the required do files
	
	do "${mydofiles}1_1_define_comorbidity_categories"
	
	do "${mydofiles}1_2_define_comorbidity_combinations"
	
	do "${mydofiles}1_3_define_diabetes_severity"
	
	do "${mydofiles}1_3_1_merge_define_diabetes_insulin"
	
	do "${mydofiles}1_4_define hospitalisations"	
	
	do "${mydofiles}1_5_define_age_eligibility"
	
	do "${mydofiles}1_6_define_followup_eligibility"
	
	do "${mydofiles}1_7_define_vaccination status"
	
	do "${mydofiles}1_8_define_followup_offset"
	
	* Save new data
	save "${mydata}flu_vacc_severity_edit`i'.dta", replace
	
	clear

}
