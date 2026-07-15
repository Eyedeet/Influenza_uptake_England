
****************************************************************************
* Name: 		1_5_define_age eligibility
* Date created: 25/09/2025
*  
* Description:   Generate a variable that defines flu vaccine age eligibility
*  (In 2020/21 and 2021/22 eligibility was extended to adults aged >=50)
* 
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 25/09/2025
****************************************************************************

*****************************************************************************
	
* Use if statement to define different age eligibility in COVID years
	if $my_year ==2020 | $my_year ==2021 | $my_year ==2022 {
				
		* Generate age eligibility variable during COVID
		gen age_eligible = 0
		replace age_eligible = 1 if age>=50	
	
		label values age_eligible clbl 
		label variable age_eligible "Age eligibility for vaccination"

		tab age_eligible
		
	}
	else {
		* Generate age eligibility variable in non-COVID years
		gen age_eligible = 0
		replace age_eligible = 1 if age>=65


		label values age_eligible clbl 
		label variable age_eligible "Age eligibility for vaccination"

		tab age_eligible
		
	}

