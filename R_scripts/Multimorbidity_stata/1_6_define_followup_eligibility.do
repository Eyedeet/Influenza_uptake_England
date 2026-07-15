
****************************************************************************
* Name: 		1_6_define_followup eligibility
* Date created: 25/09/2025
*  
* Description:   Generate a variable that defines study inclusion eligibility for those who have complete season follow-up
*  (At least until 28 February in the next year e.g., for 2020/21 season up to 28 February 2021)
* 
* Notes:  This do file is called by a master do file (00_master1_ define variables)
*
* Last updated: 25/11/2025
****************************************************************************

*****************************************************************************
	
* Generate binary variable for eligibility ( 0 for those who weren't followed up until the end of the flu season)

gen full_followup = 0 

replace full_followup = 1 if end_fu>=d(28feb${end_year})

		
