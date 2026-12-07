// Export tabs for ward and rank

// rank among latest attempt; gp id, supervisor, surveyor level. 
preserve
keep if latest_attempt == 1


hist rank, title("Sample rank: Overall (latest attempt only)") width(1) frequency scheme(white_tableau) xline(15)
gr export "${figures}/rank_1.png", replace

hist rank if resp_sex==1, by(supervisor, title("Sample rank: Male surveys, by Supervisor (latest attempt only)")) width(1) frequency scheme(white_tableau) xline(15) 
gr export "${figures}/rank_2.png", replace

hist rank if resp_sex==2, by(supervisor, title("Sample rank: Female surveys, by Supervisor (latest attempt only)")) width(1) frequency scheme(white_tableau) xline(15) 
gr export "${figures}/rank_3.png", replace

hist rank if resp_sex==2, by(gp_id, title("Sample rank: Female surveys, by GP ID (latest attempt only)")) width(1) frequency scheme(white_tableau) xline(15) 
gr export "${figures}/rank_4.png", replace

hist rank if resp_sex==1, by(gp_id, title("Sample rank: Male surveys, by GP ID (latest attempt only)")) width(1) frequency scheme(white_tableau) xline(15) 
gr export "${figures}/rank_5.png", replace








