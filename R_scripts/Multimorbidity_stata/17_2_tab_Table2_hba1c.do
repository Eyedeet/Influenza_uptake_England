****************************************************************************
* Name: 		17_2_tab_Table2_hba1c
* Date created: 26/06/2026
*  
* Description:   Tabulate clinical variables vs hba1c testing and export to excel spreadsheet (for individuals with diabetes)
*  
* Notes:  This do file is called by a master do file (00_master7_Table_hba1c)
*
* Last updated: 26/06/2026
*****************************************************************************

*****************************************************************************


*** Table 2: Multi-morbidity by vaccination status

** Column and row names
putexcel set "${myresults}Tables_hba1c.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


putexcel B2 = ("Total") 
putexcel D2 = ("Tested") 
putexcel F2 = ("Unknown") 
putexcel A3 = ("Characteristics") 
putexcel B3 = ("N") 
putexcel C3 = ("%") 
putexcel D3 = ("n") 
putexcel E3 = ("%") 
putexcel F3 = ("n") 
putexcel G3 = ("%") 
putexcel A4 = ("All") 

putexcel A5 =("Diabetes")
putexcel A6 =("No")
putexcel A7 =("Yes")

putexcel A8 =("Heart")
putexcel A9 =("No")
putexcel A10 =("Yes")


putexcel A11 =("Liver")
putexcel A12 =("No")
putexcel A13 =("Yes")


putexcel A14 =("Lung")
putexcel A15 =("No")
putexcel A16 =("Yes")


putexcel A17 =("Kidney")
putexcel A18 =("No")
putexcel A19 =("Yes")

putexcel A20 =("Asplenia")
putexcel A21 =("No")
putexcel A22 =("Yes")

putexcel A23 =("Central nervous system")
putexcel A24 =("No")
putexcel A25 =("Yes")

putexcel A26 =("Asthma")
putexcel A27 =("No")
putexcel A28 =("Yes")

putexcel A29 =("Immunosuppressed")
putexcel A30 =("No")
putexcel A31 =("Yes")

putexcel A32 =("Diabetes complication (binary)")
putexcel A33 =("No")
putexcel A34 =("Yes")

putexcel A35 =("Diabetes severity (HbA1c)")
putexcel A36 =("Good (<7)")
putexcel A37 =("Moderate (7-10)")
putexcel A38 =("Bad (10)")
putexcel A39 =("Ambiguous")
putexcel A40 =("Unknown")

putexcel A41 =("Diabetes complication (count)")
putexcel A42 =("None")
putexcel A43 =("One")
putexcel A44 =("Two")
putexcel A45 =("Three")

putexcel A46 =("Diabetes complication (Insulin use)")
putexcel A47 =("No")
putexcel A48 =("Yes")

putexcel A49 =("Severe Obesity")
putexcel A50 =("No")
putexcel A51 =("Yes")



putexcel save


* Tabulation totals and percentages
putexcel set "${myresults}Tables_hba1c.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tabulate hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 
matrix list mymat

putexcel B4 = matrix(r(N)), nformat("#,##0")
putexcel D4 = matrix(mymat[1,1]), nformat("#,##0")
putexcel F4 = matrix(mymat[2,1]), nformat("#,##0")

putexcel E4 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel G4 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B6 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B7 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C6 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C7 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab heart if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B9 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B10 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C9 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C10 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab liver if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B12 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B13 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C12 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C13 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab lung if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B15 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B16 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C15 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C16 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab kidney if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B18 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B19 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C18 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C19 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asplenia if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B21 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B22 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C21 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C22 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab cns if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B24 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B25 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C24 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C25 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab asthma if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B27 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B28 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C27 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C28 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab immuno_sup if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B30 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B31 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C30 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C31 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_comp if gender<3 & diabetes==2 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B33 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B34 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C33 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C34 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

tab diabetes_hba1c if gender<3 & diabetes==2 & followup_time!=0 & diabetes==2, m matcell(mymat)

putexcel B36 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B37 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B38 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B39 = matrix(mymat[4,1]), nformat("#,##0")
putexcel B40 = matrix(mymat[5,1]), nformat("#,##0")

putexcel C36 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C37 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C38 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C39 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")
putexcel C40 = matrix(mymat[5,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_count if gender<3 & diabetes==2 & followup_time!=0 & diabetes==2, m matcell(mymat)

putexcel B42 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B43 = matrix(mymat[2,1]), nformat("#,##0")
putexcel B44 = matrix(mymat[3,1]), nformat("#,##0")
putexcel B45 = matrix(mymat[4,1]), nformat("#,##0")

putexcel C42 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C43 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")
putexcel C44 = matrix(mymat[3,1]/r(N)*100), nformat("#,##0.0")
putexcel C45 = matrix(mymat[4,1]/r(N)*100), nformat("#,##0.0")


tab diabetes_ins if gender<3 & diabetes==2 & t2==1 & followup_time!=0 & diabetes==2, m matcell(mymat)

putexcel B47 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B48 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C47 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C48 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")


tab sev_obesity if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) 

putexcel B50 = matrix(mymat[1,1]), nformat("#,##0")
putexcel B51 = matrix(mymat[2,1]), nformat("#,##0")

putexcel C50 = matrix(mymat[1,1]/r(N)*100), nformat("#,##0.0")
putexcel C51 = matrix(mymat[2,1]/r(N)*100), nformat("#,##0.0")

putexcel save


* Cross-tabulation totals 
putexcel set "${myresults}Tables_hba1c.xlsx", sheet(Table2_$my_year) modify /* Saves results to Excel spreadsheet */


tab diabetes hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D6 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F6 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D7 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F7 = matrix(mymat[2,2]), nformat("#,##0") 

 
tab heart hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D9 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F9 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D10 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F10 = matrix(mymat[2,2]), nformat("#,##0") 


tab liver hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D12 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F12 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D13 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F13 = matrix(mymat[2,2]), nformat("#,##0") 


tab lung hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D15 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F15 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D16 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F16 = matrix(mymat[2,2]), nformat("#,##0") 


tab kidney hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D18 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F18 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D19 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F19 = matrix(mymat[2,2]), nformat("#,##0") 


tab asplenia hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D21 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F21 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D22 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F22 = matrix(mymat[2,2]), nformat("#,##0") 


tab cns hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D24 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F24 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D25 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F25 = matrix(mymat[2,2]), nformat("#,##0") 


tab asthma hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D27 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F27 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D28 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F28 = matrix(mymat[2,2]), nformat("#,##0") 


tab immuno_sup hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D30 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F30 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D31 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F31 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_comp hba1c if gender<3 & diabetes==2 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel D33 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F33 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D34 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F34 = matrix(mymat[2,2]), nformat("#,##0")


tab diabetes_hba1c hba1c if gender<3 & diabetes==2 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel D36 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F36 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D37 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F37 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D38 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F38 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D39 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F39 = matrix(mymat[4,2]), nformat("#,##0") 

putexcel D40 = matrix(mymat[5,1]), nformat("#,##0")  
putexcel F40 = matrix(mymat[5,2]), nformat("#,##0") 



tab diabetes_count hba1c if gender<3 & diabetes==2 & followup_time!=0, m matcell(mymat) matrow(names)

putexcel D42 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F42 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D43 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F43 = matrix(mymat[2,2]), nformat("#,##0") 

putexcel D44 = matrix(mymat[3,1]), nformat("#,##0")  
putexcel F44 = matrix(mymat[3,2]), nformat("#,##0") 

putexcel D45 = matrix(mymat[4,1]), nformat("#,##0")  
putexcel F45 = matrix(mymat[4,2]), nformat("#,##0") 


tab diabetes_ins hba1c if gender<3 & diabetes==2 & t2==1 & followup_time!=0, m matcell(mymat)

putexcel D47 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F47 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D48 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F48 = matrix(mymat[2,2]), nformat("#,##0") 


tab sev_obesity hba1c if gender<3 & followup_time!=0 & diabetes==2, m matcell(mymat) matrow(names)

putexcel D50 = matrix(mymat[1,1]), nformat("#,##0")  
putexcel F50 = matrix(mymat[1,2]), nformat("#,##0") 

putexcel D51 = matrix(mymat[2,1]), nformat("#,##0")  
putexcel F51 = matrix(mymat[2,2]), nformat("#,##0")


putexcel save


