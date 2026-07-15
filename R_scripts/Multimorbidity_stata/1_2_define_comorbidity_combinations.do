
****************************************************************************
* Name: 		1_2_define_cormobidity_combinations 
* Date created: 17/09/2025
*  
* Description:   Generate a variable that defines comorbidity combinations
*  
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 23/09/2025
****************************************************************************

*****************************************************************************

* Generate a string variable which takes on the name of the underlying condition if it is present in an individual
foreach var of varlist diabetes heart liver lung kidney asplenia cns asthma immuno_sup {
	
di "`var'"
gen `var'_str = ""
replace `var'_str = "`var'"	if `var'==2
	
}

* Shorten the string to the first three characters of the underlying condition
 foreach var of varlist diabetes heart liver lung kidney asplenia cns asthma immuno_sup {
	

replace `var'_str = substr(`var'_str, 1, 3)
	
}

* Generate a varibale which gives the combinations of comorbidities for each individual
gen morb_comb = diabetes_str + "." + heart_str + "." + liver_str + "." + lung_str + "." + kidney_str + "." + asplenia_str + "." + cns_str + "." + asthma_str + "." + immuno_sup_str


* Tabulate this new variable
tab morb_comb

tab morb_comb if morb_count==1
tab morb_comb if morb_count==2
tab morb_comb if morb_count==3
tab morb_comb if morb_count==4
tab morb_comb if morb_count==5
tab morb_comb if morb_count==6
tab morb_comb if morb_count==7
tab morb_comb if morb_count==8
tab morb_comb if morb_count==9

* Drop the string variables that were generated to reduce file size
drop diabetes_str heart_str liver_str lung_str kidney_str asplenia_str cns_str asthma_str immuno_sup_str

