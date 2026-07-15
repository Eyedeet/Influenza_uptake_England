****************************************************************************
* Name: 		10_master5_run sens models
* Date created: 23/03/2026
*  
* Description:  Runs all the 50-64 year old restricted models for each flu season (2019-2023) using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet of vaccination uptake models by multimorbidity, diabetes severity, and hospitalisation for each season. 
* These models only include individuals aged 50-64-years-old in each season. 
*
* Last updated: 23/03/2026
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
		
		do "${mydofiles}11_sens_models_multimorbidity"
		
		do "${mydofiles}12_sens_models_diabcomp"
		
		do "${mydofiles}13_sens_models_diabsev"
		
		do "${mydofiles}14_sens_models_diabins"
		
		do "${mydofiles}15_sens_models_ARI"
		
		do "${mydofiles}16_sens_models_hosp"
		
		clear
		
}
