use "$clean/cleaned_hh_manual_$date.dta", clear
//use "$clean/cleaned_hh_manual_2024-01-16", replace
// Productivity and surveyor level report

// Attempts
sort survey_date

// date string
gen s_survey_date = string(survey_date, "%tdDDmonCCYY")


// num of surveys done daily
egen n_surveys_daily = count(key), by (survey_date)

gen daily_surv = .
set trace on
levelsof survey_date, loc(sdate)

foreach s of loc sdate {
	levelsof surveyor if survey_date == `s', loc(surv)
	loc tot: word count `surv'
	replace daily_surv = `tot' if survey_date == `s'
	}
	

// num of surveys done by a surveyor each day
egen n_surveys_daily_surv = count(key), by (survey_date surveyor)

// max num of surveys each day
egen max_n_surveys_daily_surv = max(n_surveys_daily_surv), by (survey_date)
egen min_n_surveys_daily_surv = min(n_surveys_daily_surv), by (survey_date)

// average number of s


// Duration
foreach var of varlist *duration*{
	
	qui summ `var'
	local mean_dur = r(mean)
	
	local title: var label `var'
	local title_text "`title' Overall, By Surveyor"
	
	graph box `var', ///
	over(surveyor_name, lab(labsize(small) angle(90))) ///
	title("`title_text'") ///
	graphregion(m(l+2 r+5)) ///
	scheme(white_tableau) yline(`mean_dur')
	
	local filename "`var'_overall_step1.png"
	gr export "${figures}/`filename'", replace
}
// Num of surveys per ward id by surveyor table
preserve
keep if latest_attempt == 1
egen n_surveys_ward = count(key), by(ward_id surveyor_name)
graph bar (mean) n_surveys_ward, over(surveyor, lab(labsize(small) angle(90))) ///
	title("Average Number of Surveys Per Ward by Surveyor (latest attempt only)") ///
	graphregion(m(l+2 r+5)) ///
	scheme(white_tableau) yline(4)

	gr export "$figures/ward_id.png", replace
 

// buffer vs replacement sample
quietly: summarize main_sample
local mean_ms = r(mean) 

graph bar (mean) main_sample, over(surveyor_name, lab(labsize(small) angle(90))) ///
	title("Proportion of surveys in main sample by Surveyor") ///
	graphregion(m(l+2 r+5)) ///
	scheme(white_tableau) yline(`mean_ms')
	
	gr export "$figures/main_sample.png", replace
	
quietly: summarize main_sample
local mean_ms = r(mean) 

graph bar (mean) main_sample, over(supervisor_name, lab(labsize(small) angle(90))) ///
	title("Proportion of surveys in main sample by Surveyor") ///
	graphregion(m(l+2 r+5)) ///
	scheme(white_tableau) yline(`mean_ms')
	
	gr export "$figures/main_sample_super.png", replace
restore

graph bar (sum) revisit, over(surveyor_name, lab(labsize(small) angle(90)))	///
	title("Number of Revisits by Surveyor") ///
	graphregion(m(l+2 r+5)) ///
	scheme(white_tableau)
	
	gr export "$figures/revisits.png", replace
	
histogram resp_f_age, width(1) scheme(white_tableau) title("Female Respondent Age") graphregion(m(l+2 r+5)) 
gr export "$figures/fem_age.png", replace

hist resp_age if resp_sex==1, width(1) scheme(white_tableau) title("Age of Male Respodents")
gr export "$figures/male_age.png", replace



// consented
* Mean by Date - Step 1
graph bar (mean) consent_main, ///
 over(s_survey_date,lab(labsize(small) angle(90))) ///
 title("Mean consented: daily") ///
 graphregion(m(l+2 r+5)) ///
 scheme(white_tableau) ///
 legend(rows(1))
gr export "${figures}/consent_overall_step1.png", replace

* Mean by Surveyor - Step 2
graph bar (mean) consent_main, ///
 over(surveyor, sort(1) lab(labsize(small) angle(90))) ///
 title("Mean consented by surveyor, cumulative") ///
 graphregion(m(l+2 r+5)) ///
 scheme(white_tableau) ///
 legend(rows(1))
gr export "${figures}/consent_by_surveyor_step2.png", replace

// Survey Status
// Household Status
preserve
drop if hh_status < 0

graph hbar (count), over(hh_status) legend(off) ///
	graphregion (m(l+2 r+5)) ///
	title("Household Status - Overall") ///
	scheme(white_tableau)
	
	gr export "$figures/hh_status.png", replace

	lab val hh_status
	local lbl: var label hh_status
	graph hbar (count), over(hh_status) by(surveyor_name, title("`lbl' by surveyor")) ///
	legend(off) ///
	graphregion (m(l+2 r+5)) ///
	nolab ///
	scheme(white_tableau)	
	
	gr export "${figures}/hh_status_by_surv.png", replace 
restore




graph hbar (count), over(attempt_status_fem) legend(off) ///
	graphregion (m(l+2 r+5)) ///
	title("Female Status - Overall") ///
	scheme(white_tableau)
	
	gr export "$figures/attempt_status_fem.png", replace

	lab val attempt_status_fem
	local lbl: var label attempt_status_fem
	graph hbar (count), over(attempt_status_fem) by(surveyor_name, title("`lbl' by surveyor")) ///
	legend(off) ///
	graphregion (m(l+2 r+5)) ///
	nolab ///
	scheme(white_tableau)	
	
	gr export "${figures}/attempt_status_fem_by_surv.png", replace 
	
	
	graph hbar (count), over(attempt_status_male) legend(off) ///
	graphregion (m(l+2 r+5)) ///
	title("Male Status - Overall") ///
	scheme(white_tableau)
	
	gr export "$figures/attempt_status_male.png", replace

	lab val attempt_status_male
	local lbl: var label attempt_status_male
	graph hbar (count), over(attempt_status_male) by(surveyor_name, title("`lbl' by surveyor")) ///
	legend(off) ///
	graphregion (m(l+2 r+5)) ///
	nolab ///
	scheme(white_tableau)	
	
	gr export "${figures}/attempt_status_male_by_surv.png", replace 



// Number of respondents at each check point by surveyor
preserve
keep if latest_attempt == 1
 foreach var in roster_checkpoint gender_attitude_checkpoint aspiration_checkpoint banking_behaviour_checkpoint eng_exp_checkpoint save_borrow_lend_checkpoint trust_fi_checkpoint hh_decision_checkpoint mobility_checkpoint{
	local title "Number of Respondents at `var'"
	local filename "num_respondents_`var'_by_surveyor.png"
	graph bar (mean) `var' , over(surveyor, lab(angle(-30))) title(`title') scheme(white_tableau) 
	gr export "${figures}/`filename'", replace
	
}
restore 



// Conjunctive Fallacy

lab var bsline_1 "Conjunctive Fallacy: Baseline Question"
lab var cf_s1 "Conjunctive Fallacy: Gender Savviness - clever"
lab var cf_s2 "Conjunctive Fallacy: Gender Savviness - look up to for financial advice"
lab var cf_s3 "Conjunctive Fallacy: Gender Savviness - often makes mistakes"
lab var cf_s4 "Conjunctive Fallacy: Gender Savviness - Simple/unaware/confused about banking"
lab var cf_c1 "Conjunctive Fallacy: Gender Career - Career/govt job"
lab var cf_c2 "Conjunctive Fallacy: Gender Career - homemaker/family"

foreach var in bsline_1 cf_s1 cf_s2 cf_s3 cf_s4 cf_c1 cf_c2{
	lab val `var'
	local lbl: var label `var'
	graph bar (percent), over(`var') by(surveyor_name, title("`lbl' by surveyor") note("1 = no gender, 2 = male, 3 = female")) ///
	legend(off) ///
	graphregion (m(l+2 r+5)) ///
	scheme(white_tableau)	///
	
	gr export "${figures}/cjf_`var'_surv.png", replace
}



foreach var in bsline_1 cf_s1 cf_s2 cf_s3 cf_s4 cf_c1 cf_c2 {
	local lbl: var label `var'
	
	graph bar (percent), over(`var') title("`lbl'") note("1 = no gender, 2 = male, 3 = female")  ///
	legend(off) ///
	graphregion (m(l+2 r+5)) ///
	scheme(white_tableau)
	
	gr export "${figures}/cjf_`var'.png", replace
}
