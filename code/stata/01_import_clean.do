**********************************************************************
**# 0 - setup
**********************************************************************

* course:          econ 650
* assignment:      PSet #2
* created on:      October 1 2026
* created by:      ZP
* edited on:       October 1 2026
* edited by:       ZP
* stata v.19

**## - paths

* the global below is the only line you edit on your own machine;
* every path under it is relative, so the do-file runs anywhere
	global          course   "C:\Users\zacha\OneDrive\Documents\GitHub\econ650-replication-patterson"

	global          data      "$course/data"
	global          export    "$course/output"
	global          logout    "$course/logs"

* create the output folders if they do not already exist
	cap mkdir       "$export"
	cap mkdir       "$logout"
	cap mkdir		"$data"


**##- log

* close any log left open by an earlier run, then open this one
	cap log close   _all
	log using       "$logout/template.log", text replace 

**## - load the data and confirm the unit of observation

* load data
	infile using             "$data\raw\nlsy79_persico.dct", clear

**********************************************************************
**# 3. For each variable, convert every one of those codes to Stata missing (.)
**********************************************************************

ds
mvdecode `r(varlist)', mv(-1 = .r \ -2 = .d \ -3 = .i \ ///
                           -4 = .v \ -5 = .n)
			 
						 
***********************************************************************	
**# 4. merge with channels variables
***********************************************************************	
tempfile analysis_sample channels
save `analysis_sample'

infile using "$data/raw/nlsy79_channels.dct", clear
isid R0000100
do "$data/raw/nlsy79_channels-value-labels.do"
save `channels'

use `analysis_sample', clear
merge 1:1 R0000100 using `channels', keep(master match) gen(_merge_channels)
tab _merge_channels
assert _merge_channels == 3
drop _merge_channels

**********************************************************************
**# 5. Put the two height variables on the same scale. One of the two rounds is not recorded the way you would expect, which you will see the moment you summarize them raw.
**********************************************************************
summarize R0481600 R1773900

replace R0481600 = floor(R0481600/100)*12 + mod(R0481600,100)

***********************************************************************
**# 6. Construct every variable that appears as a row of Table 2, including the wage, which is defined in footnote 13 and is not a survey question. Read the notes under Table 2 before you start. Pay attention to how the numbers for ln(wage per hour) and Divorced or separated were created
*********************************************************************


*HIGHEST GRADE COMPLETED BY R'S MOTHER (1979)
gen mother_yrsschooling = R0006500

* OCCUPATION OF LONGEST JOB IN 1978, R'S MOTHER/STEPMOTHER
gen mother_professional = 100 * inrange(R0002200,1,195) ///
    if !missing(R0002200) | R0002200 == .v

*DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978?
gen mother_ft = 1 if R0007000 == 2
replace mother_ft = 0 if R0007000 == 1

*HIGHEST GRADE COMPLETED BY R'S FATHER (1979)
gen father_yrsschooling = R0007900

*OCCUPATION OF LONGEST JOB IN 1978, R'S FATHER/STEPFATHER
gen father_professional = 100 * inrange(R0002500,1,195) ///
    if !missing(R0002500) | R0002500 == .v

*DID FATHER/STEPFATHER WORK > 35 HOURS PER WEEK IN 1978?
gen father_ft = 1 if R0008400 == 2
replace father_ft = 0 if R0008400 == 1

*NUMBER OF SIBLINGS
gen siblingcount = R0009100

*TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR (1996)
gen tot_wage_yr = R5626201

*SAMPLE IDENTIFICATION CODE
gen sample_id = R0173600  

*HEIGHT OF R (1981)
gen height_81 = R0481600 

*HEIGHT OF R (1985)
gen height_85 = R1773900

*Marital Status (1996)

	gen             byte ever_married = 100 * (R5166700 != 0) if !missing(R5166700)
	lab var         ever_married "ever married (%)"

*Divorced or Separated variable (1996)
gen byte divorced_separated = 100 * inlist(R5166700,2,3) ///
    if !missing(R5166700) & R5166700 != 0

*AGE OF R AT INTERVIEW DATE

gen age = 1996 - (1900 + R0000500)

*NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR (1996) 

gen tot_hr_yr = R5167100

*FULL TIME DUMMY VARIABLE
gen full_time = 1 if R5167100>1000 & R5167100<9999999
replace full_time = 0 if R5167100<=1000

*log of hourly wage

gen ln_wage_hr = ln(tot_wage_yr/tot_hr_yr) if full_time == 1 & tot_wage_yr > 0

*Highest grade completed
gen yrsschooling = R5166901

*Region of Residence
rename R0216400 region 
replace region=. if inlist(region, -1,-2,-3,-4,-5)


***********************************************************************
**# 6. Apply the sample restrictions in the order you listed them in Problem Set 1, one block per restriction, each with a *** comment recording how many observations were dropped and how many remain.
***********************************************************************
count
***N=12,686


*1. Drop the supplemental oversample of economically disadvantaged whites

drop if inlist(sample_id, 9, 12)
drop if inrange(sample_id, 15,20)

count
***N=9763
***2923 deleted

*2. Keep men only
gen male = 1 if R0214800 == 1
replace male = 0 if R0214800 == 2

keep if male ==1

count
***N=4837
***4926 deleted

*3. Keep white respondents who are not Hispanic

gen hispanic_black = 1 if inlist(R0214700,1,2)
replace hispanic_black = 0 if R0214700 == 3
keep if hispanic_black == 0

count
***N=2439
***2613 deleted


*4. Keep those with height reported in both 1981 and 1985

keep if !missing(height_81, height_85)

count
***N=2215
***224 deleted

*5. Keep those with complete family background

keep if !missing(mother_yrsschooling, ///
    father_yrsschooling, siblingcount)
	
*6. Keep full time workers:more than 1,000 hours worked in the previous year

keep if full_time == 1

count
***N=1638
***577 deleted

*7. Keep those with a valid 1996 wage

keep if tot_wage_yr !=. & tot_wage_yr <999999

count
***N=1600
***38 deleted
	
***********************************************************************
**# Channels Variables Cleaning & Construction
*********************************************************************
*self esteem variables
foreach var of varlist R0303500-R0304400 {
    replace `var' = . if inlist(`var', -1, -2, -3, -4, -5)
}

*Military AFQT percentile score variable
replace R0618200 =. if inlist(R0618200, -1,-2,-3,-4,-5)
gen AFQT = R0618200

*Club Variables
foreach var of varlist R1216400 R1216500 R1216600 R1216700 R1216900 R1217100 {
    gen club_`var' = .
    replace club_`var' = 1 if `var' > 0 & !missing(`var')
    replace club_`var' = 0 if `var' == -4
	replace club_`var' =. if inlist(`var',-1,-2,-3,-5)
}



*Athletics Variable

replace R1216800 =. if inlist(R1216800, -1,-2,-3,-5 ) 
replace R1216800 = 0 if R1216800 == -4
replace R1216800 = 1 if R1216800 == 5
rename R1216800 athlete 

*Construction of Self Esteem Variable


* 1. Initialize cleaned variables as missing
foreach v of varlist R0303500-R0304400 {
    gen self_esteem_`v' = .
}

* 2. Positively worded items (1=Strongly Agree to 4=Strongly Disagree)
replace self_esteem_R0303500 = R0303500 if inrange(R0303500,1,4)
replace self_esteem_R0303600 = R0303600 if inrange(R0303600,1,4)
replace self_esteem_R0303800 = R0303800 if inrange(R0303800,1,4)
replace self_esteem_R0304000 = R0304000 if inrange(R0304000,1,4)
replace self_esteem_R0304100 = R0304100 if inrange(R0304100,1,4)

* 3. Negatively worded items (excluding negative missing codes)
replace self_esteem_R0303700 = R0303700 if inrange(R0303700,1,4)
replace self_esteem_R0303900 = R0303900 if inrange(R0303900,1,4)
replace self_esteem_R0304200 = R0304200 if inrange(R0304200,1,4)
replace self_esteem_R0304300 = R0304300 if inrange(R0304300,1,4)
replace self_esteem_R0304400 = R0304400 if inrange(R0304400,1,4)

* 4. Compute composite score and require all 10 valid items
egen self_esteem = rowtotal(self_esteem_R0303500-self_esteem_R0304400)
egen n_valid = rownonmiss(self_esteem_R0303500-self_esteem_R0304400)
replace self_esteem = . if n_valid < 10
drop n_valid

tab self_esteem, missing
summarize self_esteem, detail
summarize
*Construction of Club Variables

egen club_count = rowtotal(club_R1216400 club_R1216500 ///
    club_R1216600 club_R1216700 club_R1216900 ///
    club_R1217100)

egen club_valid = rownonmiss(club_R1216400 club_R1216500 ///
    club_R1216600 club_R1216700 club_R1216900 ///
    club_R1217100)

replace club_count = . if club_valid < 6
tab club_count, missing
summarize club_count, detail

*** save cleaned analysis sample

    save "C:\Users\zacha\OneDrive\Documents\GitHub\econ650-replication-patterson\data\derived\analysis_sample.dta", replace
	
*End




