********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  July 29,  2024
*       THIS VERSION   September 6,  2024
*       LAST RUN       -

*       AUTHOR         Harnoor Kaur

********************************************************************************
**#                          PLAN OF THE PROCEDURE                          ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Making HFC tables
****                                                    
****  NOTES: This do-file does not compile a .tex file	
****  * keep if surevy_date>td(23nov2021)
****————————————————————————————————————————————————————————————————————————****
********************************************************************************

	// Set greyscale color scheme (choose between s2mono or s1color for different greyscale effects)
	set scheme s2mono, perm
	net describe grc1leg, from(http://www.stata.com/users/vwiggins)

	// Apply cleanplots theme (you can comment this if not needed)
	set scheme cleanplots, perm

	do "${hfc_code}/hfcmiss-prog.do"
	do "${hfc_code}/flags-prog.do"
	do "${hfc_code}/balance_prog.do"

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
********************************************************************************
**# 0. Setting date globals
********************************************************************************
		
	local today : di %tdCCYY-NN-DD daily("$S_DATE", "DMY")
	summarize survey_date
	local latest = r(max)
	local latest_date = string(`latest', "%td")
	di "`latest_date'"
	global latest_date "`latest_date'"
	di "${latest_date}"
	
********************************************************************************
**#     4.4 Missing & flags table for standalone questions
********************************************************************************
	cd "${tables}"
	set trace off
	preserve
	
	destring norm1 norm2 norm3 norm4 norm5 ///
	wom_pay1 wom_pay2 wom_pay3 consent_index, replace
	keep if norms_start != .
	foreach v of varlist norm1 norm2 norm3 norm4 norm5 ///
	wom_pay1 wom_pay2 wom_pay3 consent_index {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
		 hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/p1_surveyor_`v'.tex", ///
			write replace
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

restore


preserve
	
	keep if consent_main == 1
	foreach v of varlist audio_consent {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'.tex", ///
			write replace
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


restore
	
	preserve
	
	keep if norms_start != .
	keep if resp_sex == 2
	foreach v of varlist hh_wage_income fem_allowance_perm {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'.tex", ///
			write replace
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

restore

	
	// WW bargaining questions:
	preserve

	keep if ww_barg_start != .
	keep if resp_sex == 2
	foreach v of varlist dec_expensive_yn dec_market_yn dec_clothes_yn dec_visit ///
	dec_health permission_yn spend_money_agree {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'.tex", write ///
			replace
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
restore	

// Hypotheticals 

	preserve
	
	keep if comp_3 != . & hypo_random == 0
	foreach v of varlist open1 open2 {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/surveyor_1_`v'.tex", ///
			write replace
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
	
	keep if open1 != open2 
	foreach v of varlist inc_switch_1 {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/surveyor_2_`v'.tex", ///
			write replace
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

restore

preserve
	
	keep if comp_3 != . & hypo_random == 1
	foreach v of varlist open3 open4 {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/surveyor_2_`v'.tex", ///
			write replace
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
	
	keep if open3 != open4 
	foreach v of varlist inc_switch_2 {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/surveyor_2_`v'.tex", ///
			write replace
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

restore

// Mental health 

	preserve
	
	keep if phq4_start != .
	keep if resp_sex == 2
	foreach v of varlist phq4_1 phq4_2 phq4_3 phq4_4 {
	*cap confirm string var `v' 
	if _rc > 0 { // if numeric
		qui sum `v'
		if `r(N)' > 0 {
			hfctable `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/p1_surveyor_`v'.tex", ///
			write replace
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
restore	
	
	
********************************************************************************
**# 1. Survey Submissions/Completions by day
********************************************************************************

	* Overall per day productivity
	
	preserve
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
		keep if surv_complete == 1
		bysort survey_date: egen daily_surveys = sum(counts)
		duplicates drop survey_date, force
		sum daily_surveys
		local mean_daily_survs = `r(mean)'
		glo mean_daily_surveys_completed_bl "`mean_daily_survs'"
		
	restore
	
	* Overall per surveyor per day productivity
	
	preserve
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
		keep if surv_complete == 1
		bysort survey_date: egen daily_surveys = sum(counts)
		duplicates drop survey_date surveyor, force
		bysort survey_date: egen num_daily_svyor = sum(counts)
		duplicates drop survey_date, force
		gen avg_svyor_daily = daily_surveys/num_daily_svyor
		sum avg_svyor_daily 
		local mean_daily_survs = `r(mean)'
		glo mean_daily_completed_svyor_bl "`mean_daily_survs'"
	
	restore
	
	**#		1.0 Histogram of submitted surveys/day (No. of attempts)

	/* Notes:
	1. Check for duplicates and drop if necessary
	2. Generate the bar chart
	3. Check if there are any observations for the given surveyor gender
	*/
	
	gen sdate = string(survey_date, "%tdD_M_CY") 
	labmask survey_date, values(sdate) 
	
	**# 	1.1: Total daily survey attempts (overall)
	
	sum counts
    local total = `r(N)'
	sum survey_day
	local max = `r(max)'
	
	twoway (bar survey_day survey_date, ///
	barwidth(0.25) fcolor(gs6) lcolor(gs6)), ///
    ytitle("Count") ///
    xtitle("Date") ///
    xlabel(, labels angle(forty_five)) ///
    ylabel(0(50)`r(max)') ///
    title("Total Daily Survey Attempts - Baseline") scheme(cleanplots) ///
	caption("{bf:`total'} surveys attempted as of ${latest_date}", ///
	size(small) position(6) box fcolor(teal%60)) ///
    graphregion(color(white)) legend(off)
	
	graph export "${figures}/Baseline/svy-totattempts.pdf", replace
	
	**# 	1.2: Total daily survey completes (overall)
	
	sum counts if surv_complete == 1
    local total2 = `r(N)'
	sum survey_day_comp
	local max = `r(max)'
	
	twoway (bar survey_day_comp survey_date, ///
	barwidth(0.25) fcolor(gs6) lcolor(gs6)), ///
    ytitle("Count") ///
    xtitle("Date") ///
    xlabel(, angle(forty_five)) ///
    ylabel(0(50)`r(max)') ///
    title("Total Daily Completed Surveys - Baseline") scheme(cleanplots) ///
	caption("{bf:`total2'} surveys completed as of ${latest_date}", ///
	size(small) position(6) box fcolor(teal%60)) ///
    graphregion(color(white)) legend(off)
	
	graph export "${figures}/Baseline/svy-totcompattempts.pdf", replace
	
	**# 	1.3: Total daily completes vs attempts - by date (overall)
	
	preserve
	
		sum counts
		local total = `r(N)'
		sum counts if surv_complete == 1
		local total2 = `r(N)'
		sum survey_day
		local max = `r(max)'
		format survey_date %td
	
		sort survey_date
		graph bar (mean) survey_day (mean) survey_day_comp, over(survey_date, ///
		label(angle(forty_five))) ///
		blabel(bar) ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Daily Survey Attempts vs Completes - Baseline") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date}", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) legend(on order(1 "Attempts" 2 "Completes") ///
		rows(1) position(6)) scheme(cleanplots)
		graph export "${figures}/Baseline/svy-totcompattempts.pdf", replace
		
	restore
	
	**# 	1.4: Surveyor-level completes vs attempts - overall
	
	preserve
	
		sum counts
		local total = `r(N)'
		sum counts if surv_complete == 1
		local total2 = `r(N)'
		bysort surveyor: sum counts
		local max = `r(max)'
		sum survey_day
		local max2 = `r(max)'
	
		gen id = 1
		bysort surveyor: egen attempts_surveyor = count(id)
		bysort surveyor: egen completes = count(id) if surv_complete == 1
		graph bar (mean) attempts_surveyor (mean) completes, over(surveyor, ///
		sort(attempts_surveyor) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Overall Survey Attempts vs Completes - Baseline") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date}", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) legend(on order(1 "Attempts" 2 "Completes") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(25)`max2')
		graph export "${figures}/Baseline/svyor-totcompattempts.pdf", replace
		
	restore
	
		preserve
	
		sum counts
		local total = `r(N)'
		sum counts if surv_complete == 1
		local total2 = `r(N)'
	
		gen id = 1
		bysort surveyor: egen attempts_surveyor = count(id)
		bysort surveyor: egen completes = count(id) if surv_complete == 1
		gen attempts_comp = (completes/attempts_surveyor)*100
		gsort -attempts_comp
		graph bar (mean) attempts_comp, over(surveyor, ///
		sort(attempts_comp) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Overall Survey Completes (BL, as % of attempts)") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date}", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) ///
		scheme(cleanplots) ///
		ylabel(0(25)100)
		graph export "${figures}/Baseline/svyor-totcompattempts2.pdf", replace
		
	restore
	
	**# 1.8 Surveyor-level vs average for survey duration 
	
		preserve 

		graph drop _all
		use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
		gen surveyor_name_m = ""
		replace surveyor_name_m = surveyor_name if resp_sex == 1
		keep if resp_sex == 1
		encode surveyor_name_m, gen(surveyor_m)
		drop surveyor surveyor_name
		ren (surveyor_m surveyor_name_m) (surveyor surveyor_name)

		* Data at the surveyor level 
		unique surveyor surveyor_name
		gen id = 1
		keep if surv_complete == 1
		keep if resp_sex == 1
		bys survey_date surveyor: egen attempts_surveyor = mean(duration)
		label var attempts_surveyor "Mean survey duration for the surveyor"

		* Mean attempts made in a day 
		bys survey_date: egen mean_attempts_daily = mean(duration)
		label var mean_attempts_daily "Mean duration by date"

		* Graph 
		levelsof surveyor, local(index_surveyor)
		sum attempts_surveyor
		local max_attempts=ceil(`r(max)'/10)*10

		foreach surveyor of local index_surveyor {
		
			* Titles and names 
			local graphname = "line_duration_surveyor" + ///
			string(`surveyor',"%03.0f") 
			levelsof surveyor_name if surveyor==`surveyor', local(graphtitle) 
			// storing surveyor name 
			
			* Plotting 
			graph twoway connected mean_attempts_daily attempts_surveyor ///
			survey_date if surveyor==`surveyor' & resp_sex == 1, ///
			xlabel(, angle(forty_five)) ///
			ylabel(0(15)`max_attempts') legend(pos(6) cols(2) size(small)) ///
			title(`graphtitle') ytitle("Duration (minutes)") ///
			xtitle("Date") name("`graphname'", replace)
		}

		* Combining the graphs
		graph dir, memory
		local graphlist = r(list)
		local graphsets = ceil(`: word count `graphlist''/6)

		forvalues i = 1/`graphsets' {
			local l = `i' * 6
			local k = `l' - 5
			forvalues j = `k'/`l' {
				local list`i' = "`list`i'' `: word `j' of `graphlist''"
			}
			
			* Plotting 
			grc1leg `list`i'', cols(3) rows(2) ///
			title("Trends in Survey Duration: Male surveys, Baseline", ///
			size(medium)) ///
			note("Survey durations are calculated for completed surveys only", ///
			size(vsmall)) graphregion(fcolor(white)) 
				
			graph export "$figures/Baseline/daily_males_surveyor_`i'.pdf", replace
			local list`i' = ""
		}

	restore 
	
	preserve 

		graph drop _all
		use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
		gen surveyor_name_m = ""
		replace surveyor_name_m = surveyor_name if resp_sex == 2
		keep if resp_sex == 2
		encode surveyor_name_m, gen(surveyor_m)
		drop surveyor surveyor_name
		ren (surveyor_m surveyor_name_m) (surveyor surveyor_name)

		* Data at the surveyor level 
		unique surveyor surveyor_name
		gen id = 1
		keep if surv_complete == 1
		keep if resp_sex == 2
		bys survey_date surveyor: egen attempts_surveyor = mean(duration)
		label var attempts_surveyor "Mean survey duration for the surveyor"

		* Mean attempts made in a day 
		bys survey_date: egen mean_attempts_daily = mean(duration)
		label var mean_attempts_daily "Mean duration by date"

		* Graph 
		levelsof surveyor, local(index_surveyor)
		sum attempts_surveyor
		local max_attempts=ceil(`r(max)'/10)*10

		foreach surveyor of local index_surveyor {
		
			* Titles and names 
			local graphname = "line_duration_surveyor" + ///
			string(`surveyor',"%03.0f") 
			levelsof surveyor_name if surveyor==`surveyor', local(graphtitle) 
			// storing surveyor name 
			
			* Plotting 
			graph twoway connected mean_attempts_daily attempts_surveyor ///
			survey_date if surveyor==`surveyor' & resp_sex == 2, ///
			xlabel(, angle(forty_five)) ///
			ylabel(0(15)`max_attempts') legend(pos(6) cols(2) size(small)) ///
			title(`graphtitle') ytitle("Duration (minutes)") ///
			xtitle("Date") name("`graphname'", replace)
		}

		* Combining the graphs
		graph dir, memory
		local graphlist = r(list)
		local graphsets = ceil(`: word count `graphlist''/6)

		forvalues i = 1/`graphsets' {
			local l = `i' * 6
			local k = `l' - 5
			forvalues j = `k'/`l' {
				local list`i' = "`list`i'' `: word `j' of `graphlist''"
			}
			
			* Plotting 
			grc1leg `list`i'', cols(3) rows(2) ///
			title("Trends in Survey Duration: Female surveys, Baseline", ///
			size(medium)) ///
			note("Survey durations are calculated for completed surveys only", ///
			size(vsmall)) graphregion(fcolor(white)) 
				
			graph export "$figures/Baseline/daily_females_surveyor_`i'.pdf", ///
			replace
			local list`i' = ""
		}

	restore 
	
**#		1.9: Total surveyor-level attempts vs mean attempts (daily) WITH completes
	
		preserve 

		graph drop _all

		* Data at the surveyor level 
		unique surveyor surveyor_name
		gen id = 1
		bys survey_date surveyor: egen attempts_surveyor = count(id)
		label var attempts_surveyor "Attempts made by surveyor"
		bys survey_date surveyor: egen completes_surveyor = count(id) ///
		if surv_complete == 1
		label var completes_surveyor "Completes by surveyor"
	
		bysort survey_date surveyor_name: gen temp_unique = 1
		bysort survey_date surveyor_name (temp_unique): ///
		replace temp_unique = . if _n > 1
		bysort survey_date: egen unique_surveyor = total(temp_unique)
		drop temp_unique

		* Mean attempts made in a day 
		gen mean_attempts_daily = survey_day/unique_surveyor
		label var mean_attempts_daily "Mean attempts by date"

		* Graph 
		levelsof surveyor, local(index_surveyor)
		sum attempts_surveyor
		local max_attempts=ceil(`r(max)'/10)*10

		foreach surveyor of local index_surveyor {
		
			* Titles and names 
			local graphname = "line_attemps_surveyor" + ///
			string(`surveyor',"%03.0f") 
			levelsof surveyor_name if surveyor==`surveyor', local(graphtitle) 
			// storing surveyor name 
			
			* Plotting 
			graph twoway connected mean_attempts_daily attempts_surveyor ///
			completes_surveyor ///
			survey_date if surveyor==`surveyor', ///
			xlabel(, angle(forty_five)) ///
			ylabel(0(15)`max_attempts') legend(pos(6) cols(3) size(small)) ///
			title(`graphtitle') ytitle("Number of attempts") ///
			xtitle("Date") name("`graphname'", replace)
		}

		* Combining the graphs
		graph dir, memory
		local graphlist = r(list)
		local graphsets = ceil(`: word count `graphlist''/6)

		forvalues i = 1/`graphsets' {
			local l = `i' * 6
			local k = `l' - 5
			forvalues j = `k'/`l' {
				local list`i' = "`list`i'' `: word `j' of `graphlist''"
			}
			
			* Plotting 
			grc1leg `list`i'', cols(3) rows(2) ///
			title("Productivity Trends: All surveyors, Baseline", size(medium)) ///
			note("Attempt is defined as the number of days the team visits the panchayat." "In case of multiple visits to a respondent's house on the same day, the field team submit the form for the final visit made on the day.", ///
			size(vsmall)) graphregion(fcolor(white)) 
				
			graph export ///
			"$figures/Baseline/daily_productivity_surveyor_`i'.pdf", replace
			local list`i' = ""
		}

	restore 
	
	**# 1.6 Supervisor level daily attempts vs completes 
	
		preserve 

		graph drop _all

		* Data at the supervisor level 
		unique supervisor supervisor_name
		gen id = 1
		bys survey_date supervisor: egen attempts_supervisor = count(id)
		label var attempts_supervisor "Attempts under supervisor"
		bys survey_date supervisor: egen completes_supervisor = count(id) ///
		if surv_complete == 1
		label var completes_supervisor "Completes under supervisor"
	
		bysort survey_date supervisor_name: gen temp_unique = 1
		bysort survey_date supervisor_name (temp_unique): ///
		replace temp_unique = . if _n > 1
		bysort survey_date: egen unique_supervisor = total(temp_unique)
		drop temp_unique

		* Mean attempts made in a day 
		gen mean_attempts_daily = survey_day/unique_supervisor
		label var mean_attempts_daily "Mean attempts by date"

		* Graph 
		levelsof supervisor, local(index_supervisor)
		sum attempts_supervisor
		local max_attempts=ceil(`r(max)'/10)*10

		foreach supervisor of local index_supervisor {
		
		* Titles and names 
		local graphname = "line_attemps_supervisor" + ///
		string(`supervisor',"%03.0f") 
		levelsof supervisor_name if supervisor==`supervisor', local(graphtitle) 
		// storing supervisor name 
			
		* Plotting 
			graph twoway connected mean_attempts_daily ///
			attempts_supervisor completes_supervisor ///
			survey_date if supervisor==`supervisor', ///
			xlabel(minmax, angle(forty_five)) ///
			ylabel(0(15)`max_attempts') legend(pos(6) cols(3) size(small)) ///
			title(`graphtitle') ytitle("Number of attempts") ///
			xtitle("Date") name("`graphname'", replace)
		}

		* Combining the graphs
		graph dir, memory
		local graphlist = r(list)
		local graphsets = ceil(`: word count `graphlist''/6)

		forvalues i = 1/`graphsets' {
			local l = `i' * 6
			local k = `l' - 5
			forvalues j = `k'/`l' {
				local list`i' = "`list`i'' `: word `j' of `graphlist''"
			}
			
			* Plotting 
			grc1leg `list`i'', cols(3) rows(2) ///
			title("Productivity Trends: All supervisors, Baseline", size(medium)) ///
			note("Attempt is defined as the number of days the team visits the panchayat." "In case of multiple visits to a respondent's house on the same day, the field team submit the form for the final visit made on the day.", ///
			size(vsmall)) graphregion(fcolor(white)) 
				
			graph export "$figures/Baseline/daily_productivity_supervisor_`i'.pdf", replace
			local list`i' = ""
		}

	restore 
	
	**# 1.7 Village-level total attempts vs completes 
	
		preserve 

		graph drop _all
			
		encode preload_villagename, gen(preload_village)

		* Data at the surveyor level 
		unique preload_village preload_villagename
		gen id = 1
		*contract surveyor surveyor_name survey_date, freq(attempts_surveyor)
		*label var attempts_surveyor "Attempts made by surveyor"
		bys survey_date preload_village: egen attempts_preload_village ///
		= count(id)
		label var attempts_preload_village "Attempts made in village"
		bys survey_date preload_village: egen completes_preload_village ///
			= count(id) if surv_complete == 1
		label var completes_preload_village "Completed surveys in village"
	
		bysort survey_date preload_villagename: gen temp_unique = 1
		bysort survey_date preload_villagename (temp_unique): ///
		replace temp_unique = . if _n > 1
		bysort survey_date: egen unique_preload_village = total(temp_unique)
		drop temp_unique

		* Mean attempts made in a day 
		*bys survey_date: egen mean_attempts_daily=mean(attempts)
		*bysort survey_date: egen total_attempts = count(id)
		gen mean_attempts_daily = survey_day/unique_preload_village
		label var mean_attempts_daily "Mean attempts by date"

		* Graph 
		levelsof preload_village, local(index_preload_village)
		sum attempts_preload_village
		local max_attempts=ceil(`r(max)'/10)*10

		foreach preload_village of local index_preload_village {
		
			* Titles and names 
			local graphname = "line_attemps_preload_village" + ///
			string(`preload_village',"%03.0f") 
			levelsof preload_villagename if ///
			preload_village==`preload_village', local(graphtitle) 
			// storing surveyor name 
			
			* Plotting 
			graph twoway connected mean_attempts_daily ///
			attempts_preload_village completes_preload_village ///
			survey_date if preload_village==`preload_village', ///
			xlabel(, angle(forty_five)) ///
			ylabel(0(25)`max_attempts') legend(pos(6) cols(3) size(small)) ///
			title(`graphtitle') ytitle("Number of attempts") ///
			xtitle("Date") name("`graphname'", replace)
		}

		* Combining the graphs
		graph dir, memory
		local graphlist = r(list)
		local graphsets = ceil(`: word count `graphlist''/6)

		forvalues i = 1/`graphsets' {
			local l = `i' * 6
			local k = `l' - 5
			forvalues j = `k'/`l' {
				local list`i' = "`list`i'' `: word `j' of `graphlist''"
			}
			
			* Plotting 
			grc1leg `list`i'', cols(3) rows(2) ///
			title("Productivity Trends: Village-level, Baseline", size(medium)) ///
			note("Attempt is defined as the number of days the team visits the panchayat." "In case of multiple visits to a respondent's house on the same day, the field team submit the form for the final visit made on the day.", ///
			size(vsmall)) graphregion(fcolor(white)) 
				
			graph export ///
			"$figures/Baseline/daily_productivity_village_`i'.pdf", replace
			local list`i' = ""
		}

	restore 	
	
*------------------------------------------------------------------------------*
**# 2. Surveyor level table for final status of completed surveys 			   *
*------------------------------------------------------------------------------*

**************************************************************************	
	**# 	2.1 Surveyor level table without teams - used in final packet
**************************************************************************	
	
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/surveyor_final_status.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (in \%) - All Dates, Baseline}" _n ///
		"\centering \onehalfspacing  \tiny  " _n ///
		"{\begin{threeparttable}\begin{tabular}{11*{18}{cc}} \hline \hline " _n 
		
	file write `f' _n "Surveyor & Complete & Appointment & Refused & \shortstack{Resp \\ unavailable} & \shortstack{Other \\reason} & \shortstack{Female \\ ineligible} & \shortstack{Male \\ ineligible} & \shortstack{Survey \\incomplete} & N \\"
	file write `f' _n "& \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \\ \hline" 

	tempfile file 
	save `file'

	* Keep last attempt 
	keep if latest_attempt==1 

	* Dummies for each recoded status 
	*cap rename status_code_rec status  // for convenience
	cap rename survey_status status
	cap drop status_*
	qui fre status
	foreach l in `r(lab_valid)' {
		local num : word 1 of `l'
		gen status_`num' = (status==`num') if ~mi(status)
	}  

	tempfile file2
	save `file2'

	* Stats 
	ds status_*
	foreach var in `r(varlist)'{
		use `file2', clear 
		* Mean of each status by surveyor 
		collapse (mean) `var' (firstnm) surveyor_name, by(surveyor)
		
		* Median 
		sum `var', detail
		local median = `r(p50)' * 100
		local `var'_p50 = string(round(`median',1))
		
		* Rank means 
		sort `var', stable 
		gen rank=_n
		
		qui sum rank 
		gen low = rank <= 3 // bottom 3
		gen high = rank > `r(max)' - 3 // top 3 
		
		* Creating locals to fill the text 
		levelsof surveyor, local(surveyors) 
		
		foreach surveyor of local surveyors {
		  preserve
		  levelsof surveyor_name if surveyor==`surveyor', local(svyr`surveyor') // storing surveyor name 
		  local svyr`surveyor'=`"`svyr`surveyor''"'
		  display `svyr`surveyor''
		   keep if surveyor == `surveyor'
			  if low == 1 local surv`surveyor'`var' = 1 
			  if high == 1 local surv`surveyor'`var' = 2
			  if low == 0 & high == 0 & surveyor == `surveyor' local surv`surveyor'`var' = 0
			  di "surv`surveyor' = `surv`surveyor'`var''"
		  restore
		}
		
	}

	* Stats for each surveyor 
	use `file2', clear
	qui ds status_*
	foreach var in `r(varlist)'{
		foreach surveyor of local surveyors {
			
			* Making sure that there are observations 
			sum `var' if surveyor==`surveyor'
			if r(N)>=0{
				* Stats for each surveyor: mean and sum (count) 
				estpost tabstat `var' if surveyor ==`surveyor', stat(mean sum)
				mat avg = e(mean)
				mat sum1 = e(sum)

				local val1 = round((avg[1,1]*100),1) // in percentages 
				local val2 = sum1[1,1]
				local val = "`val1' (`val2')" // to fill the text 
			
				* Adding colors 
				if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v = "\textcolor{red}{`val'}" // bottom 3
				if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v = "\textcolor{blue}{`val'}" // top 3 
				if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v = "`val'"
	  
				di "`surveyor' `surv`surveyor'`var'_v'"
			}
		}
	}	

	* Filling the text 
	foreach surveyor of local surveyors {	
		count if surveyor == `surveyor'
		file write `f' _n ""`svyr`surveyor''" & `surv`surveyor'status_1_v' & `surv`surveyor'status_2_v' & `surv`surveyor'status_3_v' & `surv`surveyor'status_4_v' & `surv`surveyor'status_7_v' & `surv`surveyor'status_8_v' & `surv`surveyor'status_9_v' & `surv`surveyor'status_13_v' & `r(N)' \\"
	}

	* Stats for all surveyors 
	qui ds status_*
	foreach var in `r(varlist)'{
		* Count number of observations per status 
		count if `var' == 1
		local `var'_N = `r(N)'
	  
		* Mean each status 
		sum `var', d
		local val1 = string(round(`r(mean)'*100, 1)) // in percentage 
	  
		preserve
		  collapse (sum) `var', by(surveyor) // count 
		  qui sum `var', d
		  local val2 = string(round(`r(mean)', 1))
		restore
	  
		local `var'_mean = "`val1' (`val2')"
	}

	* Total number of observations
	cap qui sum status_1 
	local N = `r(N)'

	* Total stats
	file write `f' _n "\textbf{Mean} & \textbf{`status_1_mean'} & \textbf{`status_2_mean'} & \textbf{`status_3_mean'} & \textbf{`status_4_mean'} & \textbf{`status_7_mean'} & \textbf{`status_8_mean'} & \textbf{`status_9_mean'} & \textbf{`status_13_mean'} & \textbf{`N'}   \\"
	file write `f' _n "\textbf{Median - \% only} & \textbf{`status_1_p50'} & \textbf{`status_2_p50'} & \textbf{`status_3_p50'} & \textbf{`status_4_p50'} & \textbf{`status_7_p50'} & \textbf{`status_8_p50'} & \textbf{`status_9_p50'} & \textbf{`status_13_p50'} \textbf{`N'}   \\"
	file write `f' _n "\hline"
	file write `f' _n "Total & `status_1_N' & `status_2_N' & `status_3_N' & `status_4_N' & `status_7_N' & `status_8_N' & `status_9_N' & `status_13_N' & `N' \\"
	  
	* Table Footer  
	file write `f' _n "\hline \hline \end{tabular}" 
	file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Table depicts distribution of respondent \textit{condensed} final statuses by surveyor for all data till $S_DATE. Values in brackets are frequencies. (2) Values in blue are the top 3 ranked percentages for a category. (3) Values in red are bottom 3 ranked percentages for a category. (4) Values are rounded to the nearest percent. \end{tablenotes}"
	*file write `f' _n	"\end{threeparttable}} \end{table} \end{landscape}" 
	file write `f' _n	"\end{threeparttable}} \end{table}" 
	file close `f'
	
***************************	
**# Supervisor level table
***************************
	
	**# 	2.2 Supervisor level table without teams - used in final packet
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/supervisor_final_status.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (Supervisors, in \%) - All Dates, Baseline}" _n ///
		"\centering \onehalfspacing  \tiny  " _n ///
		"{\begin{threeparttable}\begin{tabular}{11*{18}{cc}} \hline \hline " _n 
		
	file write `f' _n "Supervisor & Complete & Appointment & Refused & \shortstack{Resp \\ unavailable} & \shortstack{Other \\reason} & \shortstack{Female \\ ineligible} & \shortstack{Male \\ ineligible} & \shortstack{Survey \\incomplete} & N \\"
	file write `f' _n "& \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \\ \hline" 

	tempfile file 
	save `file'

	* Keep last attempt 
	keep if latest_attempt==1 

	* Dummies for each recoded status 
	*cap rename status_code_rec status  // for convenience
	cap rename survey_status status
	cap drop status_*
	qui fre status
	foreach l in `r(lab_valid)' {
		local num : word 1 of `l'
		gen status_`num' = (status==`num') if ~mi(status)
	}  

	tempfile file2
	save `file2'

	* Stats 
	ds status_*
	foreach var in `r(varlist)'{
		use `file2', clear 
		* Mean of each status by surveyor 
		collapse (mean) `var' (firstnm) supervisor_name, by(supervisor)
		
		* Median 
		sum `var', detail
		local median = `r(p50)' * 100
		local `var'_p50 = string(round(`median',1))
		
		* Rank means 
		sort `var', stable 
		gen rank=_n
		
		qui sum rank 
		gen low = rank <= 3 // bottom 3
		gen high = rank > `r(max)' - 3 // top 3 
		
		* Creating locals to fill the text 
		levelsof supervisor, local(supervisors) 
		
		foreach supervisor of local supervisors {
		  preserve
		  levelsof supervisor_name if supervisor==`supervisor', local(svyr`supervisor') // storing surveyor name 
		  local svyr`supervisor'=`"`svyr`supervisor''"'
		  display `svyr`supervisor''
		   keep if supervisor == `supervisor'
			  if low == 1 local surv`supervisor'`var' = 1 
			  if high == 1 local surv`supervisor'`var' = 2
			  if low == 0 & high == 0 & supervisor == `supervisor' local surv`supervisor'`var' = 0
			  di "surv`supervisor' = `surv`supervisor'`var''"
		  restore
		}
		
	}

	* Stats for each surveyor 
	use `file2', clear
	qui ds status_*
	foreach var in `r(varlist)'{
		foreach supervisor of local supervisors {
			
			* Making sure that there are observations 
			sum `var' if supervisor==`supervisor'
			if r(N)>=0{
				* Stats for each surveyor: mean and sum (count) 
				estpost tabstat `var' if supervisor ==`supervisor', stat(mean sum)
				mat avg = e(mean)
				mat sum1 = e(sum)

				local val1 = round((avg[1,1]*100),1) // in percentages 
				local val2 = sum1[1,1]
				local val = "`val1' (`val2')" // to fill the text 
			
				* Adding colors 
				if `surv`supervisor'`var'' == 1 local surv`supervisor'`var'_v = "\textcolor{red}{`val'}" // bottom 3
				if `surv`supervisor'`var'' == 2 local surv`supervisor'`var'_v = "\textcolor{blue}{`val'}" // top 3 
				if `surv`supervisor'`var'' == 0 local surv`supervisor'`var'_v = "`val'"
	  
				di "`supervisor' `surv`supervisor'`var'_v'"
			}
		}
	}	

	* Filling the text 
	foreach supervisor of local supervisors {	
		count if supervisor == `supervisor'
		file write `f' _n ""`svyr`supervisor''" & `surv`supervisor'status_1_v' & `surv`supervisor'status_2_v' & `surv`supervisor'status_3_v' & `surv`supervisor'status_4_v' & `surv`supervisor'status_7_v' & `surv`supervisor'status_8_v' & `surv`supervisor'status_9_v' & `surv`supervisor'status_13_v' & `r(N)' \\"
	}

	* Stats for all surveyors 
	qui ds status_*
	foreach var in `r(varlist)'{
		* Count number of observations per status 
		count if `var' == 1
		local `var'_N = `r(N)'
	  
		* Mean each status 
		sum `var', d
		local val1 = string(round(`r(mean)'*100, 1)) // in percentage 
	  
		preserve
		  collapse (sum) `var', by(supervisor) // count 
		  qui sum `var', d
		  local val2 = string(round(`r(mean)', 1))
		restore
	  
		local `var'_mean = "`val1' (`val2')"
	}

	* Total number of observations
	cap qui sum status_1 
	local N = `r(N)'

	* Total stats
	file write `f' _n "\textbf{Mean} & \textbf{`status_1_mean'} & \textbf{`status_2_mean'} & \textbf{`status_3_mean'} & \textbf{`status_4_mean'} & \textbf{`status_7_mean'} & \textbf{`status_8_mean'} & \textbf{`status_9_mean'} & \textbf{`status_13_mean'} & \textbf{`N'}   \\"
	file write `f' _n "\textbf{Median - \% only} & \textbf{`status_1_p50'} & \textbf{`status_2_p50'} & \textbf{`status_3_p50'} & \textbf{`status_4_p50'} & \textbf{`status_7_p50'} & \textbf{`status_8_p50'} & \textbf{`status_9_p50'} & \textbf{`status_13_p50'} \textbf{`N'}   \\"
	file write `f' _n "\hline"
	file write `f' _n "Total & `status_1_N' & `status_2_N' & `status_3_N' & `status_4_N' & `status_7_N' & `status_8_N' & `status_9_N' & `status_13_N' & `N' \\"
	  
	* Table Footer  
	file write `f' _n "\hline \hline \end{tabular}" 
	file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Table depicts distribution of respondent \textit{condensed} final statuses by surveyor for all data till $S_DATE. Values in brackets are frequencies. (2) Values in blue are the top 3 ranked percentages for a category. (3) Values in red are bottom 3 ranked percentages for a category. (4) Values are rounded to the nearest percent. \end{tablenotes}"
	*file write `f' _n	"\end{threeparttable}} \end{table} \end{landscape}" 
	file write `f' _n	"\end{threeparttable}} \end{table}" 
	file close `f'
	
***************************	
**# Village-level table
***************************
	
	**# 	2.3 Village level table 
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	encode preload_villagename, gen(preload_village)
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/village_final_status.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (By village, in \%) - All Dates, Baseline}" _n ///
		"\centering \onehalfspacing  \tiny  " _n ///
		"{\begin{threeparttable}\begin{tabular}{11*{19}{cc}} \hline \hline " _n 
		
	file write `f' _n "Village & Treatment & Complete & Appointment & Refused & \shortstack{Resp \\ unavailable} & \shortstack{Other \\reason} & \shortstack{Female \\ ineligible} & \shortstack{Male \\ ineligible} & \shortstack{Survey \\incomplete} & N \\"
	file write `f' _n "& & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \% (Freq) & \\ \hline" 

	tempfile file 
	save `file'

	* Keep last attempt 
	keep if latest_attempt==1 

	* Dummies for each recoded status 
	*cap rename status_code_rec status  // for convenience
	cap rename survey_status status
	cap drop status_*
	qui fre status
	foreach l in `r(lab_valid)' {
		local num : word 1 of `l'
		gen status_`num' = (status==`num') if ~mi(status)
	}  

	tempfile file2
	save `file2'

	* Stats 
	ds status_*
	foreach var in `r(varlist)'{
		use `file2', clear 
		* Mean of each status by surveyor 
		collapse (mean) `var' (firstnm) preload_villagename treatment_num, ///
		by(preload_village)
		
		* Median 
		sum `var', detail
		local median = `r(p50)' * 100
		local `var'_p50 = string(round(`median',1))
		
		* Rank means 
		sort `var', stable 
		gen rank=_n
		
		qui sum rank 
		gen low = rank <= 3 // bottom 3
		gen high = rank > `r(max)' - 3 // top 3 
		
		* Creating locals to fill the text 
		levelsof preload_village, local(preload_villages) 
		
		foreach preload_village of local preload_villages {
		  preserve
		  levelsof preload_villagename if preload_village==`preload_village', local(svyr`preload_village') // storing surveyor name 
		  local svyr`preload_village'=`"`svyr`preload_village''"'
		  display `svyr`preload_village''
		   keep if preload_village == `preload_village'
			  if low == 1 local surv`preload_village'`var' = 1 
			  if high == 1 local surv`preload_village'`var' = 2
			  if low == 0 & high == 0 & preload_village == `preload_village' local surv`preload_village'`var' = 0
			  di "surv`preload_village' = `surv`preload_village'`var''"
		  summ treatment_num
			   quietly {
        * Get the treatment value for the current village
        sum treat if preload_village == `preload_village', meanonly
			  local treat = `r(max)'
			 *local treat`preload_village' =":lab treatment `treat'"
			 *local treat`preload_village' = `"`treat`preload_village''"'
			if r(mean) == 0 local treat_label = "Control"
        else if r(mean) == 1 local treat_label = "Male Reserve"
        else if r(mean) == 2 local treat_label = "Female Reserve"
        else if r(mean) == 3 local treat_label = "Open"
    }
    
    * Create a local variable for the village with the treatment label
    local treat`preload_village' = "`treat_label'"
		  restore
		}
		
	}

	* Stats for each surveyor 
	use `file2', clear
	qui ds status_*
	foreach var in `r(varlist)'{
		foreach preload_village of local preload_villages {
			
			* Making sure that there are observations 
			sum `var' if preload_village==`preload_village'
			if r(N)>=0{
				* Stats for each surveyor: mean and sum (count) 
				estpost tabstat `var' if preload_village ==`preload_village', ///
				stat(mean sum)
				mat avg = e(mean)
				mat sum1 = e(sum)

				local val1 = round((avg[1,1]*100),1) // in percentages 
				local val2 = sum1[1,1]
				local val = "`val1' (`val2')" // to fill the text 
			
				* Adding colors 
				if `surv`preload_village'`var'' == 1 local surv`preload_village'`var'_v = "\textcolor{red}{`val'}" // bottom 3
				if `surv`preload_village'`var'' == 2 local surv`preload_village'`var'_v = "\textcolor{blue}{`val'}" // top 3 
				if `surv`preload_village'`var'' == 0 local surv`preload_village'`var'_v = "`val'"
	  
				di "`preload_village' `surv`preload_village'`var'_v'"
			}
		}
	}	

	* Filling the text 
	foreach preload_village of local preload_villages {	
		count if preload_village == `preload_village'
		file write `f' _n ""`svyr`preload_village''" & `treat`preload_village'' & `surv`preload_village'status_1_v' & `surv`preload_village'status_2_v' & `surv`preload_village'status_3_v' & `surv`preload_village'status_4_v' & `surv`preload_village'status_7_v' & `surv`preload_village'status_8_v' & `surv`preload_village'status_9_v' & `surv`preload_village'status_13_v' & `r(N)' \\"
	}

	* Stats for all surveyors 
	qui ds status_*
	foreach var in `r(varlist)'{
		* Count number of observations per status 
		count if `var' == 1
		local `var'_N = `r(N)'
	  
		* Mean each status 
		sum `var', d
		local val1 = string(round(`r(mean)'*100, 1)) // in percentage 
	  
		preserve
		  collapse (sum) `var', by(preload_village) // count 
		  qui sum `var', d
		  local val2 = string(round(`r(mean)', 1))
		restore
	  
		local `var'_mean = "`val1' (`val2')"
	}

	* Total number of observations
	cap qui sum status_1 
	local N = `r(N)'

	* Total stats
	file write `f' _n "\textbf{Mean} & & \textbf{`status_1_mean'} & \textbf{`status_2_mean'} & \textbf{`status_3_mean'} & \textbf{`status_4_mean'} & \textbf{`status_7_mean'} & \textbf{`status_8_mean'} & \textbf{`status_9_mean'} & \textbf{`status_13_mean'} & \textbf{`N'}   \\"
	file write `f' _n "\textbf{Median - \% only} & & \textbf{`status_1_p50'} & \textbf{`status_2_p50'} & \textbf{`status_3_p50'} & \textbf{`status_4_p50'} & \textbf{`status_7_p50'} & \textbf{`status_8_p50'} & \textbf{`status_9_p50'} & \textbf{`status_13_p50'} \textbf{`N'}   \\"
	file write `f' _n "\hline"
	file write `f' _n "Total & & `status_1_N' & `status_2_N' & `status_3_N' & `status_4_N' & `status_7_N' & `status_8_N' & `status_9_N' & `status_13_N' & `N' \\"
	  
	* Table Footer  
	file write `f' _n "\hline \hline \end{tabular}" 
	file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Table depicts distribution of respondent \textit{condensed} final statuses by village for all data till $S_DATE. Values in brackets are frequencies. (2) Values in blue are the top 3 ranked percentages for a category. (3) Values in red are bottom 3 ranked percentages for a category. (4) Values are rounded to the nearest percent. \end{tablenotes}"
	*file write `f' _n	"\end{threeparttable}} \end{table} \end{landscape}" 
	file write `f' _n	"\end{threeparttable}} \end{table}" 
	file close `f'	

**************************************************************************	
	**# 	2.1 Surveyor level table without teams - used in final packet
**************************************************************************	
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/surveyor_durations.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Survey Duration - All Dates, Baseline}" _n ///
		"\centering \onehalfspacing  \tiny  " _n ///
		"{\begin{threeparttable}\begin{tabular}{11*{20}{cc}} \hline \hline " _n 
		
	file write `f' _n "Surveyor & \shortstack{All \\ Sections} & Consent & \shortstack{HH \\ roster} & \shortstack{HH \\ expenditure} & \shortstack{Women's \\work} & Norms & Mobility & LFP & \shortstack{Job \\ Info} & N \\"
	file write `f' _n "& Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) & Mean (sd) \\ \hline" 
keep if surv_complete == 1 
	tempfile file 
	save `file'

// 	* Stats 

	foreach var in duration consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration {
		
 		use `file', clear 
 		* Mean of each status by surveyor 
		collapse (mean) `var' (firstnm) surveyor_name, by(surveyor)
		
		* Median 
		sum `var', detail
		local median = `r(p50)' * 100
		local `var'_p50 = string(round(`median',1))
		
		* Rank means 
		sort `var', stable 
		gen rank=_n
		
		qui sum rank 
		gen low = rank <= 3 // bottom 3
		gen high = rank > `r(max)' - 3 // top 3 
		
		* Creating locals to fill the text 
		levelsof surveyor, local(surveyors) 
		
		foreach surveyor of local surveyors {
		  preserve
		  levelsof surveyor_name if surveyor==`surveyor', ///
		  local(svyr`surveyor') // storing surveyor name 
		  local svyr`surveyor'=`"`svyr`surveyor''"'
		  display `svyr`surveyor''
		   keep if surveyor == `surveyor'
			  if low == 1 local surv`surveyor'`var' = 1 
			  if high == 1 local surv`surveyor'`var' = 2
			  if low == 0 & high == 0 & surveyor == `surveyor' local surv`surveyor'`var' = 0
			  di "surv`surveyor' = `surv`surveyor'`var''"
		  restore
		}
		
	}

	* Stats for each surveyor 
	use `file', clear
	qui ds duration consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration 
	foreach var in `r(varlist)'{
		foreach surveyor of local surveyors {
			
			* Making sure that there are observations 
			sum `var' if surveyor==`surveyor'
			if r(N)>=0{
				* Stats for each surveyor: mean and sum (count) 
				estpost tabstat `var' if surveyor ==`surveyor', stat(mean sum)
				mat avg = e(mean)
				mat sum1 = e(sum)

				local val1 = round((avg[1,1]*100),1) // in percentages 
				local val2 = sum1[1,1]
				local val = "`val1' (`val2')" // to fill the text 
			
				* Adding colors 
				if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v = "\textcolor{red}{`val'}" // bottom 3
				if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v = "\textcolor{blue}{`val'}" // top 3 
				if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v = "`val'"
	  
				di "`surveyor' `surv`surveyor'`var'_v'"
			}
		}
	}	

	* Filling the text 
	foreach surveyor of local surveyors {	
		count if surveyor == `surveyor'
		file write `f' _n ""`svyr`surveyor''" & `surv`surveyor'status_1_v' & `surv`surveyor'status_2_v' & `surv`surveyor'status_3_v' & `surv`surveyor'status_4_v' & `surv`surveyor'status_7_v' & `surv`surveyor'status_8_v' & `surv`surveyor'status_9_v' & `surv`surveyor'status_13_v' & `r(N)' \\"
	}

	* Stats for all surveyors 
	qui ds duration consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration 
	foreach var in `r(varlist)' {
		* Count number of observations per status 
		count if `var' == 1
		local `var'_N = `r(N)'
	  
		* Mean each status 
		sum `var', d
		local val1 = string(round(`r(mean)'*100, 1)) // in percentage 
	  
		preserve
		  collapse (sum) `var', by(surveyor) // count 
		  qui sum `var', d
		  local val2 = string(round(`r(mean)', 1))
		restore
	  
		local `var'_mean = "`val1' (`val2')"
	}

	* Total number of observations
	cap qui sum duration if surv_complete == 1 
	local N = `r(N)'

	* Total stats
	file write `f' _n "\textbf{Mean} & \textbf{`status_1_mean'} & \textbf{`status_2_mean'} & \textbf{`status_3_mean'} & \textbf{`status_4_mean'} & \textbf{`status_7_mean'} & \textbf{`status_8_mean'} & \textbf{`status_9_mean'} & \textbf{`status_13_mean'} & \textbf{`N'}   \\"
	file write `f' _n "\textbf{Median - \% only} & \textbf{`status_1_p50'} & \textbf{`status_2_p50'} & \textbf{`status_3_p50'} & \textbf{`status_4_p50'} & \textbf{`status_7_p50'} & \textbf{`status_8_p50'} & \textbf{`status_9_p50'} & \textbf{`status_13_p50'} \textbf{`N'}   \\"
	file write `f' _n "\hline"
	file write `f' _n "Total & `status_1_N' & `status_2_N' & `status_3_N' & `status_4_N' & `status_7_N' & `status_8_N' & `status_9_N' & `status_13_N' & `N' \\"
	  
	* Table Footer  
	file write `f' _n "\hline \hline \end{tabular}" 
	file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Table depicts distribution of respondent \textit{condensed} final statuses by surveyor for all data till $S_DATE. Values in brackets are frequencies. (2) Values in blue are the top 3 ranked percentages for a category. (3) Values in red are bottom 3 ranked percentages for a category. (4) Values are rounded to the nearest percent. \end{tablenotes}"
	*file write `f' _n	"\end{threeparttable}} \end{table} \end{landscape}" 
	file write `f' _n	"\end{threeparttable}} \end{table}" 
	file close `f'	
	
********************************************************************************
**#		3. Section Duration  - used
********************************************************************************

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	**# Generate overall duration var 
		
		foreach var in consent_duration hh_roster_duration ///
		norms_duration mobility_duration phq4_duration ///
		hh_exp_duration ww_duration lfp_duration job_info_duration {
			gen `var'_mi = 0
			replace `var'_mi = `var' if `var' != .
		}
		
		gen overall_duration = consent_duration_mi + ///
		hh_roster_duration_mi ///
		+ norms_duration_mi + mobility_duration_mi + phq4_duration_mi + ///
		hh_exp_duration_mi + ww_duration_mi + lfp_duration_mi + ///
		job_info_duration_mi
		
		foreach var in consent_duration hh_roster_duration ///
		norms_duration mobility_duration phq4_duration ///
		hh_exp_duration ww_duration lfp_duration job_info_duration {
			drop `var'_mi
		}
		
		lab var overall_duration "Duration in m. (All survey sections)"

	**# 	3.1. Section times & consent times 

	**#		3.1.1 Females, completed surveys

		 loc femaleduration ///
		 duration overall_duration ///
		 intro_duration consent_duration hh_roster_duration ///
		 hh_exp_duration ww_barg_duration ww_duration norms_duration ///
		 mobility_duration phq4_duration lfp_duration job_info_duration ///
		 hypo_duration
	
		eststo clear
		
		preserve 
		
			keep if resp_sex == 2 & surv_complete == 1
			eststo: estpost sum `femaleduration', d

			esttab, label replace ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  
				
			loc title ///
			"Summary Statistics - Duration (Baseline, Completed Female Surveys)"
			loc note "Note: Duration for completed female surveys"
			esttab using "$tables/Baseline/Durations_compwomen.tex", ///
			label replace style(tex) booktabs ///
			noabbrev nogaps nonum nonote nomtit eqlabels(none) ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  ///
			prehead( \begin{table}[H] \centering \onehalfspacing  ///
			\begin{adjustbox}{max width=.9\textwidth} ///
			\begin{threeparttable} ///
			\label{} ///
			\caption{`title'} ///
			{\begin{tabular}{lcccccc} \midrule \midrule &  \\) ///
			postfoot( \hline \end{tabular}} ///
			\begin{tablenotes}[flushleft] \small \item `note' ///
			\end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table})
			
		restore
		
	**#		3.1.2 Females, attempted surveys		

		preserve 
		
			keep if resp_sex == 2 
			eststo: estpost sum `femaleduration', d

			esttab, label replace ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  
				
			loc title ///
			"Summary Statistics - Duration (Baseline, Attempted Female Surveys)"
			loc note "Note: Duration for all female surveys"
			esttab using "$tables/Baseline/Durations_women.tex", ///
			label replace style(tex) booktabs ///
			noabbrev nogaps nonum nonote nomtit eqlabels(none) ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  ///
			prehead( \begin{table}[H] \centering \onehalfspacing  ///
			\begin{adjustbox}{max width=.9\textwidth} ///
			\begin{threeparttable} ///
			\label{} ///
			\caption{`title'} ///
			{\begin{tabular}{lcccccc} \midrule \midrule &  \\) ///
			postfoot( \hline \end{tabular}} ///
			\begin{tablenotes}[flushleft] \small \item `note' ///
			\end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table})
			
		restore
		
	**#		3.1.3 Males, completed surveys


		 loc maleduration ///
		 duration overall_duration ///
		 intro_duration consent_duration hh_roster_duration ///
		 hh_exp_duration ww_duration norms_duration ///
		 mobility_duration lfp_duration job_info_duration ///
		 hypo_duration
	
		eststo clear
		
		preserve 
		
			keep if resp_sex == 1 & surv_complete == 1
			eststo: estpost sum `maleduration', d

			esttab, label replace ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  
				
			loc title ///
			"Summary Statistics - Duration (Baseline, Completed Male Surveys)"
			loc note "Note: Duration for completed male surveys"
			esttab using "$tables/Baseline/Durations_compmen.tex", ///
			label replace style(tex) booktabs ///
			noabbrev nogaps nonum nonote nomtit eqlabels(none) ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  ///
			prehead( \begin{table}[H] \centering \onehalfspacing  ///
			\begin{adjustbox}{max width=.9\textwidth} ///
			\begin{threeparttable} ///
			\label{} ///
			\caption{`title'} ///
			{\begin{tabular}{lcccccc} \midrule \midrule &  \\) ///
			postfoot( \hline \end{tabular}} ///
			\begin{tablenotes}[flushleft] \small \item `note' ///
			\end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table})
			
		restore
		
	**#		3.1.4 Males, attempted surveys		

		preserve 
		
			keep if resp_sex == 1
			eststo: estpost sum `maleduration', d

			esttab, label replace ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  
				
			loc title ///
			"Summary Statistics - Duration (Baseline, Attempted Male Surveys)"
			loc note "Note: Duration for all male surveys"
			esttab using "$tables/Baseline/Durations_men.tex", ///
			label replace style(tex) booktabs ///
			noabbrev nogaps nonum nonote nomtit eqlabels(none) ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  ///
			prehead( \begin{table}[H] \centering \onehalfspacing  ///
			\begin{adjustbox}{max width=.9\textwidth} ///
			\begin{threeparttable} ///
			\label{} ///
			\caption{`title'} ///
			{\begin{tabular}{lcccccc} \midrule \midrule &  \\) ///
			postfoot( \hline \end{tabular}} ///
			\begin{tablenotes}[flushleft] \small \item `note' ///
			\end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table})
			
		restore		
		
	**#		3.1.5 Overall completed surveys 

		 loc duration_vars ///
		 duration intro_duration overall_duration ///
		 consent_duration hh_roster_duration ///
		 hh_exp_duration ww_barg_duration ww_duration norms_duration ///
		 mobility_duration phq4_duration lfp_duration job_info_duration ///
		 hypo_duration
	
		eststo clear
		
		preserve 
		
			keep if surv_complete == 1
			eststo: estpost sum `duration_vars', d

			esttab, label replace ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  
				
			loc title ///
			"Summary Statistics - Duration (Baseline, Completed Surveys)"
			loc note "Note: Duration for completed surveys; PHQ-4 section durations only applies to female respondents."
			esttab using "$tables/Baseline/Durations_comp.tex", ///
			label replace style(tex) booktabs ///
			noabbrev nogaps nonum nonote nomtit eqlabels(none) ///
			cells("count(label(N) fmt(%10.0f)) mean(label(Mean) fmt(%10.3f)) sd(label(SD) fmt(%10.3f)) p50(label(Median) fmt(%10.3f)) min(label(Min) fmt(%10.3f)) max(label(Max) fmt(%10.3f))")  ///
			prehead( \begin{table}[H] \centering \onehalfspacing  ///
			\begin{adjustbox}{max width=.9\textwidth} ///
			\begin{threeparttable} ///
			\label{} ///
			\caption{`title'} ///
			{\begin{tabular}{lcccccc} \midrule \midrule &  \\) ///
			postfoot( \hline \end{tabular}} ///
			\begin{tablenotes}[flushleft] \small \item `note' ///
			\end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table})
			
		restore	
		
		
********************************************************************************
	**#		4 Eligibility stats 
********************************************************************************
	
	*Essentially, why does the household fail eligibility?
	
	preserve
	
	sum counts if surv_complete == 1
	local max = `r(N)'
	
	la def eligi_short ///
	1 "Complete"	///
	2 "Appointment" ///
	3 "Refused" ///
	4 "Resp unavailable" ///
	5 "House locked" ///
	6 "Resp unwell/dead" ///
	7 "Other(hh status)" ///
	8 "Female ineligible" ///
	9 "Male ineligible" ///
	10 "Both ineligible" ///
	11 "No bank account" ///
	12 "Consent denied" ///
	13 "Survey incomplete"
	la values survey_status eligi_short
	
	 histogram survey_status, discrete frequency gap(70) addlabel ///
	 ylabel(0(100)`max') ///
	 ytitle("Count") xtitle("Eligibility status") ///
	 xlabel(1(1)13, ///
	 angle(forty_five) valuelabel) ///
	 title("Household Eligibility - Any Survey Attempt") scheme(cleanplots) 

		graph export "${figures}/Baseline/household_eligible.pdf", replace
	
		keep if latest_attempt == 1
		histogram survey_status, discrete frequency gap(70) addlabel ///
		ylabel(0(100)`max') ///
		ytitle("Count") xtitle("Eligibility status") ///
		xlabel(1(1)13, ///
		angle(forty_five) valuelabel) ///
		title("Household Eligibility - Latest Survey Attempt") scheme(cleanplots) 

		graph export "${figures}/Baseline/household_eligible2.pdf", replace
		restore

********************************************************************************
		**# 5. Balance checks
********************************************************************************

********************************************************************************
**#		5.1 Difference in means, complete surveys
********************************************************************************
	
	**# 	5.1.1 Female completes
	
	preserve
	
	use "${mapping_temp_pii}/mapping_ww_scto_2025-02-12.dta", clear
	duplicates drop hhid, force
	tempfile mapping
	save `mapping'
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	merge m:1 hhid using `mapping', force
	drop if _m == 2
	drop _m
	keep if resp_sex == 2 & surv_complete == 1
	*& lfp_duration != .
	
	gen control = 0
	replace control = 1 if treatment_num == 0
	gen t1 = 0
	replace t1 = 1 if treatment_num == 1
	gen t2 = 0
	replace t2 = 1 if treatment_num == 2
	gen t3 = 0
	replace t3 = 1 if treatment_num == 3
	label var control "Control"
	label var t1 "Male reserve(Low)"
	label var t2 "Female reserve(Low)"
	label var t3 "Open category"
	
	cd "${tables}/Baseline/"
	
	swindex dec_expensive_yn dec_market_yn dec_clothes_yn dec_visit dec_health, ///
	gen(bp_index)
	la var bp_index "Bargaining power index"
	
	// Work for pay in last 30 days
	gen work_for_pay = .
	loc p "paid_work_name_"
	replace work_for_pay = 1 if `p'agri == 1 | `p'animalhusb == 1 | ///
	`p'selfemp == 1 | `p'shg == 1 | `p'casagrielse == 1 | ///
	`p'privatecasnonagri == 1 | `p'nrega == 1 | `p'salaried == 1 | ///
	`p'other == 1 
	replace work_for_pay = 0 if `p'agri == 0 & `p'animalhusb == 0 & ///
	`p'selfemp == 0 & `p'shg == 0 & `p'casagrielse == 0 & ///
	`p'privatecasnonagri == 0 & `p'nrega == 0 & `p'salaried == 0 & ///
	`p'other == 0
	lab var work_for_pay "Worked for pay in last 30 days"
	
	//norms index 
	swindex norm1 norm2 norm3 norm4 norm5 wom_pay1 wom_pay2 wom_pay3, ///
	gen(norms_index)
	la var norms_index "Norms index"
	
	la var norm1 "When jobs are scarce, men should \\have more rights to a job"
	la var norm2 "When a woman earns money, she should be\\ free to spend it however she likes"
	la var norm3 "If the household earns enough, it is better \\that a woman does not work for pay"
	la var norm4 "A family should supervise how a woman\\ is using smartphones"
	la var norm5 "It is appropriate for a married woman to\\ use smartphones whenever she wants"
	la var wom_pay1 "Woman should never work for pay"
	la var wom_pay2 "Woman should not work for pay \\outside the house"
	la var wom_pay3 "Woman should not work for pay \\outside the village"
	la var paid_work_name_salaried "Worked a regular/salaried job \\in last 30 days"
	
	local OUTCOME bp_index norm1 norm2 norm3 norm4 norm5 norms_index ///
	work_for_pay pay_work_yn paid_work_name_salaried
	run "${hfc_code}/balance_prog.do"
	eststo clear
	ttestTable2 "`OUTCOME'" "balancediff_femcomp" ///
	"Experimental Balance - Female Respondents (Complete baseline surveys)" ///
	"bal" "\specialcell{Control\\Mean}" ///
	"\specialcell{Male\\Reserve\\(Difference)}" ///
	"\specialcell{Female\\Reserve\\(Difference)}" ///
	"\specialcell{Open\\Category\\(Difference)}"
	
	restore

	**# 	11.2.2 Male completes
	
	preserve
	
	use "${mapping_temp_pii}/mapping_ww_scto_2025-02-12.dta", clear
	duplicates drop hhid, force
	tempfile mapping
	save `mapping'
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	merge m:1 hhid using `mapping', force
	

	keep if resp_sex == 1 & surv_complete == 1 & lfp_duration != .
	
	gen control = 0
	replace control = 1 if treatment_num == 0
	gen t1 = 0
	replace t1 = 1 if treatment_num == 1
	gen t2 = 0
	replace t2 = 1 if treatment_num == 2
	gen t3 = 0
	replace t3 = 1 if treatment_num == 3
	label var control "Control"
	label var t1 "Male reserve(Low)"
	label var t2 "Female reserve(Low)"
	label var t3 "Open category"
	
	cd "${tables}/Baseline/"
	
	
	
	// Work for pay in last 30 days
	gen work_for_pay = .
	loc p "paid_work_name_"
	replace work_for_pay = 1 if `p'agri == 1 | `p'animalhusb == 1 | ///
	`p'selfemp == 1 | `p'shg == 1 | `p'casagrielse == 1 | ///
	`p'privatecasnonagri == 1 | `p'nrega == 1 | `p'salaried == 1 | ///
	`p'other == 1 
	replace work_for_pay = 0 if `p'agri == 0 & `p'animalhusb == 0 & ///
	`p'selfemp == 0 & `p'shg == 0 & `p'casagrielse == 0 & ///
	`p'privatecasnonagri == 0 & `p'nrega == 0 & `p'salaried == 0 & ///
	`p'other == 0
	lab var work_for_pay "Worked for pay in last 30 days"
	
	
	swindex norm1 norm2 norm3 norm4 norm5 wom_pay1 wom_pay2 wom_pay3, ///
	gen(norms_index)
	la var norms_index "Norms index"
	
	la var norm1 "When jobs are scarce, men should \\have more rights to a job"
	la var norm2 "When a woman earns money, she should be\\ free to spend it however she likes"
	la var norm3 "If the household earns enough, it is better \\that a woman does not work for pay"
	la var norm4 "A family should supervise how a woman\\ is using smartphones"
	la var norm5 "It is appropriate for a married woman to\\ use smartphones whenever she wants"
	la var wom_pay1 "Woman should never work for pay"
	la var wom_pay2 "Woman should not work for pay \\outside the house"
	la var wom_pay3 "Woman should not work for pay \\outside the village"
	
	
	local OUTCOME work_for_pay norm1 norm2 norm3 norm4 norm5 norms_index
	run "${hfc_code}/balance_prog.do"
	eststo clear
	ttestTable2 "`OUTCOME'" "balancediff_malecomp" ///
	"Experimental Balance - Male Respondents (Complete baseline surveys)" ///
	"bal" "\specialcell{Control\\Mean}" ///
	"\specialcell{Male\\Reserve\\(Difference)}" ///
	"\specialcell{Female\\Reserve\\(Difference)}" ///
	"\specialcell{Open\\Category\\(Difference)}"
	
	restore

	
	**# 	11.2.3 HH completes
	
	preserve
	use "${mapping_temp_pii}/mapping_ww_scto_2025-02-12.dta", clear
	duplicates drop hhid, force
	tempfile mapping
	save `mapping'
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	merge m:1 hhid using `mapping', force
	
	keep if surv_complete == 1 & lfp_duration != .
	
	gen control = 0
	replace control = 1 if treatment_num == 0
	gen t1 = 0
	replace t1 = 1 if treatment_num == 1
	gen t2 = 0
	replace t2 = 1 if treatment_num == 2
	gen t3 = 0
	replace t3 = 1 if treatment_num == 3
	label var control "Control"
	label var t1 "Male reserve(Low)"
	label var t2 "Female reserve(Low)"
	label var t3 "Open category"
	
	cd "${tables}/Baseline/"

	destring education hh_stay rich_screening sp_own sp_available hh_*_income ///
	hh_land_su_* exp_hh_1 exp_nf_* fem_job, replace
	
	gen general_caste = 0
	replace general_caste = 1 if caste_cat == 1
	lab var general_caste "Caste: General"
	gen sc_caste = 0
	replace sc_caste = 1 if caste_cat == 2
	lab var sc_caste "Caste: SC"
	gen st_caste = 0
	replace st_caste = 1 if caste_cat == 3
	lab var st_caste "Caste: ST"
	gen obc_caste = 0
	replace obc_caste = 1 if caste_cat == 4
	lab var obc_caste "Caste: OBC"
	
	gen hh_income = hh_wage_income + hh_other_income
	gen hh_land = hh_land_su_ag + hh_land_su_nonag
	gen hh_exp = exp_hh_1 + exp_nf_hhfarm + exp_nf_educ + exp_nf_health + ///
	exp_nf_tobalc + exp_nf_fempersonal + exp_nf_othpersonal + exp_nf_ceremonial ///
	+ exp_nf_homeimp + exp_nf_othdaily 
	*replace age = . if age == .k
	*replace education = . if age == .k
	
	lab var hh_stay "No. of adult household residents"
	lab var rich_screening "Does household own car/tractor/\\truck/AC?"
	lab var sp_own "Does any household member\\own a smartphone?"
	lab var sp_available "Is this smartphone available for\\use?"
	lab var hh_income "Household income (farm and\\nonfarm) in last 30 days"
	lab var hh_land "Household (ag and non-ag)\\land holdings (kattha)"
	lab var hh_exp "Household expenditure (food\\and non-food) in last 30 days"
	lab var fem_job "No. of literate HH women in \\salaried jobs"
	*lab var male_leave "No. of literate HH men leaving village for work that can use a smartphone"
	
	local OUTCOME hh_stay rich_screening sp_own sp_available hh_income hh_land ///
	hh_exp general_caste sc_caste st_caste obc_caste
	run "${hfc_code}/balance_prog.do"
	eststo clear
	ttestTable2 "`OUTCOME'" "balancediff_hhcomp" ///
	"Experimental Balance - Households (Complete baseline surveys)" ///
	"bal" "\specialcell{Control\\Mean}" ///
	"\specialcell{Male\\Reserve\\(Difference)}" ///
	"\specialcell{Female\\Reserve\\(Difference)}" ///
	"\specialcell{Open\\Category\\(Difference)}"
	
	restore
	
********************************************************************************
**# 12. Female-male relations
********************************************************************************  
	
	preserve
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	/*
	la list resp_fem_relation 
	// what is the relation of final_male_resp to final_fem_resp
	final_female
	resp_fem_relation:
           2 Spouse
           3 Son or
          12 Father-in-law
          20 Brother- in-law
	*/
	
	destring resp_relation, replace
	label define relation_spouse ///
			1 "Spouse" ///
			0 "Non-spouse" 
	label values resp_relation relation_spouse
	lab var resp_relation "Spouse"
	
	gen non_relation_spouse = .
	replace non_relation_spouse = 1 if resp_relation == 0
	replace non_relation_spouse = 0 if resp_relation == 1

	label define non_relation_spouse ///
			1 "Non-spouse" ///
			0 "Spouse" 
	label values non_relation_spouse non_relation_spouse
	lab var non_relation_spouse "Non-spouse"
	keep if surv_complete == 1

	graph bar (sum) resp_relation (sum) non_relation_spouse, ///
	over(treatment_num) bar(1, fcolor(gs1) lcolor(none)) ///
	bar(2, fcolor(gs6%40) lcolor(none)) ///
	blabel(bar) ytitle("Count") ///
	title("Relation between Male and Female Respondent (Baseline, Complete Surveys)") ///
	legend(on order(1 "Spouse" 2 "Non-spouse") ///
	rows(1) position(6)) scheme(cleanplots)
	gr export "${figures}/Baseline/bl_resprelation.pdf", replace
	restore
	

********************************************************************************
**# 10. Replacement graphs
********************************************************************************  
// Export tabs for ward and rank
// rank among latest attempt; gp id, supervisor, surveyor level. 

	*use "${baseline_temp_pii}survey_cleaned_temp_2024-09-28.dta", clear
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	encode preload_villagename, gen(preload_village)
	preserve

	destring rank, replace

	hist rank if latest_attempt == 1, ///
	discrete frequency ///
	by(supervisor, ///
	title("Supervisor-level Sample Rank (BL): Overall (Latest Attempt Only)")) ///
	width(1) scheme(cleanplots) xline(15) xtitle("Sample Rank") ///
	xlabel(0(5)60) ytitle("Frequency")
	gr export "${figures}/Baseline/rank_1.pdf", replace
	
	restore
	
	preserve

	destring rank, replace

	hist rank if latest_attempt == 1, ///
	discrete frequency ///
	by(preload_village, ///
	title("Village-level Sample Rank (BL): Overall (Latest Attempt Only)")) ///
	width(1) scheme(cleanplots) xline(15) xtitle("Sample Rank") ///
	xlabel(0(5)60) ytitle("Frequency")
	gr export "${figures}/Baseline/rank_2.pdf", replace
	
	restore
	
********************************************************************************
**# 	4. Missingness  
********************************************************************************		
********************************************************************************
	**#     4.1 Missing & flags table for male only
********************************************************************************

	* Only female vars

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	rename *mobility_level* *ml*
	loc household "norm1 norm2 norm3 norm4 norm5"
	loc phq "phq4_1 phq4_2 phq4_3 phq4_4"
	loc hh2 "hlc_yn_hours hlc_yn_prefmen hlc_yn_lackskills hlc_yn_safety hlc_yn_judgement hlc_yn_femtravelout hlc_yn_workwithmen hlc_yn_ownpref hlc_yn_fampressure hlc_yn_health"
	loc hh3 "ml_FrRelMohalla ml_FrRelVillage ml_FrRelNeighVillage ml_MktNeighVill ml_MktVill ml_HealthVill ml_HealthNeighVill ml_NGOVill ml_NGONeighVill ml_CinemaVill ml_CinemaNeighVill ml_ReligiousVill phq4_2 phq4_3 phq4_1 phq4_4 "
	
	cd "${tables}/Baseline/"
	preserve

	local onlyfem "`household' `hh2' `hh3'"
	loc name : word 1 of `onlyfem'
	*flags `onlyfem', outpath("$tables/flags_`name'_$date.tex")
	flag_all_treatments `onlyfem'
	restore		
		
	preserve
	desc `onlyfem'
	loc outpath "$tables/Baseline/Missing_all.tex"
	hfctablemiss `onlyfem', outpath("$tables/Baseline/Missing_all$date.tex")
	restore
	
	preserve
	desc `phq'
	keep if resp_sex == 2
	loc outpath "$tables/Baseline/Missing_phq.tex"
	hfctablemiss `phq', outpath("$tables/Baseline/Missing_phq$date.tex")
	restore	
	
********************************************************************************
**# 	1.9 Daily attempts by gender (surveyor_gender)
********************************************************************************

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
			
			preserve
			
		levelsof resp_sex, local(sex) clean
		foreach s of local sex {
		if `s' == 1 local title "Male Survey"
		else local title "Female Survey"

		// Check if there are any observations for the given surveyor gender
		qui sum surveyday if surveyor_gender == `s'
		local total = `r(N)'

		if r(N) > 0 {
			// Use twoway bar chart for attempts_surv
			twoway (bar surveyday surveyor if resp_sex == `s', ///
			barwidth(0.25) fcolor(gs6) lcolor(none)), ///
				ytitle("Count") xtitle("Surveyor Name") ///
				xlabel(1(1)44, labels angle(ninety) valuelabel) ///
				title("`title's attempted", size(medium) place(left)) ///
				graphregion(color(white)) ///
				legend(on order(- "{bf:`total'} surveys attempted as of ${S_DATE}") ///
				ring(1) pos(6) size(small) region(style(none) lcolor(none) ///
				fcolor(teal%60))) ///
				name(gra`s', replace) nodraw
		}
		else {
			// Handle the case where no data is available
			gr tw scatteri 1 1 "No `title' attempts", ///
				mlabpos(0) msym(i) ///
				yscale(off noline) xscale(off noline) ///
				plotregion(style(none)) ///
				graphregion(color(white)) ///
				name(gra`s', replace) nodraw
			}
		}

		// Combine the graphs for male and female surveys
		gr combine gra1 gra2, title("No. of survey attempts by gender - Baseline", ///
		size(medium)) xsize(16) ysize(9)

		graph export "${figures}/Baseline/svy-attempted-sexwise.pdf", replace
		graph drop _all
		
		**# 	1.10 Daily completes by gender (surveyor_gender)	
			
		levelsof resp_sex, local(sex) clean
		foreach s of local sex {
		if `s' == 1 local title "Male Survey"
		else local title "Female Survey"

		// Check if there are any observations for the given surveyor gender
		qui sum surveyday_comp if surveyor_gender == `s'
		local total = `r(N)'

		if r(N) > 0 {
			// Use twoway bar chart for attempts_surv
			twoway (bar surveyday_comp surveyor if resp_sex == `s', ///
			barwidth(0.25) fcolor(gs6) lcolor(none)), ///
				ytitle("Count") xtitle("Surveyor Name") ///
				xlabel(1(1)44, labels angle(ninety) valuelabel) ///
				title("`title's completed", size(medium) place(left)) ///
				graphregion(color(white)) ///
				legend(on order(- "{bf:`total'} surveys completed as of ${S_DATE}") ///
				ring(1) pos(6) size(small) region(style(none) lcolor(none) ///
				fcolor(teal%60))) ///
				name(gra`s', replace) nodraw
		}
		else {
			// Handle the case where no data is available
			gr tw scatteri 1 1 "No `title' attempts", ///
				mlabpos(0) msym(i) ///
				yscale(off noline) xscale(off noline) ///
				plotregion(style(none)) ///
				graphregion(color(white)) ///
				name(gra`s', replace) nodraw
			}
		}	

		// Combine the graphs for male and female surveys
		gr combine gra1 gra2, ///
		title("No. of survey completes by gender - Baseline", ///
		size(medium)) xsize(16) ysize(9)

		graph export "${figures}/Baseline/svy-completed-sexwise.pdf", replace
		graph drop _all		
		
		restore
	
********************************************************************************
**# Surveyor-level durations 
********************************************************************************

  tempname f
  file open `f' using "$tables/Baseline/duration_males_cumul.tex", write replace
  
  ** Header
  file write `f' "\begin{landscape} \begin{table}[H] \caption{Duration (males) - All Dates, Baseline}" _n ///
    "\centering \onehalfspacing \small " _n ///
    "\begin{adjustbox}{max width=\linewidth} {\begin{threeparttable}\begin{tabular}{l*{18}{cc}} \hline \hline " _n ///
	
  
  file write `f' _n " & \multicolumn{2}{c}{Consent} & \multicolumn{2}{c}{HH Roster} & \multicolumn{2}{c}{HH Exp} & \multicolumn{2}{c}{Women's Work} & \multicolumn{2}{c}{Norms} & \multicolumn{2}{c}{Mobility} & \multicolumn{2}{c}{LFP} & \multicolumn{2}{c}{Job Info} & \multicolumn{2}{c}{Duration} & \multicolumn{1}{c}{N} \\"
  file write `f' _n "& mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 \\ \hline" 
      
  tempfile file 
  save `file'
  
  keep if survey_status == 1 & surveyor_gender == 1 //male
  
  foreach var of varlist consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration job_info_duration duration {
    tempfile file2
    save `file2'
  
    collapse (mean) `var', by(surveyor)
  
    sum `var', d
    local `var'_p50 = string(round(`r(p50)', 2))
    local `var'_mean = string(round(`r(mean)', 2))
    count if ~missing(`var')
    local `var'_N = `r(N)'
  
    sort `var'
    gen rank = _n 
    
    sum rank
    gen low = rank <= 3
    gen high = rank > `r(max)' - 3
  
    levelsof surveyor, local(surveyors)
    foreach surveyor of local surveyors {
      preserve
        keep if surveyor == `surveyor'
        if low == 1 local surv`surveyor'`var' = 1
        if high == 1 local surv`surveyor'`var' = 2
        if low == 0 & high == 0 & surveyor == `surveyor' local surv`surveyor'`var' = 0
        di "`:lab surveyor `surveyor'', surv`surveyor'`var': `surv`surveyor'`var''"
      restore
    }
  
    use `file2', clear
  }
  
  use `file', clear
  
  foreach var of varlist consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration job_info_duration duration {
  
    foreach surveyor of local surveyors {
  
      cap estpost tabstat `var' if surveyor == `surveyor' & survey_status == 1, stat(mean p50)
      if _rc != 0 {
        mat avg = 0
        mat med = 0
      }
      else {
        mat avg = e(mean)
        mat med = e(p50)
      }
  
      local val1 = string((round(avg[1,1]),2))
      
      if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v1 = "\textcolor{red}{`val1'}"
      if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v1 = "\textcolor{blue}{`val1'}"
      if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v1 = "`val1'"
      
      di "`:lab surveyor `surveyor'', surv`surveyor'`var'_v1: `surv`surveyor'`var'_v1'"
    
    
      local val2 = string((round(med[1,1]),2))
      
      if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v2 = "\textcolor{red}{`val2'}"
      if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v2 = "\textcolor{blue}{`val2'}"
      if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v2 = "`val2'"
      
      di "`:lab surveyor `surveyor'', surv`surveyor'`var'_v2: `surv`surveyor'`var'_v2'"
      
    }
  
  }	
  
  
  foreach surveyor of local surveyors {
    count if surveyor == `surveyor' & (survey_status == 1)
    file write `f' _n "`: lab surveyor `surveyor'' & `surv`surveyor'consent_duration_v1' & `surv`surveyor'consent_duration_v2' & `surv`surveyor'hh_roster_duration_v1' & `surv`surveyor'hh_roster_duration_v2' & `surv`surveyor'hh_exp_duration_v1' & `surv`surveyor'hh_exp_duration_v2'& `surv`surveyor'ww_duration_v1' & `surv`surveyor'ww_duration_v2'& `surv`surveyor'norms_duration_v1' & `surv`surveyor'norms_duration_v2' & `surv`surveyor'mobility_duration_v1' & `surv`surveyor'mobility_duration_v2' & `surv`surveyor'lfp_duration_v1' & `surv`surveyor'lfp_duration_v2' & `surv`surveyor'job_info_duration_v1' & `surv`surveyor'job_info_duration_v2' & `surv`surveyor'duration_v1' & `surv`surveyor'duration_v2' & `r(N)' \\"
  }
  
  
  ** Total averages
  sum duration if survey_status == 1 & surveyor_gender == 1
  file write `f' _n "\textbf{Average} & \textbf{`consent_duration_mean'}  & \textbf{`consent_duration_p50'}  & \textbf{`hh_roster_duration_mean'}  & \textbf{`hh_roster_duration_p50'}  & \textbf{`hh_exp_duration_mean'}  & \textbf{`hh_exp_duration_p50'}  & \textbf{`ww_durationww_duration_mean'}  & \textbf{`ww_duration_p50'} & \textbf{`norms_duration_mean'}  & \textbf{`norms_duration_p50'}  & \textbf{`mobility_duration_mean'}  & \textbf{`mobility_duration_p50'}   & \textbf{`lfp_duration_mean'}  & \textbf{`lfp_duration_p50'} & \textbf{`job_info_duration_mean'}  & \textbf{`job_info_duration_p50'}  & \textbf{`duration_mean'} & \textbf{`duration_p50'} & `r(N)'  \\"
  
  ** Footer
  file write `f' _n "\hline \hline \end{tabular}" 
  file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Sample comprises of complete surveys (BL) only till $S_DATE. (2) Survey duration is calculated as a summation of consent and section duration (and thus excludes introduction). (2) Table depicts average duration by surveyor. (3) Values in red are bottom 3 ranked means for a category. (4)  Values in blue are top 3 ranked means for a category. (5) Values are rounded to the nearest minute. \end{tablenotes}"
  file write `f' _n	" \end{threeparttable}} \end{adjustbox} \end{table} \end{landscape}" 
  file close `f'
  
  *****************
  **# Fem surveyors 
  *****************
  
    tempname f
  file open `f' using "$tables/Baseline/duration_females_cumul.tex", write replace
  
  ** Header
  file write `f' "\begin{landscape} \begin{table}[H] \caption{Duration (females) - All Dates, Baseline}" _n ///
    "\centering \onehalfspacing \small " _n ///
    "\begin{adjustbox}{max width=\linewidth} {\begin{threeparttable}\begin{tabular}{l*{18}{cc}} \hline \hline " _n ///
	
  
  file write `f' _n " & \multicolumn{2}{c}{Consent} & \multicolumn{2}{c}{HH Roster} & \multicolumn{2}{c}{HH Exp} & \multicolumn{2}{c}{Women's Work} & \multicolumn{2}{c}{Norms} & \multicolumn{2}{c}{Mobility} & \multicolumn{2}{c}{LFP} & \multicolumn{2}{c}{Job Info} & \multicolumn{2}{c}{Duration} & \multicolumn{1}{c}{N} \\"
  file write `f' _n "& mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 & mean & p50 \\ \hline" 
      
  tempfile file 
  save `file'
  
  keep if survey_status == 1 & surveyor_gender == 2 //female
  
  foreach var of varlist consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration job_info_duration duration {
    tempfile file2
    save `file2'
  
    collapse (mean) `var', by(surveyor)
  
    sum `var', d
    local `var'_p50 = string(round(`r(p50)', 2))
    local `var'_mean = string(round(`r(mean)', 2))
    count if ~missing(`var')
    local `var'_N = `r(N)'
  
    sort `var'
    gen rank = _n 
    
    sum rank
    gen low = rank <= 3
    gen high = rank > `r(max)' - 3
  
    levelsof surveyor, local(surveyors)
    foreach surveyor of local surveyors {
      preserve
        keep if surveyor == `surveyor'
        if low == 1 local surv`surveyor'`var' = 1
        if high == 1 local surv`surveyor'`var' = 2
        if low == 0 & high == 0 & surveyor == `surveyor' local surv`surveyor'`var' = 0
        di "`:lab surveyor `surveyor'', surv`surveyor'`var': `surv`surveyor'`var''"
      restore
    }
  
    use `file2', clear
  }
  
  use `file', clear
  
  foreach var of varlist consent_duration hh_roster_duration ///
	hh_exp_duration ww_duration norms_duration ///
	mobility_duration lfp_duration job_info_duration duration {
  
    foreach surveyor of local surveyors {
  
      cap estpost tabstat `var' if surveyor == `surveyor' & survey_status == 1, stat(mean p50)
      if _rc != 0 {
        mat avg = 0
        mat med = 0
      }
      else {
        mat avg = e(mean)
        mat med = e(p50)
      }
  
      local val1 = string((round(avg[1,1]),2))
      
      if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v1 = "\textcolor{red}{`val1'}"
      if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v1 = "\textcolor{blue}{`val1'}"
      if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v1 = "`val1'"
      
      di "`:lab surveyor `surveyor'', surv`surveyor'`var'_v1: `surv`surveyor'`var'_v1'"
    
    
      local val2 = string((round(med[1,1]),2))
      
      if `surv`surveyor'`var'' == 1 local surv`surveyor'`var'_v2 = "\textcolor{red}{`val2'}"
      if `surv`surveyor'`var'' == 2 local surv`surveyor'`var'_v2 = "\textcolor{blue}{`val2'}"
      if `surv`surveyor'`var'' == 0 local surv`surveyor'`var'_v2 = "`val2'"
      
      di "`:lab surveyor `surveyor'', surv`surveyor'`var'_v2: `surv`surveyor'`var'_v2'"
      
    }
  
  }	
  
  
  foreach surveyor of local surveyors {
    count if surveyor == `surveyor' & (survey_status == 1)
    file write `f' _n "`: lab surveyor `surveyor'' & `surv`surveyor'consent_duration_v1' & `surv`surveyor'consent_duration_v2' & `surv`surveyor'hh_roster_duration_v1' & `surv`surveyor'hh_roster_duration_v2' & `surv`surveyor'hh_exp_duration_v1' & `surv`surveyor'hh_exp_duration_v2'& `surv`surveyor'ww_duration_v1' & `surv`surveyor'ww_duration_v2'& `surv`surveyor'norms_duration_v1' & `surv`surveyor'norms_duration_v2' & `surv`surveyor'mobility_duration_v1' & `surv`surveyor'mobility_duration_v2' & `surv`surveyor'lfp_duration_v1' & `surv`surveyor'lfp_duration_v2' & `surv`surveyor'job_info_duration_v1' & `surv`surveyor'job_info_duration_v2' & `surv`surveyor'duration_v1' & `surv`surveyor'duration_v2' & `r(N)' \\"
  }
  
  
  ** Total averages
  sum duration if survey_status == 1 & surveyor_gender == 2
  file write `f' _n "\textbf{Average} & \textbf{`consent_duration_mean'}  & \textbf{`consent_duration_p50'}  & \textbf{`hh_roster_duration_mean'}  & \textbf{`hh_roster_duration_p50'}  & \textbf{`hh_exp_duration_mean'}  & \textbf{`hh_exp_duration_p50'}  & \textbf{`ww_durationww_duration_mean'}  & \textbf{`ww_duration_p50'} & \textbf{`norms_duration_mean'}  & \textbf{`norms_duration_p50'}  & \textbf{`mobility_duration_mean'}  & \textbf{`mobility_duration_p50'}   & \textbf{`lfp_duration_mean'}  & \textbf{`lfp_duration_p50'} & \textbf{`job_info_duration_mean'}  & \textbf{`job_info_duration_p50'}  & \textbf{`duration_mean'} & \textbf{`duration_p50'} & `r(N)'  \\"
  
  ** Footer
  file write `f' _n "\hline \hline \end{tabular}" 
  file write `f' _n "\begin{tablenotes}[para,flushleft] \footnotesize \textbf{Note:} (1) Sample comprises of complete surveys (BL) only till $S_DATE. (2) Survey duration is calculated as a summation of consent and section duration (and thus excludes introduction). (2) Table depicts average duration by surveyor. (3) Values in red are bottom 3 ranked means for a category. (4)  Values in blue are top 3 ranked means for a category. (5) Values are rounded to the nearest minute. \end{tablenotes}"
  file write `f' _n	" \end{threeparttable}} \end{adjustbox} \end{table} \end{landscape}" 
  file close `f'
  
********************************************************************************
**# Are later treated in the village more progressive?
********************************************************************************
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	preserve
	keep if surv_complete == 1 
	
	foreach var in norm1 norm3 norm4 {
		gen `var'_recode = .
		replace `var'_recode = 2 if `var' == 3
		replace `var'_recode = 3 if `var' == 2
		// Levels: agree (1), neutral (2), disagree (3) - disagree points to progressive beliefs
	}
	
	foreach var in norm2 norm5 {
		gen `var'_recode = .
		replace `var'_recode = 1 if `var' == 2
		replace `var'_recode = 2 if `var' == 3
		replace `var'_recode = 3 if `var' == 1
		// Levels: disagree (1), neutral (2), agree (3) - agree points to progressive beliefs
	}
	
	gen permission_yn_recode = .
	replace permission_yn_recode = 1 if permission_yn == 0
	replace permission_yn_recode = 0 if permission_yn == 1
	// Levels: no (1), yes (0) - no points to more progressive norms
	
	swindex norm1_recode norm2_recode norm3_recode norm4_recode norm5_recode, ///
	gen(norms_index)
	lab var norms_index "Norms index (Higher values = More progressive norms)"
	
	swindex dec_expensive_yn dec_market_yn dec_clothes_yn dec_visit ///
	permission_yn_recode, gen(decision_index)
	lab var decision_index ///
	"Permission for decision making (Higher = More progressive)"
	
	destring curr_village, replace
	sort curr_village survey_date
	by curr_village (survey_date): gen attempt_day = ///
	sum(survey_date != survey_date[_n-1])
	lab var attempt_day "Survey attempt day in given village"
	
	foreach var in norms_index decision_index {
		bysort treatment attempt_day: egen mean_`var' = mean(`var')
		bysort treatment attempt_day: egen median_`var' = median(`var')
	}
	
	graph twoway connected mean_norms_index median_norms_index ///
	mean_decision_index median_decision_index ///
	attempt_day, by(treatment, ///
	title("Progressiveness of norms & decisions")) ///
	legend(pos(6) rows(1) size(small)) ///
	ytitle("Index (higher is more progressive)") ///
	xtitle("Attempt day in village")
	
	graph export "${figures}/Baseline/blnorms.pdf", replace
	
	encode treatment, gen(treatment_encoded)
	// 1 is control
	gen control = 0
	replace control = 1 if treatment_encoded == 1
	
	foreach var in norms_index decision_index {
		bysort attempt_day control: egen mean_`var'2 = mean(`var')
		bysort attempt_day control: egen median_`var'2 = median(`var')
	}
	
	lab define treatment_encoded2 ///
	1 "Control" ///
	0 "Treatment"
	lab values control treatment_encoded2
	
	graph twoway connected mean_norms_index2 median_norms_index2 ///
	mean_decision_index2 median_decision_index2 ///
	attempt_day, by(control, ///
	title("Progressiveness of norms & decisions in Pooled Treatment")) ///
	legend(pos(6) rows(1) size(small)) ///
	ytitle("Index (higher is more progressive)") ///
	xtitle("Attempt day in village")
	
	graph export "${figures}/Baseline/blnorms2.pdf", replace
		
	restore
	
********************************************************************************
**# Understanding the extent of norms invariability
*******************************************************************************	
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_2024-10-29.dta", clear
	
	bysort resp_sex: tab flag_norm if surv_complete == 1
	
	/*
	
	Stats from 2024-10-29 data:
	
	-> resp_sex = Male

  flag_norm |      Freq.     Percent        Cum.
------------+-----------------------------------
          0 |        554       84.19       84.19
          1 |        104       15.81      100.00
------------+-----------------------------------
      Total |        658      100.00

---------------------------------------------------------------------------------------------------------
-> resp_sex = Female

  flag_norm |      Freq.     Percent        Cum.
------------+-----------------------------------
          0 |        585       89.18       89.18
          1 |         71       10.82      100.00
------------+-----------------------------------
      Total |        656      100.00

*/

bysort resp_sex: tab norm1 if surv_complete == 1 & flag_norm == 1

/*
---------------------------------------------------------------------------------------------------------
-> resp_sex = Male

   When jobs are scarce in |
 the community, men should |
 have more rights to a job |
                      than |      Freq.     Percent        Cum.
---------------------------+-----------------------------------
                     Agree |        104      100.00      100.00
---------------------------+-----------------------------------
                     Total |        104      100.00

---------------------------------------------------------------------------------------------------------
-> resp_sex = Female

   When jobs are scarce in |
 the community, men should |
 have more rights to a job |
                      than |      Freq.     Percent        Cum.
---------------------------+-----------------------------------
                     Agree |         59       83.10       83.10
                  Disagree |         12       16.90      100.00
---------------------------+-----------------------------------
                     Total |         71      100.00


*/
	gen norm_testing = norm1
	replace norm_testing = 0 if flagged != 1
	lab def norm_testing ///
	0 "Varies" ///
	1 "Always agree" ///
	2 "Always disagree" ///
	3 "Always neutral"
	lab values norm_testing norm_testing	
	bysort resp_sex: tab norm_testing if surv_complete == 1  
	bysort resp_sex: tab norm_testing surveyor if surv_complete == 1  
	
	keep if surv_complete == 1
	gen agree = 0
	replace agree = 1 if norm_testing == 1
	gen disagree = 0
	replace disagree = 1 if norm_testing == 2
	gen novar = 0
	replace novar = 1 if norm_testing == 1 | norm_testing == 2
	bysort surveyor: egen surveyor_total = sum(counts)
	bysort surveyor: egen surveyor_agree = sum(agree)
	bysort surveyor: egen surveyor_disagree = sum(disagree)
	bysort surveyor: egen surveyor_novar = sum(novar)
	
	* Flag some of the all disagree surveys
	
	preserve
	
	keep if disagree == 1
	keep key surveyor
	gen flag = "All disagrees"
	
	export excel using "${data}/2_Output/data quality monitoring/main/HFCs/Flags/disagrees_30oct2024.xls", firstrow(variables) replace
	
	restore
	
	duplicates drop surveyor, force
	
	gen novar_pct = round((surveyor_novar/surveyor_total)*100)
	
	lab var novar_pct "% of completed surveys that have no variation in norms"
	lab var surveyor_total "Total completes by surveyor"
	lab var surveyor_agree "Total surveys with all agrees in norms by surveyor"
	lab var surveyor_disagree "Total surveys with all disagrees in norms by surveyor"
	lab var surveyor_agree "Total surveys with no variations in norms by surveyor"
	
	preserve
	
		keep if resp_sex == 1 // Male
		
		graph bar (mean) surveyor_agree ///
		(mean) surveyor_disagree ///
		(mean) surveyor_total, ///
		over(surveyor, sort(surveyor_total) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Variation in Norms - Male Surveys at Baseline") ///
		graphregion(color(white)) ///
		legend(on order(1 "Only agrees" 2 "Only disagrees" 3 "Total completed surveys") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(5)50)
		graph export ///
		"${figures}/Baseline/norms_variation_males_1.pdf", replace
		
		graph bar (mean) surveyor_novar ///
		(mean) novar_pct, ///
		over(surveyor, sort(novar_pct) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Variation in Norms - Male Surveys at Baseline") ///
		graphregion(color(white)) ///
		legend(on order(1 "count of no variation surveys" 2 "% of total surveys that have no variation in norms") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(5)50)
		graph export ///
		"${figures}/Baseline/norms_variation_males_2.pdf", replace
		
	restore
	
		preserve
	
		keep if resp_sex == 2 // Female
		
		graph bar (mean) surveyor_agree ///
		(mean) surveyor_disagree ///
		(mean) surveyor_total, ///
		over(surveyor, sort(surveyor_total) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Variation in Norms - Female Surveys at Baseline") ///
		graphregion(color(white)) ///
		legend(on order(1 "Only agrees" 2 "Only disagrees" 3 "Total completed surveys") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(5)50)
		graph export ///
		"${figures}/Baseline/norms_variation_females_1.pdf", replace
		
		graph bar (mean) surveyor_novar ///
		(mean) novar_pct, ///
		over(surveyor, sort(novar_pct) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Variation in Norms - Female Surveys at Baseline") ///
		graphregion(color(white)) ///
		legend(on order(1 "count of no variation surveys" 2 "% of total surveys that have no variation in norms") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(5)25)
		graph export ///
		"${figures}/Baseline/norms_variation_females_2.pdf", replace
		
	restore
	
	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_2024-10-29.dta", clear
	
	bysort resp_sex: tab flag_norm treatment_num if surv_complete == 1
	
	/*
	
	-> resp_sex = Male

           |              Treatment Status
 flag_norm |   Control  Male Rese  Female Re       Open |     Total
-----------+--------------------------------------------+----------
         0 |        58        185        135        176 |       554 
         1 |        23         34         23         24 |       104 
-----------+--------------------------------------------+----------
     Total |        81        219        158        200 |       658 

---------------------------------------------------------------------------------------------------------
-> resp_sex = Female

           |              Treatment Status
 flag_norm |   Control  Male Rese  Female Re       Open |     Total
-----------+--------------------------------------------+----------
         0 |        71        202        132        180 |       585 
         1 |         9         17         26         19 |        71 
-----------+--------------------------------------------+----------
     Total |        80        219        158        199 |       656 

	 */
	bysort resp_sex: tab norm1 treatment_num if ///
	surv_complete == 1 & flag_norm == 1
	
	/* 
	
	---------------------------------------------------------------------------------------------------------
-> resp_sex = Male

 When jobs are scarce |
in the community, men |
     should have more |              Treatment Status
 rights to a job than |   Control  Male Rese  Female Re       Open |     Total
----------------------+--------------------------------------------+----------
                Agree |        23         34         23         24 |       104 
----------------------+--------------------------------------------+----------
                Total |        23         34         23         24 |       104 

---------------------------------------------------------------------------------------------------------
-> resp_sex = Female

 When jobs are scarce |
in the community, men |
     should have more |              Treatment Status
 rights to a job than |   Control  Male Rese  Female Re       Open |     Total
----------------------+--------------------------------------------+----------
                Agree |         6         15         23         15 |        59 
             Disagree |         3          2          3          4 |        12 
----------------------+--------------------------------------------+----------
                Total |         9         17         26         19 |        71 

				
				*/
				
	tab flag_norm treatment_num if surv_complete == 1	
	
	/*
	
	
           |              Treatment Status
 flag_norm |   Control  Male Rese  Female Re       Open |     Total
-----------+--------------------------------------------+----------
         0 |       129        387        267        356 |     1,139 
         1 |        32         51         49         43 |       175 
-----------+--------------------------------------------+----------
     Total |       161        438        316        399 |     1,314 

	 */
	 
	 tab education if surv_complete == 1 & flag_norm == 1
	 
	 /*
	 
           1 Agree
           2 Disagree
           3 Neither agree nor disagree
		   
		   */
	preserve
	
	 foreach num in 1 3 4 {
		gen norm`num'_rc = norm`num'
	 }
	 
	 foreach num in 2 5 {
	 	gen norm`num'_rc = .
		replace norm`num'_rc = 3 if norm`num' == 3
		replace norm`num'_rc = 1 if norm`num' == 2
		replace norm`num'_rc = 2 if norm`num' == 1
	 }
	 
	  * For recodes, 1 points to conservative, 2 to liberal
	 
	 foreach num in 1 2 3 4 5 {
	 	gen two_lib_`num' = .
		replace two_lib_`num' = 1 if norm`num'_rc == 2
		replace two_lib_`num' = 0 if norm`num'_rc == 1 |norm`num'_rc == 3
	 }
	 
	 gen two_lib = two_lib_1 + two_lib_2 + two_lib_3 + two_lib_4 + two_lib_5
	 keep if surv_complete == 1
	 gen exactly_two = 0
	 replace exactly_two = 1 if two_lib == 2
	 replace flag_norm = 0 if norm1 == 2 & flag_norm == 1 // To change all disagrees to not flagged
	 
	 collapse (sum) exactly_two flag_norm, by(treatment_num)
	 gen flagged_percent = (flag_norm/exactly_two)*100
	 
	 restore
	 
	 * Male
	 summ duration if surv_comp == 1 & resp_sex == 1, de
	 sum duration if flag_norm == 1 & surv_comp == 1 & resp_sex == 1, de
	 
	 * Female
	 summ duration if surv_comp == 1 & resp_sex == 2, de
	 sum duration if flag_norm == 1 & surv_comp == 1 & resp_sex == 2, de
	 
********************************************************************************
**# Additional stats
********************************************************************************

		di "Average number of surveys completed in a day = $mean_daily_surveys_completed_bl"
		di "Average number of surveys completed in a day by each surveyor = $mean_daily_completed_svyor_bl"
		
		preserve
		
		keep if vill_day == 1 | vill_day == 2 // this gets rid of mop-ups
		
		* Overall per day productivity
		keep if surv_complete == 1
		bysort survey_date: egen daily_surveys = sum(counts)
		duplicates drop survey_date, force
		sum daily_surveys
		local mean_daily_survs = `r(mean)'
		glo mean_daily_surveys2 "`mean_daily_survs'"
		
		restore
	
	* Overall per surveyor per day productivity
	
	preserve
	keep if vill_day == 1 | vill_day == 2 // this gets rid of mop-ups
	
		keep if surv_complete == 1
		bysort survey_date: egen daily_surveys = sum(counts)
		duplicates drop survey_date surveyor, force
		bysort survey_date: egen num_daily_svyor = sum(counts)
		duplicates drop survey_date, force
		gen avg_svyor_daily = daily_surveys/num_daily_svyor
		sum avg_svyor_daily 
		local mean_daily_survs = `r(mean)'
		glo mean_daily_comp2 "`mean_daily_survs'"
	
	restore
		
	di "Average number of surveys completed in a day (excluding mop ups) = $mean_daily_surveys2"
		di "Average number of surveys completed in a day by each surveyor (excluding mop ups) = $mean_daily_comp2"

********************************************************************************
***								END OF CODE									 ***
********************************************************************************

