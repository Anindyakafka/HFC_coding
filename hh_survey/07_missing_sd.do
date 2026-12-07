use "$clean/sixday_cleaned_hh_manual_$date.dta", replace

// hfctable
cd "${tables}"

drop hh_mem_name* hh_mem_phone_num hh_member* hh_mem_relate* hh_mem_marital*



foreach v of varlist _all {
	cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v', sixday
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

preserve
keep if resp_sex==1
drop if surveyor_gender==2

bys surveyor_name survey_date: egen num_att_daily_male = count(key)
lab var num_att_daily_male "Number of attempts per surveyors per day - Male"

bys surveyor_name survey_date: egen num_comp_daily_male = total(complete_survey)
lab var num_comp_daily_male "Number of Complete surveys per surveyor per day - Male"

keep surveyor surveyor_name survey_date num_att_daily_male num_comp_daily_male

duplicates drop

*gen num_att_daily_male = num_att_daily
hfctable(num_att_daily_male), sixday
hfctable(num_comp_daily_male), sixday

collapse (mean) num_att_daily_male num_comp_daily_male, by(surveyor_name survey_date)
collapse (mean) num_att_daily_male num_comp_daily_male, by(survey_date)
replace num_att_daily_male = round(num_att_daily_male, 0.1)
replace num_comp_daily_male = round(num_comp_daily_male, 0.1)
twoway scatter num_att_daily_male survey_date, mlabel(num_att_daily_male) connect(l) || scatter num_comp_daily_male survey_date, scheme(white_tableau) mlabel(num_comp_daily_male) connect(l) title("Average No. of Attempts and Complete Male Surveys Per Surveyor - Evolution") legend(off)
gr export "$figures/per_surv_evo_male_sd.png", replace

restore

preserve
keep if resp_sex==2
drop if surveyor_gender == 1
bys surveyor_name survey_date: egen num_att_daily_female = count(key)
lab var num_att_daily_female "Number of attempts per surveyors per day - Female"

bys surveyor_name survey_date: egen num_comp_daily_female = total(complete_survey)
lab var num_comp_daily_female "Number of Complete surveys per surveyor per day - Female"

keep surveyor surveyor_name survey_date num_att_daily_female num_comp_daily_female
duplicates drop


*gen num_att_daily_female = num_att_daily
hfctable(num_att_daily_female), sixday 
hfctable(num_comp_daily_female), sixday


collapse (mean) num_att_daily_female num_comp_daily_female, by(surveyor_name survey_date)
collapse (mean) num_att_daily_female num_comp_daily_female, by(survey_date)
replace num_att_daily_female = round(num_att_daily_female, 0.1)
replace num_comp_daily_female = round(num_comp_daily_female, 0.1)
twoway scatter num_comp_daily_female survey_date, mlabel(num_comp_daily_female) connect(l) || scatter num_comp_daily_female survey_date, scheme(white_tableau) mlabel(num_comp_daily_female) connect(l) title("Average No. of Attempts and Complete Female Surveys Per Surveyor - Evolution") legend(off)
gr export "$figures/per_surv_evo_female_sd.png", replace
restore





