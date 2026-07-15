****************************************************************************
* Name: 		1_1_define_comorbidity_categories
* Date created: 17/09/2025
*  
* Description:    
*
*  - Drops duplicates
*  - Defines numeric age categories
*  - Defines multi-morbidity categorical variable
*
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 23/09/2025
****************************************************************************

*****************************************************************************

* Check for and drop any duplicates 
duplicates tag patid, generate(mydups)
br if mydups==1
duplicates drop patid, force

drop mydups


**** Generate numeric age categories
gen age_cat=.
replace age_cat=0 if age_group=="<40" 
replace age_cat=1 if age_group=="40-49"
replace age_cat=2 if age_group=="50-64"
replace age_cat=3 if age_group=="65-69"
replace age_cat=4 if age_group==">=70"

label define aglbl 0 "<40" 1 "40-49" 2 "50-64" 3 "65-69" 4 ">=70"
label values age_cat aglbl
	
	
	
** Generate new variables for each underlying condition where 0 = No and 1 = Yes
label define clbl 0 "No" 1 "Yes"

foreach var of varlist diabetes heart liver lung kidney asplenia cns asthma immuno_sup {
	
di "`var'"
gen `var'_new = `var' - 1	
label values `var'_new clbl
	
}

tab diabetes diabetes_new

*** Generate a variable which counts number of comorbidities
gen morb_count = diabetes_new + heart_new + liver_new + lung_new + kidney_new + asplenia_new + cns_new + asthma_new + immuno_sup_new

label variable morb_count "Multi-morbidity counts"

tab morb_count


*** Generate a categorical variable for multi-morbidity

gen morb_grp =.
replace morb_grp = 0 if morb_count==0
replace morb_grp = 1 if morb_count==1
replace morb_grp = 2 if morb_count==2
replace morb_grp = 3 if morb_count==3
replace morb_grp = 4 if morb_count>=4 & morb_count!=.

label variable morb_grp "Multi-morbidity categories"

** Label values of the multi-morbidity categorical variable

label define mlbl 0 "None" 1 "1 condition" 2 "2 conditions" 3 "3 conditions" 4 "4+ conditions"
label values morb_grp mlbl

tab morb_grp

