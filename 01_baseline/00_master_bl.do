clear all
clear mata
clear matrix 
//version 18.0
set more off, perm
macro drop all // sub-files should NOT have this
set maxvar 32000
graph set svg fontface "Garamond"
graph set window fontface garamond
cap log close

*log using "${log_folder}/MASTERLOG.log", replace name("Master Log")

// Install core packages here

********************************************************************************

*       PROJECT: Women and Work (D3)

*       FIRST VERSION  July 26,  2024
*       THIS VERSION   October 24,  2024
*       LAST RUN       -

*       AUTHOR         Harnoor Kaur

********************************************************************************
**#                          PLAN OF THE PROCEDURE                         ****
****————————————————————————————————————————————————————————————————————————****
****  A.  Master do file for runnning HFCs for WnW Baseline Survey
****                                                   
****  NOTES: 1. This do-file does not compile a .tex file		
****		 2. You should only run this
****————————————————————————————————————————————————————————————————————————****

********************************************************************************
**#     1a. Setting up global paths
********************************************************************************
/*
/* This should be the only place that someone needs to declare their person-
specific path */

* Directories 

qui{
	if c(username) == "hk822" { //Harnoor - work laptop
		global d3 ///
		"C:/Users/`c(username)'/Pande Research B Dropbox/Harnoor Kaur/D3 Women and Work"
		global db_overleaf ///
		"C:/Users/hk822/Pande Research B Dropbox/Harnoor Kaur/Apps/Overleaf"
	}
	
	if c(username) == "harnoorkaur" { //Harnoor - personal laptop
		global d3 ///
		"/Users/`c(username)'/Pande Research B Dropbox/Harnoor Kaur/D3 Women and Work"
	}
}

* Global filepaths: These should be valid throughout every child file
* Note: This gives all the global paths that will be used to define all subfolders
	
	include "${d3}/05_Data/1_Code/data quality monitoring/main/hfcs/00_globals.do"

********************************************************************************
**#     1b. Setting up local date
********************************************************************************	
	
* Date

	local today : di %tdCCYY-NN-DD daily("$S_DATE", "DMY")
	local date = "`today'"
	*local date = "2024-12-05"
	display "`date'"
	global date "`date'"

* If you need to manually compile HFCs for a particular date, use the code below
// We basically assign the date manually and then import data uploaded that day

	*global date = "2024-02-28"
	
* Date for max date (of survey)
	// occurs after data is imported
		*/
********************************************************************************
**#     2. Outline & run sequence (change to 0 to turn off sub programs)
********************************************************************************

* Importing & cleaning data

	loc add_metadata	 			1
	//adding variable labels & meta data 
	loc hfc_cleaning_bl				1
	loc hfc_manual_cleaning_bl		1
	// basic cleaning & manual field team cleaning

* Tables - basic summaries

	loc hfc_tables_bl				1
	loc hfc_tables_bl_td			1
	// generating summary tables
	loc logic_bl					0
	* this required EL cleaned data to be generated
	// logic checks - helps flag data

********************************************************************************
**#     3. Initializing the actual code for each sub-program
********************************************************************************
*------------------------------------------------------------------------------*
* 1. Baseline import do file and basic cleaning
*------------------------------------------------------------------------------*
	
	if (`add_metadata'==1) { // change local in outline above to 1 to run this
		do "$adding_metadata_bl"	
		}
		
	if (`hfc_cleaning_bl'==1) { // change local in outline above to 1 to run this
		do "$hfc_cleaning_bl"	
		do "$hfc_manual_cleaning_bl"
		}

*------------------------------------------------------------------------------*
* 2. Generate HFC summary tables - overview & descriptive statistics
*------------------------------------------------------------------------------*
	
	if (`hfc_tables_bl'==1) { // change local in outline above to 1 to run this
		do "$hfc_tables_bl"	
		}
		
		if (`hfc_tables_bl_td'==1) { // change local in outline above to 1 to run this
		do "$hfc_tables_bl_td"	
		}	
			
*------------------------------------------------------------------------------*
* 3. Generate HFC flags & missingness tables
*------------------------------------------------------------------------------*
	
	if (`logic_bl'==1) { // change local in outline above to 1 to run this
		do "$logic_bl"
		}	
	
*------------------------------------------------------------------------------*
* Wrapping up the project _MASTER.do
*------------------------------------------------------------------------------*

	cap log close _all
	clear all	

****————————————————————————————————————————————————————————————————————————****
***                                   END                                   ****
****————————————————————————————————————————————————————————————————————————****
