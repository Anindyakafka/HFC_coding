// logic

use "$clean/sixday_cleaned_hh_manual_$date.dta", replace

// Set up date for the past 6 days


rename asp_daughter_work_ingp_govt_job asp_dgh_work_ingpgovtjob
rename asp_daughter_work_outgp_govt_job asp_dgh_work_outgpgovtjob
rename asp_daughter_work_outgp_fin_opp asp_dgh_work_outgpfinopp
rename asp_daughter_work_ingp_priv_job asp_dgh_work_ingpprivjob
rename asp_daughter_work_outgp_priv_job asp_dgh_work_outgpprivjob
rename asp_daughter_work_outgp_own_biz asp_dgh_work_outgpbiz
rename asp_daughter_work_agric_own_land asp_dgh_work_agricownl
rename asp_daughter_wk_outgp_agric_oth asp_dgh_work_outgpagricothl
rename asp_daughter_work_ingp_agric_oth asp_dgh_work_ingpagricothl
rename mean_banking_behaviour_duration mean_bank_beh_duration




foreach var of varlist _all{
	cap gen e_`var' = ""
}

quietly describe, varlist
local vars `r(varlist)'
cap local omit devicephonenum m_index_1 m_index_2 m_index_3 m_index_4 m_index_5 m_index_6 m_index_7 m_index_8 m_index_9 m_index_10 m_index_11 m_index_12 eligible_male_index index_1_1 index_1_2 index_1_3 index_1_4 index_1_5 index_1_6 index_1_7 index_1_8 index_1_9 index_1_10 index_1_11 index_1_12 index_1_13 index_1_14 index_1_15 index_1_16 index_1_17 index_1_18 index_1_19 index_1_20 test_index_1 hhros_index_1 test_index_2 hhros_index_2 test_index_3 hhros_index_3 test_index_4 hhros_index_4 test_index_5 hhros_index_5 test_index_6 hhros_index_6 test_index_7 hhros_index_7 test_index_8 hhros_index_8 test_index_9 hhros_index_9 test_index_10 hhros_index_10 test_index_11 hhros_index_11 test_index_12 hhros_index_12 test_index_13 hhros_index_13 test_index_14 hhros_index_14 test_index_15 hhros_index_15 test_index_16 hhros_index_16 test_index_17 hhros_index_17 test_index_18 hhros_index_18 test_index_19 hhros_index_19 test_index_20 hhros_index_20 outlet_know_fi_index deviceid subscriberid simid district_id block_id gp_id ward_id village_id target_id target_id_revisit_push target_id_revisit_pull ieic_hh_id caseid id id2 id_replace id_check ieic_ind_id_list survey_date fem_age_voter treatment rank current_year month curr_block curr_block_label curr_panchayat curr_panchayat_label curr_village curr_village_label curr_village_oth sample_fem_verification supervisor lat_long2latitude lat_long2longitude lat_long2altitude lat_long2accuracy lat_long2_lat lat_long2_lon lat_long2_gps gps_accuracy_min accuracy_1 accuracy_2 revisit male_mem_listing_done hh_status hh_mem_phone_num neighbor_number screen_list_hh_start sample_fem_verification current_fem_no_mem lat_long1latitude lat_long1_lat lat_long1latitude lat_long1longitude lat_long1altitude lat_long1accuracy lat_long1_lat lat_long1_lon lat_long1_gps lat_long2latitude lat_long2longitude lat_long2altitude lat_long2accuracy lat_long2_lat lat_long2_lon lat_long2_gps fem_resp_hh male_mem_consent eligible_male_no enlist_male_resp_hc_status screen_list_hh_end attempt_status_fem attempt_status_male appointment_male_hour appointment_male_hour male_refusal female_refusal phone_num phone_num_confirm phone_num_alt phone_num_alt_confirm consent_start_old consent_main survey_date_num attempts_surv_comp earliest_end_time_bydatesurv earliest_start_time_bydatesurv latest_start_time_bydatesurv earliest_end_time_bydatesurv fem_male_rel hh_mem_relate_to_hhh_1 hh_mem_phone_num hh_mem_name_1 hh_mem_name_2 hh_mem_name_3 hh_mem_name_4 hh_mem_name_5 hh_mem_name_6 hh_mem_name_7 hh_mem_name_8 hh_mem_name_9 hh_mem_name_10 hh_mem_name_11 hh_mem_name_12 hh_mem_name_13 hh_mem_name_14 hh_mem_name_15 hh_mem_name_16 hh_mem_name_17 hh_mem_name_18 hh_mem_name_19 hh_mem_name_20 hh_mem_relate_to_hhh_1 hh_mem_relate_to_hhh_other_1 hh_mem_relate_to_hhh_label_1 hh_mem_sex_1 hh_mem_age_1 hh_mem_edu_1 hh_mem_marital_status_1 hh_mem_relate_to_hhh_2 hh_mem_relate_to_hhh_other_2 hh_mem_relate_to_hhh_label_2 hh_mem_sex_2 hh_mem_age_2 hh_mem_edu_2 hh_mem_marital_status_2 hh_mem_relate_to_hhh_3 hh_mem_relate_to_hhh_other_3 hh_mem_relate_to_hhh_label_3 hh_mem_sex_3 hh_mem_age_3 hh_mem_edu_3 hh_mem_marital_status_3 hh_mem_relate_to_hhh_4 hh_mem_relate_to_hhh_other_4 hh_mem_relate_to_hhh_label_4 hh_mem_sex_4 hh_mem_age_4 hh_mem_edu_4 hh_mem_marital_status_4 hh_mem_relate_to_hhh_5 hh_mem_relate_to_hhh_other_5 hh_mem_relate_to_hhh_label_5 hh_mem_sex_5 hh_mem_age_5 hh_mem_edu_5 hh_mem_marital_status_5 hh_mem_relate_to_hhh_6 hh_mem_relate_to_hhh_other_6 hh_mem_relate_to_hhh_label_6 hh_mem_sex_6 hh_mem_age_6 hh_mem_edu_6 hh_mem_marital_status_6 hh_mem_relate_to_hhh_7 hh_mem_relate_to_hhh_other_7 hh_mem_relate_to_hhh_label_7 hh_mem_sex_7 hh_mem_age_7 hh_mem_edu_7 hh_mem_marital_status_7 hh_mem_relate_to_hhh_8 hh_mem_relate_to_hhh_other_8 hh_mem_relate_to_hhh_label_8 hh_mem_sex_8 hh_mem_age_8 hh_mem_edu_8 hh_mem_marital_status_8 hh_mem_relate_to_hhh_9 hh_mem_relate_to_hhh_other_9 hh_mem_relate_to_hhh_label_9 hh_mem_sex_9 hh_mem_age_9 hh_mem_edu_9 hh_mem_marital_status_9 hh_mem_relate_to_hhh_10 hh_mem_relate_to_hhh_other_10 hh_mem_relate_to_hhh_label_10 hh_mem_sex_10 hh_mem_age_10 hh_mem_edu_10 hh_mem_marital_status_10 hh_mem_relate_to_hhh_11 hh_mem_relate_to_hhh_other_11 hh_mem_relate_to_hhh_label_11 hh_mem_sex_11 hh_mem_age_11 hh_mem_edu_11 hh_mem_marital_status_11 hh_mem_relate_to_hhh_12 hh_mem_relate_to_hhh_other_12 hh_mem_relate_to_hhh_label_12 hh_mem_sex_12 hh_mem_age_12 hh_mem_edu_12 hh_mem_marital_status_12 hh_mem_relate_to_hhh_13 hh_mem_relate_to_hhh_other_13 hh_mem_relate_to_hhh_label_13 hh_mem_sex_13 hh_mem_age_13 hh_mem_edu_13 hh_mem_marital_status_13 hh_mem_relate_to_hhh_14 hh_mem_relate_to_hhh_other_14 hh_mem_relate_to_hhh_label_14 hh_mem_sex_14 hh_mem_age_14 hh_mem_edu_14 hh_mem_marital_status_14 hh_mem_relate_to_hhh_15 hh_mem_relate_to_hhh_other_15 hh_mem_relate_to_hhh_label_15 hh_mem_sex_15 hh_mem_age_15 hh_mem_edu_15 hh_mem_marital_status_15 hh_mem_relate_to_hhh_16 hh_mem_relate_to_hhh_other_16 hh_mem_relate_to_hhh_label_16 hh_mem_sex_16 hh_mem_age_16 hh_mem_edu_16 hh_mem_marital_status_16 hh_mem_relate_to_hhh_17 hh_mem_relate_to_hhh_other_17 hh_mem_relate_to_hhh_label_17 hh_mem_sex_17 hh_mem_age_17 hh_mem_edu_17 hh_mem_marital_status_17 hh_mem_relate_to_hhh_18 hh_mem_relate_to_hhh_other_18 hh_mem_relate_to_hhh_label_18 hh_mem_sex_18 hh_mem_age_18 hh_mem_edu_18 hh_mem_marital_status_18 hh_mem_relate_to_hhh_19 hh_mem_relate_to_hhh_other_19 hh_mem_relate_to_hhh_label_19 hh_mem_sex_19 hh_mem_age_19 hh_mem_edu_19 hh_mem_marital_status_19 hh_mem_relate_to_hhh_20 hh_mem_relate_to_hhh_other_20 hh_mem_relate_to_hhh_label_20 hh_mem_sex_20 hh_mem_age_20 hh_mem_edu_20 hh_mem_marital_status_20 resp_religion dec_festivals_who dec_food_who resp_name_main hh_land_amt account_use_3 formdef_version mean_*duration *_start *_end 
global want : list vars - omit

* Outliers
foreach var of varlist $want{
	cap confirm string var `v' 
	if _rc > 0 { // if numeric
		summarize `var', detail // calculate IQR
		
		local p25 = r(p25)
		local p75 = r(p75)
		local max = r(max)
		local iqr = `p75' - `p25'
		
		local med = r(p50)
		if r(max) != 0{
			if `iqr'!=0{
				// assert that no value is greater than median + 2 times IQR and no value is less than median - 2 times IQR
				cap assert `var' <= (`med' + (3*`iqr')) & `var' >= (`med'-(3*`iqr')) 
				if _rc==9{ // if asserting is false
				replace e_`var' = "outlier" if  (`var' > (`med' + (3*`iqr')) | `var' < (`med'-(3*`iqr'))) & !mi(`var') // record value as error
				}
			}
		}
	}
}

* Negative numbers
foreach var of varlist * {
	cap confirm numeric var `var' 
		if _rc==0 & !regexm("`var'", "lat_") {
			sum `var'
			if r(N)>0{
				cap assert `r(min)'>=0
				if _rc==9{
					replace e_`var'="negative value" if `var'<0
				}
		}
	}
}

* Should not be zero
foreach var of varlist hh_month_avg_inc wage_work_30_* count_tempaway tempaway_remit hh_land_amt outlet_num_* outlet_visit_amt_* outlet_fee_amt_* savings_amt_12 borrow_amt_12 lends_oth_amt work_days_30_* inc_30days_* {
	cap assert `var' > 0
	if _rc == 9{
		replace e_`var' = "equal to zero" if `var' == 0 & !mi(`var')
	}
}

* Reasonable constraints
cap assert asp_marriage > 8 & asp_marriage <= 40
if _rc == 0{
	replace e_asp_marriage = "aspired marriage age is less than 8 or more than 40" if asp_marriage <=8 | asp_marriage >40
}

* No full duplicates
duplicates tag, gen(tag)
cap assert tag==0
if _rc == 9{
	replace e_duplicate = "full duplicate" if tag > 0
}
drop tag

* No duplicates for target_id and attempt_no

duplicates tag target_id attempt_no, gen(tag)
cap assert tag == 0
if _rc == 9{
	replace e_attempt_no = "duplicate in target id and attempt number" if tag > 0
}
drop tag

* Attempt num should be more for later surveys of same target id


* Start time should not be before 7 AM and not after 7 PM
cap assert hour_starttime >=7 & hour_starttime <=19
if _rc == 9{
	replace e_starttime = "surveys starts before 7 AM or after 7 PM" if hour_starttime <7 | hour_starttime >19
}

* End time should not be before 7 AM and not after 7 PM
cap assert hour_endtime >=7 & hour_endtime <=19
if _rc == 9{
	replace e_endtime = "surveys end before 7 AM or after 7 PM" if hour_endtime <7 | hour_endtime >19
}
 
* First preference should not equal "there is no second preference"
foreach var of varlist pref_1_* {
	cap assert `var'!=0
	if _rc==9{
		replace e_pref="first preference is equal to 'no second preference'" if `var'==0 & ~mi(`var')
	}
}

* ID should match ID reenter 
cap assert id==id2
if _rc==9{
	replace e_id_reenter="Id re-enter does not match Id" if id!=id2
}

cap assert incomplete_survey == 0 if roster_checkpoint == 1 & gender_attitude_checkpoint == 1 & aspiration_checkpoint == 1 & banking_behaviour_checkpoint == 1 & eng_exp_checkpoint == 1 & save_borrow_lend_checkpoint == 1 & trust_fi_checkpoint == 1 & hh_decision_checkpoint == 1 & mobility_checkpoint == 1
if _rc==9{
	replace e_incomplete_survey = "incomplete survey wrongly answered" if incomplete_survey != 0 & roster_checkpoint == 1 & gender_attitude_checkpoint == 1 & aspiration_checkpoint == 1 & banking_behaviour_checkpoint == 1 & eng_exp_checkpoint == 1 & save_borrow_lend_checkpoint == 1 & trust_fi_checkpoint == 1 & hh_decision_checkpoint == 1 & mobility_checkpoint == 1
}

forval i=1/11{
	cap assert male_mem_name_`i' == male_change_name_`i'
	if _rc==9{
		replace e_male_mem_name_`i'="male name changed" if male_mem_name_`i' != male_change_name_`i'
	}
}
// Relevance


// Sanity Check


// Protocols
cap assert resp_sex == surveyor_gender
if _rc==9{
	replace e_resp_sex = "respondent gender does not match surveyor gender" if resp_sex != surveyor_gender
}


// Calculate fields



// output
//
foreach var in submissiondate starttime endtime duration survey_date survey_date_old ward_id target_id ieic_hh_id resp_name_f main_sample fem_age_voter father_husb_name supervisor surveyor surveyor_name id id2 attempt_no resp_sex {
	cap confirm numeric var `var' 
		if _rc==0 {
			cap assert `var'!=""
			if _rc==9{
			replace e_`var'="missing" if `var'==""
			}
		}
		if r(N)>0{
			cap assert `var'!=.
			if _rc==9{
			replace e_`var'="missing" if `var'==.
			}	
}
}

// * Negative numbers
// foreach var of varlist * {
// 	cap confirm numeric var `var' 
// 		if _rc==0 & !regexm("`var'", "lat_") {
// 			sum `var'
// 			if r(N)>0{
// 				cap assert `r(min)'>=0
// 				if _rc==9{
// 					gen e_`var'=1 if `var'<0
// 				}
// 		}
// 	}
// }



* Exporting the logical asserts errors 

* gen tempfile
drop e_*id* e_*id e_id*

local i=1 
foreach var of varlist e_*{
	preserve 
	// add var name
	count if !mi(`var')
	if r(N)>0{
		keep if `var' !=""
		local new_var= substr("`var'",3,.)
		gen name_var="`new_var'"
		gen value_var=`new_var'
		gen label_var=`var'
		keep key target_id ieic_hh_id surveyor_name name_var label_var value_var survey_date starttime surveyor_comment
		gsort key
		order key target_id ieic_hh_id surveyor_name name_var label_var value_var survey_date starttime surveyor_comment
	
 
		tempfile csv_err_`i'
		save `csv_err_`i'', replace
	
		local i=1+`i'
	}
	restore 
}

preserve 
local max_csv_files=`i'-1
use `csv_err_1', clear 
forvalues j=2/`max_csv_files'{
	append using `csv_err_`j'', force
	display "`i'"
}

sort survey_date, stable
duplicates drop 
export delimited using "${flag}/sixday_flagged_observations_${date}.csv", quote replace
restore 

foreach var of varlist _all{
	cap gen e_`var' = ""
}

foreach var of varlist _all{
	cap confirm string var `v' 
	if _rc > 0 { // if numeric
		summarize `var', detail
		local variance = r(Var)
		cap assert `variance'!=0
		if _rc==9{
			replace e_`var' = "zero_variance" 
		}
	}
}

keep e_*
duplicates drop
bro


//
//
// local i=1 
// cap ds e_*
// if _rc==111{
// 	display "No vars"
// }
// else{
// foreach var of varlist e_*{
// 	preserve
//	
// 	local new_var= substr("`var'",3,.) 
// 	keep if `var'==1 
// 	gen value_var=`new_var'
//	
// 	cap destring value_var, replace
//	
// 	gen name_var="`new_var'"
// 	gen label_var="`var label `new_var'''"
// 	gen issue="Failed logical assert"
//	
// 	keep key survey_date target_id starttime surveyor label_var name_var value_var
// 	gsort key 
// 	order key survey_date target_id starttime surveyor label_var name_var value_var
//	
// 	tempfile csv_err_`i'
// 	save `csv_err_`i'', replace
//	
// 	local i=1+`i'
// 	restore 	
// 	}
// preserve 
// local max_csv_files=`i'-1

* Really read through the survey - logical inconsistencies - not always building these constraints

* Missing for everybody questions - good to flag

* Missing for everybody in a certain treatment status

* Early question - loaded data

* Protocols

* Appending the tempfiles 
// use `csv_err_1', clear 
// forvalues j=2/`max_csv_files'{
// 	append using `csv_err_`j''
// 	display "`i'"
// }
//
// * Export csv file 
// sort survey_date, stable
// export delimited using "${flag}/flagged_observations_${date}.csv", replace
// restore 
//
// cap drop e_*
// }
