********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  July 29,  2024
*       THIS VERSION   August 5,  2024
*       LAST RUN       -

*       AUTHOR         Harnoor Kaur
*       Updated        Shivangee Acharya

********************************************************************************
**#                          PLAN OF THE PROCEDURE                         ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Cleaning pt 2 - Manual changes (mostly by field team)
****                                                    
****  NOTES: This saves the manually cleaned data & then it saves a 6 day ///
manually cleaned version. Run 01_import, 02_repeatgroups_addmeta, ///
03_hfc_cleaning before this file. This continues to edit the same dataset as in ///
03_hfc_cleaning   		  
****————————————————————————————————————————————————————————————————————————****
********************************************************************************
use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
replace surv_complete=1 if key== "uuid:8bd45a4d-6016-4d2f-8ffe-be0387aeed63"
replace surv_complete=1 if key== "uuid:00187126-4537-4564-8548-35aa0d36a985"

replace surv_complete =1 if inlist(key, "uuid:e363386d-f7bd-4de3-9756-9d3d6d906729",  /// 
"uuid:eeb323b4-4c95-4ab6-ad3d-c4e6850a6507")

drop if hhid== "10880701020"

save, replace


********************************************************************************
***								END OF CODE									 ***
********************************************************************************

