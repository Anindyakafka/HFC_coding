********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  October 29,  2024
*       THIS VERSION   Oct 29,  2024
*       LAST RUN       -

*       AUTHOR         Harnoor Kaur

********************************************************************************
**#                          PLAN OF THE PROCEDURE                          ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Making BL HFC tables (10 day versions)
****                                                    
****  NOTES: This do-file does not compile a .tex file	
****  
****————————————————————————————————————————————————————————————————————————****
********************************************************************************

	// Set greyscale color scheme (choose between s2mono or s1color for different greyscale effects)
	clear all

	set scheme s2mono, perm
	net describe grc1leg, from(http://www.stata.com/users/vwiggins)

	// Apply cleanplots theme (you can comment this if not needed)
	set scheme cleanplots, perm

	include "${d3}/05_Data/1_Code/data quality monitoring/main/hfcs/00_globals.do"
	do "${hfc_code}/hfcmiss-prog.do"
	do "${hfc_code}/flags-prog.do"
	do "${hfc_code}/balance_prog.do"

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday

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
	
	cd "${tables}/Baseline/"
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
		 hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/p1_surveyor_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/p1_surveyor_`v'_td.tex", write ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/surveyor_1_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "${tables}/Baseline/surveyor_2_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/surveyor_2_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL -Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/surveyor_2_`v'_td.tex", ///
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
			hfctable_td `v'
		}
		
		else {
			local var = subinstr("`v'", "_", "\_", .) 
			local title "\textbf{`var' by surveyor (BL - Last 10 survey days)}" 
			
			tempname f
			cap file close `f'
			file open `f' using "$tables/Baseline/p1_surveyor_`v'_td.tex", ///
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
    title("Total Daily Survey Attempts (Last 10 days) - Baseline") scheme(cleanplots) ///
	caption("{bf:`total'} surveys attempted in last 10 survey days, as of ${latest_date}", ///
	size(small) position(6) box fcolor(teal%60)) ///
    graphregion(color(white)) legend(off)
	
	graph export "${figures}/Baseline/svy-totattempts_td.pdf", replace
	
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
    title("Total Daily Completed Surveys (Last 10 days) - Baseline") scheme(cleanplots) ///
	caption("{bf:`total2'} surveys completed in last 10 survey days, as of ${latest_date}", ///
	size(small) position(6) box fcolor(teal%60)) ///
    graphregion(color(white)) legend(off)
	
	graph export "${figures}/Baseline/svy-totcompattempts_td.pdf", replace
	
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
		title("Daily Survey Attempts vs Completes (Last 10 days) - Baseline") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date} (last 10 days)", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) legend(on order(1 "Attempts" 2 "Completes") ///
		rows(1) position(6)) scheme(cleanplots)
		graph export "${figures}/Baseline/svy-totcompattempts_td.pdf", ///
		replace
		
	restore
	
	**# 	1.4: Surveyor-level completes vs attempts - overall
	
	preserve
	
		sum counts
		local total = `r(N)'
		sum counts if surv_complete == 1
		local total2 = `r(N)'
		bysort surveyor: sum counts
		local max = `r(max)'
	
		gen id = 1
		bysort surveyor: egen attempts_surveyor = count(id)
		bysort surveyor: egen completes = count(id) if surv_complete == 1
		graph bar (mean) attempts_surveyor (mean) completes, over(surveyor, ///
		sort(attempts_surveyor) descending ///
		label(angle(ninety))) ///
		ytitle("Count") ///
		bar(1, color(gs6)) bar(2, color(gs12)) ///
		title("Surveyor-Level Overall Survey Attempts vs Completes (Last 10 days) - Baseline") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date} (last 10 days)", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) legend(on order(1 "Attempts" 2 "Completes") ///
		rows(1) position(6)) scheme(cleanplots) ///
		ylabel(0(25)100)
		graph export "${figures}/Baseline/svyor-totcompattempts_td.pdf", replace
		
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
		title("Surveyor-Level Overall Survey Completes (BL, as % of attempts, last 10 days)") ///
		caption("{bf:`total'} surveys attempted & {bf: `total2'} surveys completed as of ${latest_date} (last 10 days)", ///
		size(small) position(6) box fcolor(teal%60)) ///
		graphregion(color(white)) ///
		scheme(cleanplots) ///
		ylabel(0(25)100)
		graph export "${figures}/Baseline/svyor-totcompattempts2_td.pdf", replace
		
	restore
	
*------------------------------------------------------------------------------*
**# 2. Surveyor level table for final status of completed surveys 			   *
*------------------------------------------------------------------------------*

**************************************************************************	
	**# 	2.1 Surveyor level table without teams - used in final packet
**************************************************************************	
	
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/surveyor_final_status_td.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (in \%) - Last 10 Dates, Baseline}" _n ///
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
	
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday
	
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/supervisor_final_status_td.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (Supervisors, in \%) - Last 10 Dates, Baseline}" _n ///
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
	
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday
	
	encode preload_villagename, gen(preload_village)
	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/village_final_status_td.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Final Status (By village, in \%) - Last 10 Dates, Baseline}" _n ///
		"\centering \onehalfspacing  \tiny  " _n ///
		"{\begin{threeparttable}\begin{tabular}{11*{18}{cc}} \hline \hline " _n 
		
	file write `f' _n "Village & Complete & Appointment & Refused & \shortstack{Resp \\ unavailable} & \shortstack{Other \\reason} & \shortstack{Female \\ ineligible} & \shortstack{Male \\ ineligible} & \shortstack{Survey \\incomplete} & N \\"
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
		collapse (mean) `var' (firstnm) preload_villagename, by(preload_village)
		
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
		file write `f' _n ""`svyr`preload_village''" & `surv`preload_village'status_1_v' & `surv`preload_village'status_2_v' & `surv`preload_village'status_3_v' & `surv`preload_village'status_4_v' & `surv`preload_village'status_7_v' & `surv`preload_village'status_8_v' & `surv`preload_village'status_9_v' & `surv`preload_village'status_13_v' & `r(N)' \\"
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
	file write `f' _n "\textbf{Mean} & \textbf{`status_1_mean'} & \textbf{`status_2_mean'} & \textbf{`status_3_mean'} & \textbf{`status_4_mean'} & \textbf{`status_7_mean'} & \textbf{`status_8_mean'} & \textbf{`status_9_mean'} & \textbf{`status_13_mean'} & \textbf{`N'}   \\"
	file write `f' _n "\textbf{Median - \% only} & \textbf{`status_1_p50'} & \textbf{`status_2_p50'} & \textbf{`status_3_p50'} & \textbf{`status_4_p50'} & \textbf{`status_7_p50'} & \textbf{`status_8_p50'} & \textbf{`status_9_p50'} & \textbf{`status_13_p50'} \textbf{`N'}   \\"
	file write `f' _n "\hline"
	file write `f' _n "Total & `status_1_N' & `status_2_N' & `status_3_N' & `status_4_N' & `status_7_N' & `status_8_N' & `status_9_N' & `status_13_N' & `N' \\"
	  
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
	
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday

	tempname f
	cap file close `f'
	file open `f' using "$tables/Baseline/surveyor_durations_td.tex", ///
	write replace 
	file write `f' "\begin{table}[H] \caption{Survey Duration - Last 10 Dates, Baseline}" _n ///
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
	
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday
	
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
			"Summary Statistics - Duration (Baseline, Completed Female Surveys in last 10 days)"
			loc note "Note: Duration for completed female surveys"
			esttab using "$tables/Baseline/Durations_compwomen_td.tex", ///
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
			"Summary Statistics - Duration (Baseline, Attempted Female Surveys in last 10 days)"
			loc note "Note: Duration for all female surveys"
			esttab using "$tables/Baseline/Durations_women_td.tex", ///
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
			"Summary Statistics - Duration (Baseline, Completed Male Surveys in last 10 days)"
			loc note "Note: Duration for completed male surveys"
			esttab using "$tables/Baseline/Durations_compmen_td.tex", ///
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
			"Summary Statistics - Duration (Baseline, Attempted Male Surveys in last 10 days)"
			loc note "Note: Duration for all male surveys"
			esttab using "$tables/Baseline/Durations_men_td.tex", ///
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
			"Summary Statistics - Duration (Baseline, Completed Surveys in last 10 days)"
			loc note "Note: Duration for completed surveys; PHQ-4 section durations only applies to female respondents."
			esttab using "$tables/Baseline/Durations_comp_td.tex", ///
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
**# 	4. Missingness  
********************************************************************************		
********************************************************************************
	**#     4.1 Missing & flags table for male only
********************************************************************************

	* Only female vars

	use "${baseline_temp_pii}/02_Cleaned/survey_cleaned_temp_$date.dta", clear
	
	// Filter the data for 10 days 
	
	preserve
	
		keep survey_date
		duplicates drop
		sort survey_date
		gen rank = _n
		keep if rank == _N - 9 // Keeps only date 10 days back
		levelsof survey_date, local(10day) 
		global tenday `10day'
		display "Global last10_dates: $tenday"
	
	restore

	keep if survey_date >= $tenday
	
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
	loc outpath "$tables/Baseline/Missing_all_td.tex"
	hfctablemiss `onlyfem', outpath("$tables/Baseline/Missing_all$date_td.tex")
	restore
	
	preserve
	desc `phq'
	keep if resp_sex == 2
	loc outpath "$tables/Baseline/Missing_phq_td.tex"
	hfctablemiss `phq', outpath("$tables/Baseline/Missing_phq$date_td.tex")
	restore	
	
	
********************************************************************************
**# Surveyor-level durations 
********************************************************************************

  tempname f
  file open `f' using "$tables/Baseline/duration_males_cumul_td.tex", write replace
  
  ** Header
  file write `f' "\begin{landscape} \begin{table}[H] \caption{Duration (males) - Last 10 Survey Dates, Baseline}" _n ///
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
  file open `f' using "$tables/Baseline/duration_females_cumul_td.tex", write replace
  
  ** Header
  file write `f' "\begin{landscape} \begin{table}[H] \caption{Duration (females) - Last 10 Survey Dates, Baseline}" _n ///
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
***								END OF CODE									 ***
********************************************************************************


	
