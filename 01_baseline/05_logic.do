********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  July 29,  2024
*       THIS VERSION   August 13,  2024
*       LAST RUN       -

*       AUTHOR         Harnoor Kaur

********************************************************************************
**#                          PLAN OF THE PROCEDURE                         ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Logic checks & creating flags excel
****                                                    
****  NOTES: This do-file compiles a flags csv file
****   
****————————————————————————————————————————————————————————————————————————****
********************************************************************************

*** Logic checks

**# Flags for surveys with too little duration

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	local today : di %tdCCYY-NN-DD daily("$S_DATE", "DMY")
	*local date = "`today'"
	*display "`date'"
	*global date "`date'"

	summarize survey_date
	local latest = r(max)
	local latest_date = string(`latest', "%td")
	di "`latest_date'"
	global latest_date "`latest_date'"
	di "${latest_date}"

	keep if surv_complete == 1
	keep if duration <= 40
	keep duration surveyor supervisor hhid
	ren duration bl_duration
	gen flag = ""
	replace flag = "Baseline duration too less"
	destring hhid, replace
	tempfile baseline
	save `baseline'
	
	use "${endline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", ///
	clear
	
	keep if surv_complete == 1
	keep if duration <= 20
	keep duration surveyor supervisor hhid
	ren duration el_duration
	gen flag = ""
	replace flag = "Endline duration too less"
	append using `baseline'
	
	 export excel using "${data}/2_Output/data quality monitoring/main/HFCs/Flags/flags_$date.xls", firstrow(variables) replace
	 
	 **# Flags for surveys with all norms agrees or disagrees
	 * Commenting this out
	 
	 /*
	 
	 use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_2024-10-29.dta", clear
	 keep if flag_norm == 1 & surv_complete == 1
	 drop if norm1 == 2
	 keep duration surveyor resp_sex key
	 gen flag = ""
	 replace flag = "All agrees in norms"
	 tempfile agrees
	 save `agrees'
	 
	 use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_2024-10-29.dta", clear
	 keep if flag_norm == 1 & surv_complete == 1
	 drop if norm1 == 1
	 keep duration surveyor resp_sex key
	 gen flag = ""
	 replace flag = "All disagrees in norms"
	 
	 append using `agrees'
	 order key flag duration
	 sort flag duration
	 export excel using "${data}/2_Output/data quality monitoring/main/HFCs/Flags/flags_normsvariation_$date.xls", ///
	 firstrow(variables) replace
	 
	 */

********************************************************************************
***								END OF CODE									 ***
********************************************************************************
	
	
	
	