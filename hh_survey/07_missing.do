// Missing Values

// Cumulative

use "$clean/cleaned_hh_manual_$date.dta", replace



// omit hh roster etc variables from HFC table
drop hh_mem_name* hh_mem_phone_num hh_member* hh_mem_relate* hh_mem_marital*

cd "$tables"

foreach v of varlist _all {
	cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/sd_surveyor_`v'.tex", write replace
			file write `f' " \begin{table}[H]" _n
			file write `f' "\caption{`title'}" _n
			file write `f' "\begin{tabular}{c}" _n
			file write `f' "\midrule" _n 
			file write `f' "No observations recorded yet for this variable \\" _n
			file write `f' "\hline" _n 
			file write `f' "\end{tabular} \end{table}" _n 
			file close `f' 
		}
	}		
}




// accounted for missings
// foreach var of varlist _all {
// 		local vars `var' `vars'
// 	}
//	
// 	* Create new "N/A" label for numeric variables
// 	la def sm .c "N/A (Not Relevant)", modify
//	
// 	* Loop over all variables in dataset and reassign them if N/A
// 	*set trace on
// 	foreach var of varlist `vars' {
// 		* Pull relevance critera (= "1" if always relevant)
// 		if "``var'[CTO_relevance]'"!="" local relevant = "``var'[CTO_relevance]'"
// 		else local relevant "1"				
//		
// 		* Flag variable type (numeric or string)
// 		cap confirm numeric v `var'
//		
// 		* Numeric Variables
// 		if _rc == 0 {
// 			//qui na `var' if !(`relevant') & `var' == ., m(.c) v(sm)
//			
// 			* Confirm that variables are .c or not missing
// 			cap assert !missing(`var') | `var' == .c | `var' == .x
// 			if _rc {
// 				di as error "`var' has un-accounted for missing variables"
// 				local mvars `var' `mvars'
// 			}	// Close if_rc (di as error)
// 		}	// Close if _rc (numeric)
//		
// 		* String variables
// 		else {
// 			qui replace `var' = "_N/A (Not Applicable)" if !(`relevant') & `var' == ""
// 			cap assert !missing(`var') | `var' == "_N/A (Not Applicable)" | `var' == "__Missing_Not_Asked"
// 			if _rc {
// 				di as error "`var' has un-accounted for missing variables"
// 				local mvars `var' `mvars'
// 			}	// Close if _rc (di as error)
// 		} // Close else (string)
// 	}	// Close foreach loop



preserve
keep if resp_sex==1
drop if surveyor_name == "Pinki Kumari"

bys surveyor_name survey_date: egen num_att_daily_male = count(key)
lab var num_att_daily_male "Number of attempts per surveyors per day - Male"

bys surveyor_name survey_date: egen num_comp_daily_male = total(complete_survey)
lab var num_comp_daily_male "Number of Complete surveys per surveyor per day - Male"

keep surveyor surveyor_name survey_date num_att_daily_male num_comp_daily_male

duplicates drop



collapse (mean) num_att_daily_male num_comp_daily_male, by(surveyor_name survey_date)
collapse (mean) num_att_daily_male num_comp_daily_male, by(survey_date)
drop if survey_date == 23365
replace num_att_daily = round(num_att_daily, 0.1)
replace num_comp_daily = round(num_comp_daily, 0.1)
twoway scatter num_att_daily survey_date, mlabel(num_att_daily) connect(l) || scatter num_comp_daily survey_date, scheme(white_tableau) mlabel(num_comp_daily) connect(l) title("Average No. of Attempts and Complete Male Surveys Per Surveyor - Evolution") legend(off)
gr export "$figures/per_surv_evo_male.png", replace

restore

preserve
keep if resp_sex==2
drop if surveyor_name== "Jitendra Kumar"
bys surveyor_name survey_date: egen num_att_daily_female = count(key)
lab var num_att_daily_female "Number of attempts per surveyors per day - Female"

bys surveyor_name survey_date: egen num_comp_daily_female = total(complete_survey)
lab var num_comp_daily_female "Number of Complete surveys per surveyor per day - Female"

keep surveyor surveyor_name survey_date num_att_daily_female num_comp_daily_female
duplicates drop


collapse (mean) num_att_daily_female num_comp_daily_female, by(surveyor_name survey_date)
collapse (mean) num_att_daily_female num_comp_daily_female, by(survey_date)
drop if survey_date == 23365
replace num_att_daily = round(num_att_daily, 0.1)
replace num_comp_daily = round(num_comp_daily, 0.1)
twoway scatter num_att_daily survey_date, mlabel(num_att_daily) connect(l) || scatter num_comp_daily survey_date, scheme(white_tableau) mlabel(num_comp_daily) connect(l) title("Average No. of Attempts and Complete Female Surveys Per Surveyor - Evolution") legend(off)
gr export "$figures/per_surv_evo_female.png", replace
restore

preserve
keep if resp_sex==1
drop if surveyor_gender == 2

bys surveyor_name survey_date: egen num_att_daily_male = count(key)
lab var num_att_daily_male "Number of attempts per surveyors per day - Male"

bys surveyor_name survey_date: egen num_comp_daily_male = total(complete_survey)
lab var num_comp_daily_male "Number of Complete surveys per surveyor per day - Male"

keep surveyor surveyor_name survey_date num_att_daily_male num_comp_daily_male

duplicates drop

*gen num_att_daily_male = num_att_daily
hfctable(num_att_daily_male) 
hfctable(num_comp_daily_male)

// collapse (mean) num_att_daily_male num_comp_daily_male, by(surveyor_name survey_date)
// collapse (mean) num_att_daily_male num_comp_daily_male, by(survey_date)
// drop if survey_date == 23365
// replace num_att_daily = round(num_att_daily, 0.1)
// replace num_comp_daily = round(num_comp_daily, 0.1)
// twoway scatter num_att_daily survey_date, mlabel(num_att_daily) connect(l) || scatter num_comp_daily survey_date, scheme(white_tableau) mlabel(num_comp_daily) connect(l) title("Average No. of Attempts and Complete Male Surveys Per Surveyor - Evolution") legend(off)
// gr export "$figures/per_surv_evo_male.png", replace

restore

preserve
keep if resp_sex==2
drop if surveyor_name== "Jitendra Kumar"
bys surveyor_name survey_date: egen num_att_daily_female = count(key)
lab var num_att_daily_female "Number of attempts per surveyors per day - Female"

bys surveyor_name survey_date: egen num_comp_daily_female = total(complete_survey)
lab var num_comp_daily_female "Number of Complete surveys per surveyor per day - Female"

keep surveyor surveyor_name survey_date num_att_daily_female num_comp_daily_female
duplicates drop


*gen num_att_daily_female = num_att_daily
hfctable(num_att_daily_female) 
hfctable(num_comp_daily_female)

// collapse (mean) num_att_daily_female num_comp_daily_female, by(surveyor_name survey_date)
// collapse (mean) num_att_daily_female num_comp_daily_female, by(survey_date)
// drop if survey_date == 23365
// replace num_att_daily = round(num_att_daily, 0.1)
// replace num_comp_daily = round(num_comp_daily, 0.1)
// twoway scatter num_att_daily survey_date, mlabel(num_att_daily) connect(l) || scatter num_comp_daily survey_date, scheme(white_tableau) mlabel(num_comp_daily) connect(l) title("Average No. of Attempts and Complete Female Surveys Per Surveyor - Evolution") legend(off)
// gr export "$figures/per_surv_evo_female.png", replace
restore

tempfile maindata
save `maindata'

preserve
keep if resp_sex == 1
tempfile maledata
save `maledata'
restore

preserve 
keep if resp_sex == 2
tempfile femaledata
save `femaledata'
restore

// accounted for missings

	
	
// total number of missing values per surveyor table
use `maledata', replace
ds

global allvar `r(varlist)'

* Number of missing values in a row (each row is an attempt)
foreach vtype in surveyor{
	levelsof `vtype', local(lvls)
	
	foreach vvalue in `lvls'{
		preserve
		keep if `vtype'==`vvalue'
		* Counting the missing values in each row/attempt 
		egen miss=rowmiss($allvars) if `vtype'==`vvalue'
		* Counting the missing values for each surveyor 
		egen total=total(miss), missing 
		sum total 
		local c1`vvalue'= `r(mean)'
		
		levelsof surveyor_name if surveyor==`vvalue', local(svyr`vvalue') // storing surveyor name 
		
		* Number of attempts 
		bys surveyor (survey_date): gen attempt_svyor=_n
		sum attempt_svyor
		local num_attempts`vvalue' =`r(max)'
		
		* Average number of missing values per attempt 
		local avg_miss`vvalue': di %6.2f `c1`vvalue''/`num_attempts`vvalue''
		
		restore
		
	}
}

* Number of vars 

ds
local vars `r(varlist)'
local numlab : word count `vars'

* Print the text 
tempname f
cap file close `f'
file open `f' using "$tables/hh_missing_values_male.tex", write replace 
file write `f' "\begin{table}[H] \caption{The total number of missing values}" _n ///
	"\centering \onehalfspacing \tiny " _n ///
	"{\begin{threeparttable}\begin{tabular}{l*{13}{cc}} \hline \hline " _n 
	
file write `f' _n " Surveyor & \shortstack{Missing \\ values} & \shortstack{Number \\ of attempts} & \shortstack{Number \\ of missing values \\ per attempt} \\"
file write `f' _n "\hline"

* Filling the text 
foreach vvalue of local lvls {	
    file write `f' _n " "`svyr`vvalue''" & `c1`vvalue'' & `num_attempts`vvalue'' & `avg_miss`vvalue''\\"
}
file write `f' _n " \hline  \\"
file write `f' _n " Number of variables & `numlab' &  & \\"

* Table Footer  
file write `f' _n "\hline \hline \end{tabular}" 
file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \end{tablenotes}"
file write `f' _n	"\end{threeparttable}} \end{table}" 
file close `f'

use `femaledata', replace

global allvar `r(varlist)'

* Number of missing values in a row (each row is an attempt)
foreach vtype in surveyor{
	levelsof `vtype', local(lvls)
	
	foreach vvalue in `lvls'{
		preserve
		keep if `vtype'==`vvalue'
		* Counting the missing values in each row/attempt 
		egen miss=rowmiss($allvars) if `vtype'==`vvalue'
		* Counting the missing values for each surveyor 
		egen total=total(miss), missing 
		sum total 
		local c1`vvalue'= `r(mean)'
		
		levelsof surveyor_name if surveyor==`vvalue', local(svyr`vvalue') // storing surveyor name 
		
		* Number of attempts 
		bys surveyor (survey_date): gen attempt_svyor=_n
		sum attempt_svyor
		local num_attempts`vvalue' =`r(max)'
		
		* Average number of missing values per attempt 
		local avg_miss`vvalue': di %6.2f `c1`vvalue''/`num_attempts`vvalue''
		
		restore
		
	}
}

* Number of vars 

ds
local vars `r(varlist)'
local numlab : word count `vars'

* Print the text 
tempname f
cap file close `f'
file open `f' using "$tables/hh_missing_values_female.tex", write replace 
file write `f' "\begin{table}[H] \caption{The total number of missing values}" _n ///
	"\centering \onehalfspacing \tiny " _n ///
	"{\begin{threeparttable}\begin{tabular}{l*{13}{cc}} \hline \hline " _n 
	
file write `f' _n " Surveyor & \shortstack{Missing \\ values} & \shortstack{Number \\ of attempts} & \shortstack{Number \\ of missing values \\ per attempt} \\"
file write `f' _n "\hline"

* Filling the text 
foreach vvalue of local lvls {	
    file write `f' _n " "`svyr`vvalue''" & `c1`vvalue'' & `num_attempts`vvalue'' & `avg_miss`vvalue''\\"
}
file write `f' _n " \hline  \\"
file write `f' _n " Number of variables & `numlab' &  & \\"

* Table Footer  
file write `f' _n "\hline \hline \end{tabular}" 
file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \end{tablenotes}"
file write `f' _n	"\end{threeparttable}} \end{table}" 
file close `f'

// same with dks


// same with refusals

// same with other specify

