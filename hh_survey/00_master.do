/* 

	File name: 00_master.do
	Purpose: Master file for running HFCs for the HH survey (main launch)
	
	Input: 
	Output:
	
	Created by: Gariyasi Garg
	Created on: Nov 11, 2023
	
	Update summary:
	- Last updated on 14 Nov by Gariyasi Garg. 
	
	Replication notes:
	
*/


* Basic set-up 
clear all 
macro drop _all 
capture log close 
version 15.0
set more off 


* Directory 
if "`c(username)'" == "gariyasigarg" {
	global root "/Users/gariyasigarg/Pande Research B Dropbox/Gariyasi Garg/Bihar DBT/05_Data"
	global root_overleaf  "/Users/gariyasigarg/Pande Research B Dropbox/Gariyasi Garg/Apps/Overleaf"
	global root_encrypted_raw "/Users/gariyasigarg/Cryptomator/Bank Sakhi Raw"
	global root_encrypted_clean "/Users/gariyasigarg/Cryptomator/Bank Sakhi Clean"
}
else if "`c(username)'" == "gg656" {
	global root "C:\Users\gg656\Pande Research B Dropbox\Gariyasi Garg\Bihar DBT\05_Data"
	global root_overleaf "C:\Users\gg656\Pande Research B Dropbox\Gariyasi Garg\Apps\Overleaf"
	global root_encrypted "D:"
}

else if "`c(username)'" == "shivangee_ifmr" {
	global root "C:\Users\shivangee_ifmr\Dropbox\Bihar DBT\05_Data"
	global root_encrypted_clean "D:"
	global root_encrypted_raw "E:"
}

else if "`c(username)'" == "unaik" {
	global root "C:\Users\Urvi Naik\Dropbox\Bihar DBT\05_Data"
	global root_encrypted_clean "I:"
	global root_encrypted_raw "L:"
}
else {	
	di as err "Add /Dropbox/ path for your machine here..." // Add your directory path 
	exit
}

* File Paths
	* Input 
global subtype_survey "02_main" 

global raw "${root_encrypted_raw}/4_Raw Data/Bank_sakhi/Raw Data (Main)/hh_survey"
global intermediate "${root_encrypted_raw}/4_Raw Data/Bank_sakhi/endline surveys/survey/${subtype_survey}/02_inter/hh_survey"
global clean "${root_encrypted_clean}/5_Clean Data/Bank_sakhi/endline surveys/survey/${subtype_survey}/hh_survey"
global code "${root}/1_Code/Bank_sakhi/data quality monitoring/endline survey/${subtype_survey}/hfcs/hh_survey"

	* Output 
global figures "${root}/2_Output/BankSakhi/data quality monitoring/endline surveys/${subtype_survey}/hh_survey/hfcs/figures"
global tables "${root}/2_Output/BankSakhi/data quality monitoring/endline surveys/${subtype_survey}/hh_survey/hfcs/tables"
global flag "${root}/2_Output/BankSakhi/data quality monitoring/endline surveys/${subtype_survey}/hh_survey/hfcs/flags"

	* Date 
local today : di %tdCCYY-NN-DD daily("$S_DATE", "DMY")
local date = "`today'"
display "`date'"
global date "`date'"

global date = "2024-02-28"

* Do files

* Main
	* Import data
	do "$code/01_import.do"
	* Shells
	do "$code/001_shells.do"
	* Repeat groups and addmeta
	do "$code/02_repeatgroups_addmeta.do"
	* Destringing
	* do "$code/03_destring.do"
	* Clean
	do "$code/04_cleaning.do"
	* Manual changes
	do "$code/05_manual_changes.do"
/*
* Cumulative stats and flags
	* Missing Values
	do "$code/07_missing.do" 
	* Logic/flags
	*do "$code/08_logic.do"
	* Productivity stats & Surveyor level report
	do "$code/09_surveyor_prod.do" 
	* Replacement
	do "$code/10_replacement.do"

	
* Six day stats and flags
	* Missing Values
	do "$code/07_missing_sd.do"
	* Logic/flags
	do "$code/08_logic_sd.do"
	* Productivity stats & Surveyor level report
	*do "$code/09_surveyor_prod_sd.do"
	* Replacement
	*do "$code/10_replacement_sd.do"


	
