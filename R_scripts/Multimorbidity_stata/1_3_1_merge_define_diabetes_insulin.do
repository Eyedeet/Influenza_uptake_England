****************************************************************************
* Name: 		1_3_1_merge_define_diabetes insulin
* Date created: 16/10/2025
*  
* Description:   Merges data on diabetes type and defines diabetes severity based on insulin prescription for type II diabetics only
*  
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 16/10/2025
*****************************************************************************

*****************************************************************************

*** Drop the variables if they already exist in the data
capture drop diabetes_ins

capture drop t1
capture drop t2
capture drop insulin


*** Merge insulin data

merge 1:1 patid using "${mydata}Insulin_use_${my_year}.dta", keepusing(t1 t2 insulin)

drop if _merge==2

drop _merge


*** Define diabetes severity (insulin)

gen diabetes_ins=.

replace diabetes_ins = 0 if diabetes==2 & t2==1 & insulin==.     /* Type 2 diabetic no insulin */
replace diabetes_ins = 1 if diabetes==2 & t2==1 & insulin==1    /*  Type 2 diabetic using insulin */

label values diabetes_ins clbl 

label variable diabetes_ins "Using insulin (Type II diabetes)"

tab diabetes_ins



