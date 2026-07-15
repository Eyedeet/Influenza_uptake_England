
****************************************************************************
* Name: 		1_8_define_followup offset term
* Date created: 08/12/2025
*  
* Description:   Generate a variable that calcutes total follow up time per individual and generates a log of this time to use as an offset in models
*  
* 
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 10/02/2026
****************************************************************************

*****************************************************************************

gen end_fu_feb = end_fu

replace end_fu_feb = d(28feb${end_year}) if end_fu_feb> d(28feb${end_year}) & end_fu_feb!=.

format end_fu_feb %d
		
* Generate binary variable for eligibility ( 0 for those who weren't followed up until the end of the flu season)

gen followup_time = . 

replace followup_time = vac_date - start_fu if vac_status == 1

replace followup_time = end_fu_feb - start_fu if followup_time == .

replace followup_time = 1 if followup_time == 0 & vac_status == 1

gen lntime = ln(followup_time)
		

