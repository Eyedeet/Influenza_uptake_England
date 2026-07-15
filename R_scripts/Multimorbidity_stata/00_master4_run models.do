****************************************************************************
* Name: 		00_master4_run models
* Date created: 20/10/2025
*  
* Description:  Runs all the models for each flu season (2019-2023) using other do files 
*
* Input: Stata Dataset with defined multimorbidity, diabetes severity, hospitalisations measures and binary vaccination status for each season
*
* Output: Excel spreadsheet of vaccination uptake models by multimorbidity, diabetes severity, and hospitalisation for each season. 
* These models are broken down by vaccine eligibility (age vs long-term health conditions)
*
* Last updated: 20/10/2025
****************************************************************************

*****************************************************************************

*** Define important global folders
global mydata "file path for data"
global myresults "file path to save results"
global mydofiles "file path for do files"

*** Set up the loop to run for the different flu seasons

forvalues i = 2019/2023 {
	
	global my_year = `i'
	
	*If loop to differentiate between COVID years when age-eligibility was expanded to include anyone over 50 years old
	
	if $my_year ==2020 | $my_year ==2021 | $my_year ==2022 {
		
		use "${mydata}flu_vacc_severity_edit`i'.dta"
		
		
		**** Run the required do files
		
		do "${mydofiles}3_1_2_models_multimorbidity_ineligible_covid"
		
		do "${mydofiles}3_2_2_models_multimorbidity_eligible_covid"
		
		do "${mydofiles}4_1_2_models_diabcomp_ineligible_covid"
		
		do "${mydofiles}4_2_2_models_diabcomp_eligible_covid"
		
		do "${mydofiles}5_1_2_models_diabsev_ineligible_covid"
		
		do "${mydofiles}5_2_2_models_diabsev_eligible_covid"
		
		do "${mydofiles}6_1_2_models_diabins_ineligible_covid"
		
		do "${mydofiles}6_2_2_models_diabins_eligible_covid"
		
		do "${mydofiles}7_1_2_models_ARI_ineligible_covid"
		
		do "${mydofiles}7_2_2_models_ARI_eligible_covid"
		
		do "${mydofiles}8_1_2_models_hosp_ineligible_covid"
		
		do "${mydofiles}8_2_2_models_hosp_eligible_covid"
		
	}
	
	else {
		
		use "${mydata}flu_vacc_severity_edit`i'.dta"
		
		
		**** Run the required do files
		
		do "${mydofiles}3_1_1_models_multimorbidity_ineligible"
		
		do "${mydofiles}3_2_1_models_multimorbidity_eligible"
		
		do "${mydofiles}4_1_1_models_diabcomp_ineligible"
		
		do "${mydofiles}4_2_1_models_diabcomp_eligible"
		
		do "${mydofiles}5_1_1_models_diabsev_ineligible"
		
		do "${mydofiles}5_2_1_models_diabsev_eligible"
		
		do "${mydofiles}6_1_1_models_diabins_ineligible"
		
		do "${mydofiles}6_2_1_models_diabins_eligible"
		
		do "${mydofiles}7_1_1_models_ARI_ineligible"
		
		do "${mydofiles}7_2_1_models_ARI_eligible"
		
		do "${mydofiles}8_1_1_models_hosp_ineligible"
		
		do "${mydofiles}8_2_1_models_hosp_eligible"
	}

	
	clear
	
}
