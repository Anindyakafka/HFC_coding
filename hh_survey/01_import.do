/* 

	File name: 01_import.do
	Purpose: Imports all the latest CSV files and renames them with the current dates and saves them as dta. 
	
	Input: Bank Sakhi Raw/04_Raw Data/Bank_sakhi/endline surveys/survey/02_main/01_raw/hh_survey
	Output: Bank Sakhi Raw/04_Raw Data/Bank_sakhi/endline surveys/survey/02_main/02_inter/hh_survey
	
	Created by: Gariyasi Garg
	Created on: Nov 11, 2023
	
	Update summary:
	- Last updated on 14 Nov by Gariyasi Garg. 
	
	Replication notes:
	
*/

// Main data
import delimited using "$raw/Household Endline_BS_DAI_WIDE_$date.csv", bindquote(strict) clear
save "$intermediate/hh_endline_BS_DAI_WIDE_$date.dta", replace


// Repeat groups
import delimited using "$raw/Household Endline_BS_DAI-hh_available-eligible_hh-available_for_survey-consent-pre_consented_for_survey-consented_for_survey-labour_force-labour_force_roster_$date.csv", bindquote(strict) clear
save "$intermediate/hh_endline_BS_DAI-labour_force_roster_$date.dta", replace

import delimited using "$raw/Household Endline_BS_DAI-hh_available-eligible_hh-available_for_survey-consent-pre_consented_for_survey-consented_for_survey-labour_force-unpaid_work_roster_$date.csv", bindquote(strict) clear
save "$intermediate/hh_endline_BS_DAI-unpaid_work_roster_$date.dta", replace

import delimited using "$raw/Household Endline_BS_DAI-hh_available-eligible_hh-available_for_survey-consent-pre_consented_for_survey-consented_for_survey-mobility_outside-mobility_roster_$date.csv", bindquote(strict) clear
save "$intermediate/hh_endline_BS_DAI-mobility_roster_$date.dta", replace

// Other data
// import delimited using "$raw/ieic_revisit_dataset.csv", bindquote(strict) clear
// save "$intermediate/ieic_revisit_dataset_$date.dta", replace
