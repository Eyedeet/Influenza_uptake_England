****************************************************************************
* Name: 		1_3_define_diabetes severity
* Date created: 23/09/2025
*  
* Description:   Generate a variable that defines diabetes severity
*  
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 23/09/2025
*****************************************************************************

*****************************************************************************

*** Drop the variables if they already exist in the data
capture drop diabetes_hba1c
capture drop diabetes_comp
capture drop diabetes_count
capture drop retinopathy_new



*** Define diabetes severity (HbA1c)

gen diabetes_hba1c=.

replace diabetes_hba1c = 0 if diabetes==2 & final_hba1c=="good" 
replace diabetes_hba1c = 1 if diabetes==2 & final_hba1c=="borderline"
replace diabetes_hba1c = 2 if diabetes==2 & final_hba1c=="high"
replace diabetes_hba1c = 3 if diabetes==2 & final_hba1c=="ambiguous" 
replace diabetes_hba1c = 4 if diabetes==2 & final_hba1c=="" 


label define dhlbl 0 "Good(<7)" 1 "Moderate (7-10)" 2 "Bad (>10)" 3 "Ambiguous" 4 "Unknown"

label values diabetes_hba1c dhlbl

label variable diabetes_hba1c "Diabetes severity (HbA1c)"

tab diabetes_hba1c


*** Define diabetes severity (other complications)

gen diabetes_comp=.

replace diabetes_comp = 0 if diabetes==2 & retinopathy==1 & neuropathy==0     /* Neither */
replace diabetes_comp = 1 if diabetes==2 & (retinopathy==2 | neuropathy==1 | kidney_new==1)   /* One or more */

label values diabetes_comp clbl 

label variable diabetes_comp "Diabetes complications (binary)"

tab diabetes_comp


*** Define other diabetes complications as a count

gen retinopathy_new = retinopathy - 1

tab retinopathy retinopathy_new

gen diabetes_count = .

replace diabetes_count = retinopathy_new + neuropathy + kidney_new if diabetes==2

label variable diabetes_count "Diabetes complications (count)"

tab diabetes_count diabetes, m


