// Cleaning
//updated by shivangee.acharya@ifmr.ac.in

// Load data
// destringed data
*use "$intermediate/destringed_data_$date.dta", replace

// not destringed
use "$intermediate/merged_hh_$date.dta", replace

*------------------------------------------------------------------------------*		
* Time and Dates	  								 		   																			   *
*------------------------------------------------------------------------------*
* Rename duration variables


* Destring 
foreach var of varlist *duration* *_start *_end* {
	destring `var', replace
}

* Duration is in seconds--> now in minutes
foreach var of varlist *duration* {
	replace `var'=minutes(`var'*1000)
}

* Survey date 
foreach var in survey_date{
	cap rename `var' `var'_old 
	cap gen `var'=date(`var'_old, "YMD", 2050), after(`var'_old) 
	label var `var' "`:var label `var'_old'"
	format `var' %td
}


// Start time and endtime
foreach var in starttime endtime consent_start{
	cap rename `var' `var'_old
	cap gen double `var' = clock(`var'_old, "MDYhms")
	label var `var' "`:var label `var'_old'"
	format `var' %tC
}

bys survey_date: egen earliest_start_time_bydate = min(starttime)
bys survey_date: egen latest_start_time_bydate = max(starttime)
bys survey_date: egen earliest_end_time_bydate = min(endtime)
bys survey_date: egen latest_end_time_bydate = max(endtime)

bys survey_date surveyor_name: egen earliest_start_time_bydatesurv = min(starttime)
bys survey_date surveyor_name: egen latest_start_time_bydatesurv = max(starttime)
bys survey_date surveyor_name: egen earliest_end_time_bydatesurv = min(endtime)
bys survey_date surveyor_name: egen latest_end_time_bydatesurv = max(endtime)


foreach var of varlist earliest_* latest_*{
	format `var' %tC
}


gen starttime_without_date = substr(starttime_old, 13,.)
gen start_time = clock(starttime_without_date, "hms")
gen hour_starttime = hh(start_time)

gen endtime_without_date = substr(endtime_old, 13,.)
gen end_time = clock(endtime_without_date, "hms")
gen hour_endtime = hh(end_time)
 
// Surveyor level attempts everyday


bys surveyor survey_date: egen attempts_surv = count(key) 
bys surveyor survey_date: egen attempts_surv_comp = count(key) if survey_status_calc3 == 1
foreach var of varlist *duration{
	bys surveyor survey_date: egen mean_`var' = mean(`var') if !mi(`var')
}



* Hindi variables
drop *hindi*

// Attempts
* Latest attempt
bys id: egen latest_attempt=max(attempt_no)
replace latest_attempt=(latest_attempt==attempt_no)
label var latest_attempt "Latest attempt for this household ID"

* First attempt
bys id: egen first_attempt=min(attempt_no)
replace first_attempt=(first_attempt==attempt_no)
label var first_attempt "First attempt for this household ID"


// Status
gen complete_survey = 0 if incomplete_survey == 1
replace complete_survey = 1 if incomplete_survey == 0
replace complete_survey = . if incomplete_survey == .

//
// replace incomplete_survey = 0 if roster_checkpoint == 1 & gender_attitude_checkpoint == 1 & aspiration_checkpoint == 1 & banking_behaviour_checkpoint == 1 & eng_exp_checkpoint == 1 & save_borrow_lend_checkpoint == 1 & trust_fi_checkpoint  == 1 & hh_decision_checkpoint == 1 & mobility_checkpoint == 1



// replace incomplete_survey = 1 if !(roster_checkpoint == 1 & gender_attitude_checkpoint == 1 & aspiration_checkpoint == 1 & banking_behaviour_checkpoint == 1 & eng_exp_checkpoint == 1 & save_borrow_lend_checkpoint == 1 & trust_fi_checkpoint  == 1 & hh_decision_checkpoint == 1 & mobility_checkpoint == 1)


gen survey_status = .
replace survey_status = 2 if survey_status_calc2 == 1 // Revisit after male listing
replace survey_status = 3 if survey_status_calc4 == 1 // Appointment
replace survey_status = 4 if survey_status_calc5 == 1 // Refuse
replace survey_status = 5 if survey_status_calc6 == 1 // Migrated
replace survey_status = 6 if survey_status_calc7 == 1 // Dead/Unwell
replace survey_status = 7 if survey_status_calc8 == 1 // House not found
replace survey_status = 8 if survey_status_calc9 == 1 // ineligible
replace survey_status = 9 if survey_status_calc10 == 1 // House locked
replace survey_status = 10 if survey_status_calc11 == 1 // Household appointment
replace survey_status = 11 if survey_status_calc12 == 1 // Household Status, other
replace survey_status = 12 if survey_status_calc13 == 1 // Respondent Status, other
replace survey_status = 1 if survey_status_calc3 == 1 // Complete


lab define survey_status 1 "Complete" 2 "Revisit after male listing" 3 "Appointment" 4 "Refuse" 5 "Migrated" 6 "Dead/Unwell" 7 "House not found" 8 "Ineligible" 9 "House locked" 10 "Household Appointment" 11 "Other" 12 "Other"
label val survey_status survey_status

// Add value labels for survey_status

// but the issue is that they are not mutually exclusive

gen savings_12_month_new = savings_12_month
replace savings_12_month_new = 0 if savings_0 == 1

*keep if survey_date< 23365

bys surveyor_name survey_date: egen num_att_daily = count(key)
lab var num_att_daily "Number of attempts per day (surveyor level)"
bys surveyor_name survey_date: egen num_comp_daily = total(complete_survey)

*replace num_comp_daily = 0 if num_comp_daily==. & num_att_daily>0
*replace num_comp_daily = . if num_att_daily ==. & num_att_daily==0
lab var num_comp_daily "Number of complete surveys per day (surveyor level)"


foreach var in bsline_1 cf_s1 cf_s2 cf_s3 cf_s4 cf_c1 cf_c2{
	local lbl : var lab `var'
	forval i = 1/3{
		gen `var'_`i' = (`var'==`i')
		replace `var'_`i' = . if `var'==.
		label variable `var'_`i' "`i' `lbl'"
	}
}

// Turning select one variables into dummies
foreach var of varlist _all{
	if "``var'[CTO_type]''" == "select_one"{
		tab `var', gen(`var')
	}
}

* Change numeric missing codes into proper missings
mvdecode *, mv(-97 = .o \ -98 = .w \ -99 = .k \-95=.n)

* Mop up string variables with missing codes
foreach var of varlist *{
	cap confirm string var `var'
	if _rc == 0 {	
		replace `var' = "Others" if `var' == "-97"
        replace `var' = "Don't want to answer" if `var' == "-98"
        replace `var' = "Don't know" if `var' == "-99"
    }
}

foreach var of varlist *{
	cap confirm numeric var `var'
	if _rc == 0 {	
		replace `var' = .o if `var' == -97
        replace `var' = .w if `var' == -98
        replace `var' = .k if `var' == -99
    }
}


// Male or female surveys separate status codes. 

// Six days
// rename resp_name_f resp_name_f_old
// rename father_husb_name father_husb_name_old



tempfile cleandata
save `cleandata'


// merge using target_id ieic_hhid
import delimited using "$raw/main_prefill_2024-02-27.csv", clear bindquote(strict)
rename uhhid ieic_hh_id
tempfile prefill
save `prefill'

use `cleandata'
merge m:1 ieic_hh_id gp_id using `prefill', keepusing(resp_name_f father_husb_name gp)
keep if _merge==3
drop _merge



