/* 

	File name: 05_manual_changes.do
	Purpose: Do File to keep track of all manual changes of the data in the HH survey data. 
	
	Input: Bank Sakhi Raw/4_Raw Data/Bank_sakhi/endline surveys/survey/02_main/02_inter/hh_survey
	Output: Bank Sakhi Raw/4_Raw Data/Bank_sakhi/endline surveys/survey/02_main/02_inter/hh_survey
	
	Created by: Gariyasi Garg
	Created on: Nov 30, 2023
	
	Updated by: Shivangee Acharya
	
	Update summary:
	 
	
	Replication notes:
	- Run 01_import and 02_repeatgroups_addmeta before this file. 
	
*/


// Manual changes by field team (individual entries): (Shivangee)

//resolving survey statuses
replace incomplete_survey = 0 if key == "uuid:099e10a2-83fb-4f7b-85ae-e8ee734caf2c"
replace incomplete_survey = 0 if key == "uuid:50f39d01-fa3d-461a-9e4e-daf9884261b5"
replace incomplete_survey = 0 if key == "uuid:bf39aae8-0141-4dd5-a820-49a5462cb82c"
replace incomplete_survey = 0 if key == "uuid:c2893945-b136-4c9f-a0e7-7dbe3572fd57"
replace incomplete_survey = 0 if key == "uuid:9ab14a39-d86b-4f7d-9517-61fd656a97fc"
replace incomplete_survey = 0 if key == "uuid:9e3b76ef-e150-430a-9737-d0014cc91a60"
replace incomplete_survey = 0 if key == "uuid:20744e72-01b0-4c94-8630-0afb6c3ae82e"
replace incomplete_survey = 0 if key == "uuid:b6162793-e8cf-4b06-8de0-61593ba0a487"
replace incomplete_survey = 0 if key == "uuid:e5d3fbab-1d10-4728-b734-3b9555bb703d"
replace incomplete_survey = 0 if key == "uuid:8a550b56-53e3-423a-a4b5-dd1d521caed2"
replace incomplete_survey = 1 if key == "uuid:75c21761-d18b-4181-a294-59a1ad259beb"
replace incomplete_survey = 1 if key == "uuid:e94fe5e7-c9dc-4f4b-a4fc-1005165fa363"
replace incomplete_survey = 1 if key == "uuid:25672c2b-b6f0-46bf-95ab-5ac1a2592570"
replace incomplete_survey = 0 if key == "uuid:8f8896ec-5264-4d53-a8df-56c5a2b22051"
replace incomplete_survey = 1 if key == "uuid:d341073a-1120-4bfd-9991-b5224b5459bf"
replace incomplete_survey = 0 if key == "uuid:9666f621-2218-4187-bfec-bc4211044834"

replace survey_status_calc3 = 1 if key == "uuid:099e10a2-83fb-4f7b-85ae-e8ee734caf2c"
replace survey_status_calc3 = 1 if key == "uuid:50f39d01-fa3d-461a-9e4e-daf9884261b5"
replace survey_status_calc3 = 1 if key == "uuid:bf39aae8-0141-4dd5-a820-49a5462cb82c"
replace survey_status_calc3 = 1 if key == "uuid:c2893945-b136-4c9f-a0e7-7dbe3572fd57"
replace survey_status_calc3 = 1 if key == "uuid:9ab14a39-d86b-4f7d-9517-61fd656a97fc"
replace survey_status_calc3 = 1 if key == "uuid:9e3b76ef-e150-430a-9737-d0014cc91a60"
replace survey_status_calc3 = 1 if key == "uuid:20744e72-01b0-4c94-8630-0afb6c3ae82e"
replace survey_status_calc3 = 1 if key == "uuid:b6162793-e8cf-4b06-8de0-61593ba0a487"
replace survey_status_calc3 = 1 if key == "uuid:e5d3fbab-1d10-4728-b734-3b9555bb703d"
replace survey_status_calc3 = 1 if key == "uuid:8a550b56-53e3-423a-a4b5-dd1d521caed2"
replace survey_status_calc3 = 0 if key == "uuid:75c21761-d18b-4181-a294-59a1ad259beb"
replace survey_status_calc3 = 0 if key == "uuid:e94fe5e7-c9dc-4f4b-a4fc-1005165fa363"
replace survey_status_calc3 = 0 if key == "uuid:25672c2b-b6f0-46bf-95ab-5ac1a2592570"
replace survey_status_calc3 = 1 if key == "uuid:8f8896ec-5264-4d53-a8df-56c5a2b22051"
replace survey_status_calc3 = 0 if key == "uuid:d341073a-1120-4bfd-9991-b5224b5459bf"
replace survey_status_calc3 = 1 if key == "uuid:9666f621-2218-4187-bfec-bc4211044834"



// these submission need to be dropped as the supervisor made the team
//to do wrong submissiions

drop if inlist(key, "uuid:8810a575-851c-4678-93c9-a8392360621b", ///
"uuid:17ba7db9-c4a3-4cb4-a7de-6f529295907f", "uuid:1b180aa2-22dd-4918-a821-026be82cd7dd")

//1st feb, ID 16190269 1st attempt house not found, but it was found on the second day in the GP 
//so we are removing the HNF status

drop if inlist(key, "uuid:1e39bb22-5106-4bb2-93cd-32e46cd0a58e", ///
"uuid:85cf34cb-e7b4-4490-a186-ec37bf5b0d3e")


// Manual changes by field team (variable level changes): (shivangee)

foreach uid in uuid:83614ff3-1aad-41c3-9ecd-afde8d087f47 uuid:4d78d9eb-4810-4871-84f9-243c7c1221b8 uuid:c2893945-b136-4c9f-a0e7-7dbe3572fd57 uuid:ffdedb00-12f4-482e-95d2-3bb272183383 uuid:7dab6920-10f0-4b50-bd86-0afd72316116 uuid:cbcf399f-a189-4c59-8f3b-f5f59c39694c uuid:b3e0335e-a8c3-4949-bce1-39c1eaec03b6{
	replace surveyor = 10 if key == "`uid'"
}

replace surveyor = 10 if surveyor==. & survey_date < 22995

//shivu to update for other trust variables-- DONE
//context-- for the first 2 days of survey surveyors were asked to select 
//"respondent doesnot know this FI type", later changes were made to the form to 
//automate this. now we are changing these values to missing to match the whole dataset


loc trustvars fi_safe_bb fi_safe_csp fi_safe_ftech fi_accnt_details_bb ///
fi_accnt_details_csp fi_accnt_details_ftech fi_info_bb fi_info_csp ///
fi_info_ftech fi_comfo_bb fi_comfo_csp fi_comfo_ftech ///
fi_risk_bb fi_risk_csp fi_risk_ftech fi_treat_bb fi_treat_csp fi_treat_ftech ///
fi_effort_bb fi_effort_csp fi_effort_ftech


foreach var of varlist `trustvars'{
	
	replace `var' = . if `var'==4

}


// update standard hh_katha variable for all surveys-- some 20 surveys are missing

// update the dataset with treatment, ward, rank variables for some IDs(Shivangee)

tempfile main
save `main'

import excel "D:\5_Clean Data\Bank_sakhi\endline surveys\sample\main\survey\hh_survey\endline_sample_appended_prefill_2024_02_22.xls", firstrow case(lower) clear
ren uhhid ieic_hh_id
ren ward_number ward_id
ren treatment_control treatment
destring ieic_hh_id, replace
tempfile pref
save `pref'

use `main'

merge m:1 ieic_hh_id using `pref', replace update keepusing(ward_id rank treatment)

drop if inlist(_merge, 1,2)
drop _merge

// Save
save "$clean/cleaned_hh_manual_$date.dta", replace


// Save six day dataset
gen survey_date_num = survey_date
format survey_date_num %tdCCYY-NN-DD
	

// Set up date for the past 6 days
local todaydate : di %tdDDmonCCYY daily("$S_DATE", "DMY")
local sixday = td(`todaydate') - 7
global sixdaydate = `sixday'

keep if survey_date_num > $sixdaydate


save "$clean/sixday_cleaned_hh_manual_$date.dta", replace
