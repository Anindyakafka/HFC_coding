// 001_shells.do
// for HH survey


cap prog drop hfctable
prog define hfctable
	syntax varlist, [sixday]



	local outvars: word count `varlist'
	
	forvalues i=1/`outvars' {
	
		local outcome `: word `i' of `varlist''
		local outname : variable label `outcome'
		local outname = subinstr("`macval(outname)'","$","\\$",.)
		local outname = subinstr("`macval(outname)'","{","\{",.)
		local outname = subinstr("`macval(outname)'","}","\}",.)
		
		foreach vtype in surveyor { // for each surveyor 
	
			local title "\textbf{`outcome' by `vtype':} `macval(outname)'"
			noi: di "`macval(title)'"
			tempvar nonmissct
			bysort `vtype': egen `nonmissct'=count(`outcome')
			count if `nonmissct'==0 
				if `r(N)'> 0 {
					local labs = ""
					local vallab : value label `vtype'
					quietly levelsof `vtype' if `nonmissct'==0
					foreach l in `r(levels)' {
						local labs = "`labs' `: label `vallab' `l''"
					}
					local notes "`labs' had ONLY missing responses for this variable"
				}
			
			*Go through levels
			quietly sum `vtype' if `nonmissct'>0
			local smin `r(min)'
			local smax `r(max)'
			levelsof `vtype' if `nonmissct'>0, local(lvls)
	
			foreach vvalue in `lvls'{
	
				*local slab: label `vtype' `vvalue' // surveyor value label
				levelsof `vtype'_name if  `vtype'==`vvalue', local(slab)
				estpost tabstat `outcome' if `vtype'==`vvalue', listwise statistics(mean p50 p25 p75 min max sd count) columns(statistics) esample 	

				*Add stats for counting different types of missings
				local lc
				quietly count if `outcome'==.o & `vtype'==`vvalue'
				local c1 = `r(N)'
					if `c1'<10{
						local c1indent \MyIndent
					}
					if `c1'>9 & `c1'<100{
						local c1indent \MyIndenttwo						
					}
					if `c1'>99{
						local c1indent \MyIndentthree					
					}	
				
				quietly count if `outcome'==.w & `vtype'==`vvalue'
				local c2 = `r(N)'
					if `c2'<10{
						local c2indent \MyIndent
					}
					if `c2'>9 & `c2'<100{
						local c2indent \MyIndenttwo						
					}
					if `c2'>99{
						local c2indent \MyIndentthree						
					}			
				
				quietly count if `outcome'==.k & `vtype'==`vvalue'
				local c3 = `r(N)'
					if `c3'<10{
						local c3indent \MyIndent
					}
					if `c3'>9 & `c3'<100{
						local c3indent \MyIndenttwo						
					}
					if `c3'>99{
						local c3indent \MyIndentthree						
					}	

				quietly count if `outcome'==.c & `vtype'==`vvalue'
				local c4 = `r(N)'
					if `c4'<10{
						local c4indent \MyIndent
					}
					if `c4'>9 & `c4'<100{
						local c4indent \MyIndenttwo						
					}
					if `c4'>99{
						local c4indent \MyIndentthree						
					}				
				
				* Other Missing 
				quietly count if (mi(`outcome')) & `outcome'!=.o & `outcome'!=.w & `outcome'!=.k & `outcome'!=.c & `vtype'==`vvalue'
				local c5 = `r(N)'
				
				* Number of distinct observations 
				quietly tab `outcome' if `vtype'==`vvalue'
				local c6 = `r(r)'
				
				*setup local if this is the first value of the cut var
				local lc "`c1' `c1indent' `c2' `c2indent' `c3' `c3indent' \MyIndent `c5' \MyIndent \MyIndent \MyIndent `c6'" 
				
				if "`sixday'" == "" local filename "`vtype'_`outcome'"
				else local filename "sd_`vtype'_`outcome'"

				*First State
				if `vvalue'==`smin'{
					esttab using "hh_`filename'.tex", cells("count(label(\makecell{Non \\ Missing})) mean(fmt(2) label(Mean)) sd(fmt(2)) p50 p25 p75 min max") not noobs label nomtitle ///
						   varlabels(`outcome' `slab') varwidth(80) ///
						   eqlabels(`e(eqlabels)') ///			
						   labcol2("`lc'", title(".o \MyIndent .w \MyIndent .k \MyIndent \makecell{Other \\ Missing} \MyIndent \makecell{Distinct \\ Values}")) ///
						   replace nostar unstack fragment compress tex nonum /// 
						   prehead("`toptext' \begin{table}[H] \begin{adjustbox}{max width=\textwidth} \begin{threeparttable} \caption{`macval(title)'} {\begin{tabular}{l*{1}{llllrrrrr}} \hline & \multicolumn{2}{c}{Counts} & \multicolumn{6}{c}{Stats} \\ \cmidrule(lr){2-3} \cmidrule(lr){4-10}") 		
				}
		
				*Middle States
				if `vvalue'!=`smin'{
					esttab using "hh_`filename'.tex", cells("count(label(\makecell{Non \\ Missing})) mean(fmt(2) label(Mean)) sd(fmt(2)) p50 p25 p75 min max") b(1) not noobs label ///
						   eqlabels(, none) collabels( ,none) varlabels(`outcome' `slab') varwidth(80) ///
						   labcol2("`lc'") ///
						   append nostar unstack fragment compress tex nonumbers nomtitle  
				}	
						
			}
				
			*NOW DO OVERALL ACROSS ALL Surveyor IDs
			estpost tabstat `outcome', listwise statistics(mean p50 p25 p75 min max sd count) columns(statistics) esample 	

			*Add stats for counting different types of missings
			local lc
			quietly count if `outcome'==.o
			local c1 = `r(N)'
				if `c1'<10{
					local c1indent \MyIndent
				}
				if `c1'>9 & `c1'<100{
					local c1indent \MyIndenttwo						
				}
				if `c1'>99{
					local c1indent \MyIndentthree					
				}	
			quietly count if `outcome'==.w
			local c2 = `r(N)'
				if `c2'<10{
					local c2indent \MyIndent
				}
				if `c2'>9 & `c2'<100{
					local c2indent \MyIndenttwo						
				}
				if `c2'>99{
					local c2indent \MyIndentthree						
				}			
			quietly count if `outcome'==.k
			local c3 = `r(N)'
				if `c3'<10{
					local c3indent \MyIndent
				}
				if `c3'>9 & `c3'<100{
					local c3indent \MyIndenttwo						
				}
				if `c3'>99{
					local c3indent \MyIndentthree						
				}				

			quietly count if `outcome'==.c
			local c4 = `r(N)'
				if `c4'<10{
					local c4indent \MyIndent
				}
				if `c4'>9 & `c4'<100{
					local c4indent \MyIndenttwo						
				}
				if `c4'>99{
					local c4indent \MyIndentthree						
				}	

			quietly count if (mi(`outcome')) & `outcome'!=.o & `outcome'!=.w & `outcome'!=.k & `outcome'!= .c 
			local c5 = `r(N)'					 
			
			* Number of distinct observations 
			quietly tab `outcome'
			local c6 = `r(r)'
			
			*setup local if this is the first value of the cut var
			local lc "`c1' `c1indent' `c2' `c2indent' `c3' `c3indent' \MyIndent `c5' \MyIndent \MyIndent \MyIndent `c6'" 
						
			*OVERALL
			esttab using "hh_`filename'.tex", cells("count(label(\makecell{Non \\ Missing})) mean(fmt(2) label(Mean)) sd(fmt(2)) p50 p25 p75 min max") b(1) not noobs label nomtitle ///	
				   labcol2("`lc'") ///
				   eqlabels(, none) collabels( ,none) varlabels(`outcome' OVERALL) varwidth(80) ///
				   append nostar unstack fragment compress tex nonumbers nomtitle /// 
				   prehead("\hline")  ///		
			 	   prefoot("\hline")  ///		
				   postfoot("\end{tabular}} \begin{tablenotes}[flushleft]  \small \item `notes' \item .o = Other (specify) \item .w = Don't want to answer \item .k = Don't know \end{tablenotes} \end{threeparttable} \end{adjustbox} \end{table} \vspace*{-5mm}")	
						
		}
	}
	

end
