********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  July 29,  2024
*       THIS VERSION   September 28,  2024
*       LAST RUN       September 28, 2024

*       AUTHOR         Harnoor Kaur

********************************************************************************
**#                          PLAN OF THE PROCEDURE                         ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Cleaning data for HFC analysis
****                                                    
**** this might be able to take today's date & keep if suvey was earlier? ///
Can be *keep if survey_date < `date'
**** The cleaning manually continues in 03b_hfc_cleaning_manual     
**** 	B. This also creates indices that we look at in HFC tables		  
****————————————————————————————————————————————————————————————————————————****
********************************************************************************

	*ssc install swindex

********************************************************************************
**#     1. Import reshaped data & drop redundant vars
********************************************************************************

	use "${baseline_temp_pii}/01_Merged/merged_hh_$date.dta", clear
	
* Dropping irrelevant SCTO variables

	drop deviceid devicephonenum device_info username caseid 
	drop month_hindu
	drop formdef_version instancename  
	
********************************************************************************
**#     2. Destring relevant variables
********************************************************************************

	foreach var of varlist *duration* *_start *_end {
		destring `var', replace
	}
	
********************************************************************************
**#     3. Format & create relevant duration variables
********************************************************************************

* Duration is in seconds -> now in minutes
	foreach var of varlist *duration* {
		replace `var' = minutes(`var'*1000)
	}
	
	order duration, after(endtime)
	lab var duration "Duration on SurveyCTO (mins) [end-startime]"

* Formatting survey date
	foreach var in date_30_days date_365_days date_7_days survey_date {
		cap rename `var' `var'_old 
		cap gen `var'=date(`var'_old, "YMD", 2050), after(`var'_old) 
		label var `var' "`:var label `var'_old'"
		format `var' %td
	}
	
* Variable for submission time: sometimes submitted the next day
	gen submission_date = dofc(submissiondate), after(submissiondate)
	format submission_date %tdCCYY-NN-DD
	lab var submission_date "Date submitted"
	
* Section starts, ends, and durations are strings in seconds.
	foreach var of varlist *_start *_end *_duration duration {
		qui destring `var', replace  
	}

* If some durations appear incorrect (negative) 
	foreach var of varlist *duration* {
	  cap replace `var' = . if `var' < 0
	}
	
********************************************************************************
**#     4. Cleaning surveyor names & generating relevant surevyor-level vars
********************************************************************************
	
* Surveyor level attempts everyday

	bys surveyor survey_date: egen surveyday = count(key) 
	bys surveyor survey_date: egen surveyday_comp = count(key) ///
	if surv_complete == 1
	foreach var of varlist *duration{
		bys surveyor survey_date: egen mean_`var' = mean(`var') if !mi(`var')
	}	
	
	bys surveyor: egen attempts_surv = count(key) 
	bys surveyor survey_date: egen attempts_surv_comp = count(key) ///
	if surv_complete == 1
	bysort surveyor: egen completes_surv = total(surv_complete) 
	
	bys survey_date: egen survey_day = count(key)
	lab var survey_day "Survey attempts per day"
	bys survey_date: egen survey_day_comp = count(key) if surv_complete == 1
	lab var survey_day_comp "Survey attempts completed per day" 
	
* Cleaning latest vs first attempts

	* Latest attempt
	bys hhid: egen latest_attempt=max(attempt_no)
	replace latest_attempt=(latest_attempt==attempt_no)
	label var latest_attempt "Latest attempt for this household ID"

	* First attempt
	bys hhid: egen first_attempt=min(attempt_no)
	replace first_attempt=(first_attempt==attempt_no)
	label var first_attempt "First attempt for this household ID"

* Survey status

	*br attempt_status_fem attempt_status_male appointment_together ///
	fem_eligible male_eligible eligible ///
	consent_main surv_complete

	/*
	 la list attempt_status_male attempt_status_fem
attempt_status_male:
         -97 Other, please specify
           1 Available to be surveyed
           2 Appointment
           3 Unwell/Dead
           4 Not available this week (NAW)
           5 Not available during surveyors' working time (NAT)
           6 Refused the survey
           7 House locked
attempt_status_fem:
         -97 Other, please specify
           1 Available to be surveyed
           2 Appointment
           3 Unwell/Dead
           4 Not available this week (NAW)
           5 Not available during surveyors' working time (NAT)
           6 Refused the survey
           7 House locked
*/

	gen survey_status = . 
	replace survey_status = 1 if surv_complete == 1 & lfp_end != .
	// Complete
	replace survey_status = 6 if attempt_status_fem == 3 | ///
	attempt_status_male == 3
	// Respondent(s) unwell/dead
	replace survey_status = 2 if surv_complete != 1 & ///
	appointment_together == 1
	// Appointment
	replace survey_status = 3 if attempt_status_fem == 6 | ///
	attempt_status_male == 6
	// Refused survey
	replace survey_status = 4 if attempt_status_fem == 4 | ///
	attempt_status_fem == 5 | attempt_status_male == 4 | ///
	attempt_status_male == 5 
	// Respondent(s) unavailable this week/during surveyors' working time
	replace survey_status = 5 if attempt_status_fem == 7 | ///
	attempt_status_male == 7
	// House locked
	replace survey_status = 7 if attempt_status_fem == -97 | ///
	attempt_status_male == -97
	// Other reason 
	replace survey_status = 8 if attempt_status_fem == 1 & ///
	attempt_status_male == 1 & fem_eligible == 0 & male_eligible == 1
	// Female ineligible
	replace survey_status = 9 if attempt_status_fem == 1 & ///
	attempt_status_male == 1 & fem_eligible == 1 & male_eligible == 0
	// Male ineligible
	replace survey_status = 10 if attempt_status_fem == 1 & ///
	attempt_status_male == 1 & fem_eligible == 0 & male_eligible == 0
	// Both male & female ineligible
	replace survey_status = 11 if attempt_status_fem == 1 & ///
	attempt_status_male == 1 & fem_eligible == 1 & male_eligible == 1 ///
	& eligible == 0
	// No bank account
	replace survey_status = 12 if attempt_status_fem == 1 & ///
	attempt_status_male == 1 & fem_eligible == 1 & male_eligible == 1 ///
	& eligible == 1 & consent_main == 0
	// Consent denied
	replace survey_status = 13 if surv_complete != 1 & consent_main == 1
	// HH available and eligible, consent granted, but survey incomplete
	replace survey_status = 4 if surv_complete != 1 & ///
	(attempt_status_fem == 2 | attempt_status_male == 2) & ///
	appointment_together == 0 & survey_status == .
	// Needed appointment but appointment_together == 0; have merged with 4

	#delim ;
	lab define survey_status 
	1 "Complete" 
	2 "Appointment"
	3 "Refused survey"
	4 "Respondent(s) unavailable this week/during surveyors' working time"
	5 "House locked"
	6 "Respondent(s) unwell/dead"
	7 "Other (household status)" 
	8 "Female ineligible"
	9 "Male ineligible"
	10 "Both male and female ineligible"
	11 "No bank account"
	12 "Consent denied"
	13 "Household members available, eligible, consented, but survey incomplete";
	#delim cr
	label values survey_status survey_status
	
	bys surveyor survey_date: egen num_att_daily = count(key)
	lab var num_att_daily "Number of attempts per day (surveyor level)"
	gen complete = .
	replace complete = 1 if surv_complete == 1
	bys surveyor_name survey_date: egen num_comp_daily = total(complete)

	replace num_comp_daily = 0 if num_comp_daily == . & num_att_daily > 0
	replace num_comp_daily = . if num_comp_daily == . & num_att_daily == 0
	lab var num_comp_daily "Number of complete surveys per day (surveyor level)"
	
* Questions duration

	* loc varlist *duration
	loc varlist *duration	
    egen questions_duration = rowtotal (`varlist')

********************************************************************************
**#     5. Generating other relevant variables, indices, & other cleaning
********************************************************************************

********************************************************************************
	**# Variable creation
********************************************************************************
	**# 1.	Consent index agg

		* Step 1: Recode variables
		
		gen survey_participate = 0
		replace survey_participate = 2 if consent_main == 0

		gen future_participate = 0
		replace future_participate = 0.5 if ques_followup == 0

		gen audio_record = 0
		replace audio_record = 1 if audio_consent == 0

		* Step 2: Calculate initial index
		
		gen initial_index = survey_participate + future_participate + audio_record

		* Step 3: Calculate outliers for survey_duration by surveyor
		
		egen mean_duration_all = mean(duration)
		egen sd_duration = sd(duration)

		gen duration_outlier = 0
		bysort surveyor: replace duration_outlier = 1 if ///
		abs(duration - mean_duration_all) > 2*sd_duration

		* Step 4: Create final consent_index
		
		gen consent_index_agg = initial_index + duration_outlier

		* Step 5: Calculate average consent_index by surveyor
		bysort surveyor: egen consent_index = mean(consent_index_agg)

		* Step 6: Remove the extra variables
		drop survey_participate future_participate audio_record ///
		initial_index mean_duration sd_duration duration_outlier ///
		consent_index_agg

	**# 2. HLC - constraints on women's work

		foreach var of varlist hlc_yn_* {
			bysort surveyor: egen sd_`var' = sd(`var')
		}
		egen avg_sd_surveyor = rowmean(sd_*)
		drop sd_*
		
	**# 3 Norms index - flag if no variation (1) or if all missings (2)
	
		gen flag_norm = 0
	
		replace flag_norm = 1 if norm1 == 1 & norm2 == 1 & norm3 == 1 ///
		& norm5 == 1 & norm4 == 1
		replace flag_norm = 1 if norm1 == 2 & norm2 == 2 & norm3 == 2 ///
		& norm5 == 2 & norm4 == 2
		replace flag_norm = 1 if norm1 == 3 & norm2 == 3 & norm3 == 3 & ///
		norm5 == 3 & norm4 == 3
		replace flag_norm = 1 if norm1 == -98 & norm2 == -98 & norm3 == -98 & ///
		norm5 == -98 & norm4 == -98
		replace flag_norm = 1 if norm1 == -99 & norm2 == -99 & norm3 == -99 & ///
		norm5 == -99 & norm4 == -99
		replace flag_norm = 2 if norm1 == . & norm2 == . & norm3 == . & ///
		norm5 == . & norm4 == .
		replace flag_norm = . if surv_complete == 0
		
		gen flagged = .
		replace flagged = 1 if flag_norm == 2 | flag_norm == 1
		bysort surveyor: egen flag_norm_count = sum(flagged)	
		*drop flagged
		
		* foreach var of varlist norm1 norm2 norm3 norm4 norm5 norm6
		foreach var of varlist norm1 norm2 norm3 norm4 norm5 {
			bysort surveyor: egen sd_`var' = sd(`var')
		}
		
		egen avg_normsagree_surveyor = rowmean(sd_*)
		drop sd_*
		
		**# norm4 is missing for all rn
	
		forvalues n = 1/5 {
			gen missdkrf_norms_`n' = .
			replace missdkrf_norms_`n' = 0 if (norm`n' != -99 & norm`n' != -98 ///
			& norm`n' != . & surv_complete == 1)
			replace missdkrf_norms_`n' = 1 if (norm`n' == -99 | norm`n' == -98 ///
			| norm`n' == .) & surv_complete == 1
		}
		
		egen msdkrf_norms = rowmean(missdkrf_norms_*)
		bysort surveyor: egen msdkrf_norms_index = mean(msdkrf_norms)
		
	
	**# 4 Mental health
	
	forvalues n = 1/4 {
		
		gen phq4_`n'_recode = phq4_`n'
		replace phq4_`n'_recode = . if (phq4_`n' == -98 | phq4_`n' == -99)
		
		gen mental_health_missing_`n' = 0
		replace mental_health_missing_`n' = 1 if phq4_`n' == . 
		replace mental_health_missing_`n' = . if phq4_`n' == . & ///
		surv_complete != 1
	
		gen mental_health_dkrefuse_`n' = 0
		replace mental_health_dkrefuse_`n' = 1 if (phq4_`n' == -98 | ///
		phq4_`n' == -99)
		replace mental_health_dkrefuse_`n' = . if phq4_`n' == . & ///
		surv_complete != 1
	
	}
	
	egen mental_health_index = rowmean(phq4_*_recode)
	/// this takes care of averaging incase of don't knows/refusals/missings 
	bysort surveyor: egen mental_health_index_svy = mean(mental_health_index)

	egen mental_health_missing = rowmean(mental_health_missing_*)
	bysort surveyor: egen mental_health_missing_index = mean(mental_health_missing)
	/// scale of 0,1,2,3,4 based on how many missing / number of recorded observations out of completed surveys as missings
	
	egen mental_health_dkrefuse = rowmean(mental_health_dkrefuse_*)
	bysort surveyor: egen mental_health_dkrefuse_index = mean(mental_health_dkrefuse)
	/// scale of 0,1,2,3,4 based on how many respondents 
	
	forvalues n = 1/4 {
		
		drop phq4_`n'_recode ///
		mental_health_dkrefuse_`n' ///
		mental_health_missing_`n'
	}
	
	drop mental_health_index mental_health_dkrefuse mental_health_missing
	
	**# 5 Hypotheticals
	
		* 200-400 randomized: open1 open2 inc_switch_3
		* 400-200 randomized: open3 open4 inc_switch_4
		* 1 2 3 is man, woman, neither
		* wage 1 is 200 400, wage 2 is 400 200
		
		* Create indicator for switchers
		**# We need a var that tells us which order of randomization was followed
		gen flag_switch = .
		destring open*, replace
		destring complete, replace
		replace flag_switch = 1 if ((open1 != open2) | ///
									(open3 != open4)) & ///
									complete == 1
		replace flag_switch = 0 if ((open1 == open2) | ///
									(open3 == open4)) & ///
									complete == 1 & (open1 != open3)
									
		* Tabs of open1 & open4, open2 & open3
		gen hyp200 = .
		replace hyp200 = open1 if open1 != .
		replace hyp200 = open4 if open4 != .
		
		gen hyp400 = .
		replace hyp400 = open2 if open2 != .
		replace hyp400 = open3 if open3 != .
		
		gen hyp_cat = .
		replace hyp_cat = 1 if open1 != . & open2 != .
		replace hyp_cat = 2 if open3 != . & open4 != .
		
		lab def hyp_cat ///
		1	"200-400 open" ///
		2	"400-200 open"
		
		label variable hyp_cat hyp_cat

		* now plot hyp200 hyp400 bar chart, by hyp_cat
		* Then plot switchers - by surevyors?
		
	**# 9 Count checkpoints crossed
		
		gen checkpoint = . // For checkpoint at which people drop off at
		// Eg. checkpoint 1 means 1 was met but 2 wasn't
		replace checkpoint = 1 if roster_checkpoint == 1 & ///
		norms_checkpoint != 1
		replace checkpoint = 2 if norms_checkpoint == 1 & ///
		phq4_checkpoint != 1 & resp_sex == 2
		replace checkpoint = 3 if phq4_checkpoint == 1 & ///
		hh_exp_checkpoint != 1 & resp_sex == 2
		replace checkpoint = 3 if norms_checkpoint == 1 & ///
		hh_exp_checkpoint != 1 & resp_sex == 1
		replace checkpoint = 4 if hh_exp_checkpoint == 1 & ww_checkpoint != 1
		replace checkpoint = 5 if ww_checkpoint == 1 & lfp_checkpoint != 1
		replace checkpoint = 6 if lfp_checkpoint == 1 & complete == 1
		
		tab checkpoint
		
	**# 10 WW (non-BP/hlc questions)
	
	/*
	. la list dec_expensive
dec_expensive:
         -99 Don't know
         -98 Refused to answer
           1 Yes, always
           2 Yes, usually
           3 Yes, sometimes
           4 Rarely
           5 Very rarely
           6 Never
*/
	
	* To flag non-variation within a survey
	
	gen flag_ww_decision = .
	
	replace flag_ww_decision = 1 if resp_sex == 2 & ///
	(dec_expensive_yn == dec_clothes_yn == dec_market_yn)
	
	replace flag_ww_decision = 2 if resp_sex == 2 & ///
	((dec_expensive_yn == -99 | dec_expensive_yn == -98) & ///
	(dec_clothes_yn == -99 ///
	| dec_clothes_yn == -98) ///
	& (dec_market_yn == -99 | dec_market_yn == -98))
	
	* To flag surveyor level variation
	
	gen dec_expensive_re = dec_expensive_yn
	gen dec_clothes_re = dec_clothes_yn
	gen dec_market_re = dec_market_yn
	replace dec_expensive_re = . if dec_expensive_yn == -98 | ///
	dec_expensive_yn == -99
	replace dec_clothes_re = . if dec_clothes_yn == -98 | dec_clothes_yn == -99
	replace dec_market_re = . if dec_market_yn == -98 | dec_market_yn == -99
	egen decisions = rowmean(dec_expensive_re dec_clothes_re dec_market_re) ///
	if resp_sex == 2
	
	* Plot decisions for each surveyor 
	*HERE
	bysort surveyor: egen surveyor_decisions = mean(decisions)
	drop dec_*_re 

	**# Section duration
	foreach var of varlist *duration* {
    
    // Calculate the IQR for each variable
    qui sum `var', detail
    local p25 = r(p25)
    local p75 = r(p75)
    local iqr = `p75' - `p25'
    
    // Define outlier criteria (e.g., 1.5 times IQR rule)
    local lower_bound = `p25' - 1.5 * `iqr'
    local upper_bound = `p75' + 1.5 * `iqr'
    
    // Generate the outlier variable
    gen `var'_outlier = (`var' < `lower_bound' | `var' > `upper_bound')
    
    // Optionally, print outliers (for debugging)
    di "`var' lower bound: `lower_bound', upper bound: `upper_bound'"
}
	egen outlier_duration_syvcount_1 = rowtotal(*duration_outlier)
	bysort surveyor: egen avg_outlier_count = mean(outlier_duration_syvcount_1)
	drop outlier_duration_syvcount_1
	
* Other duration & labelling

	lab var hypo_duration "Duration in m. (Hypotheticals)"
	
	* Plot duration_outlier - do we wanna plot section durations?

********************************************************************************
	**# New variables created (list):
********************************************************************************	

/* 
	1. consent_index_agg
	2. hlc_index - for constraints on women's work (ww_barg_start)
	3. hh_roster_dk_index
	4. mental_health_index
	5. mh_dkrefuse_index
	6. mh_missing_index
*/	
	
********************************************************************************	
**#		// Includes proper missing codes (This should come almost last)	
********************************************************************************

* Change numeric missing codes into proper missings
	
	mvdecode *, ///
	mv(-95 -96 = .n \ -97 = .o \ -98 = .k \ -99 = .r \-899 = .b \-94 = .s)

	* Update value labels
	labmm .n "N/A" .o "Others" .k "Don't know" .r "Refused"  .b "blank" .s "Not sure"

	* Delete empty value labels
	labdu, delete

	* Mop up string variables with missing codes
	foreach var of varlist * {
	cap confirm string var `var'
	if _rc == 0 {
		replace `var' = "N/A" if `var' == "-95" | `var' == "-96"
		replace `var' = "Don't remember" if `var' == "-94"
		replace `var' = "Others" if `var' == "-97"
		replace `var' = "Don't know" if `var' == "-98"
		replace `var' = "Refused" if `var' == "-99"
		}
	}

	* Check for any remaining negative numbers. 
	// If this fails, investigate why. Numeric variables should be non-negative.
	
	local exclude_var "confirm_gpsaltitude fem_appointment"
	ds
	local all_vars `r(varlist)'
	local loop_vars: list all_vars - exclude_var

		foreach var of varlist `loop_vars' {
		cap confirm numeric var `var'
			if _rc == 0 {
				qui sum `var'
				if r(N) > 0 {
					di "Checking if `var' ≥ 0"
					assert `r(min)' >= 0
					}
				}
			}	
	
********************************************************************************
**# Cleaning others for reasons that women do not engage in paid work
********************************************************************************

	* We want to clean up - hlc_1_oth hlc_2_oth hlc_3_reason_oth
	tab hlc_1_oth 
	tab hlc_2_oth 
	tab hlc_3_reason_oth
	
	/*
	* For hlc_3_reason_oth:
	"Capital ka problem h" -> capital_probs
	"Pari war nahi chahte  hai" -> fampressure
	"Husband bolte h nhi karne naukari."
	"Koi kaam inko nhi mil rhi h ,kaam milega Tb  Kar sakti h." -> lack of available jobs opps
	"Mahila ke liye kam nhi mil pata hai"
	"Time nahi milne ke karn" -> time, can we combine this with childcare? Also, if we combine hh duties, then can also include "Dada  ka dhak bhal ke chalte"
	"Ghar me akeli mahila hai isliye bahar kam karne nhi ja pati hai"
	"Ghar  se chuti nhi milta  hai"
	* If we generally include childcare or has to take care of children, we can combine quite a few obs
	For lack skills:
	"Jayda  Education  nahi hai esliye  Kam nahi Karte hai"
	* Can create category for work not available/logistical issues (such as no transport to go to work)
	* What about no time?
	*/
	
********************************************************************************
**# Compress dataset and save it
********************************************************************************	

	gen counts = 1
	compress		
	save "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", replace

****————————————————————————————————————————————————————————————————————————****
***								  END OF CODE								 ***
****————————————————————————————————————————————————————————————————————————****