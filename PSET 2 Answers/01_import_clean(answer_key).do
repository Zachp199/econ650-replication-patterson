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


**## - environment

* start every run from the same state
	clear           all
	set more off
	version         19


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


**## 0.3 - log

* close any log left open by an earlier run, then open this one
	cap log close   _all
	log using       "$logout/01_import_clean.log", text append


**********************************************************************
**# 2 - read the raw extract
**********************************************************************

**## 2.1 - read the dictionary and the data

* the extract ships no .dta file: the dictionary describes the layout
* and carries the data after its closing brace, so one command reads both
	infile using    "$raw/nlsy79_persico.dct", clear
	*** 12,686 observations, 96 variables

* one row per respondent, which is what every count below assumes
	isid            R0000100
	*** confirmed: R0000100 uniquely identifies observations


**********************************************************************
**# 3 - missing value codes
**********************************************************************

* the nls codes non-responses as -1 refusal, -2 don't know, -3 invalid
* skip, -4 valid skip, -5 non-interview. mapping each to its own extended
* missing keeps the reason visible: .v (valid skip) means the question was
* never asked because the respondent was outside its universe, which is
* information, while .r .d .i mean the answer is simply unknown
	ds
	mvdecode        `r(varlist)', mv(-1 = .r \ -2 = .d \ -3 = .i \ ///
	                    -4 = .v \ -5 = .n)
	*** all five codes now read as missing to missing(); none survive as numbers


**********************************************************************
**# 4 - heights on a common scale
**********************************************************************

* the 1981 question packs feet and inches into one number (511 = 5'11")
* while 1985 is recorded in plain inches; summarize them raw and the 1981
* variable runs 400-611 against 48-83 for 1985
	summarize       R0481600 R1773900
	*** 1981 min 400 max 611; 1985 min 48 max 81 -- different scales

* convert the 1981 variable to inches so the two are comparable
	gen             teen_height = floor(R0481600/100)*12 + mod(R0481600, 100)
	lab var         teen_height "height in 1981, inches"

	gen             adult_height = R1773900
	lab var         adult_height "height in 1985, inches"

* a conversion error would show up here as an impossible height
	assert          inrange(teen_height, 48, 83) if !missing(teen_height)
	*** passed: the feet component is 4-6 and the inches component 0-11 throughout


**********************************************************************
**# 5 - construct the table 2 variables
**********************************************************************

**## 5.1 - identifiers and sample design

* keep the design variables under readable names
	rename          R0000100 id
	rename          R0173600 sample_id
	rename          R0214700 race
	rename          R0214800 sex


**## 5.2 - age in 1996

* the paper reports age in 1996. two quantities answer to that name and
* they differ by about half a year, because interviews run through the
* year: age at the interview date, and age reached during 1996
	gen             age_int = R5167000
	gen             age96   = 1996 - (1900 + R0000500)
	lab var         age96 "age reached during 1996"
	summarize       age_int age96
	
	*** age at interview averages 34.70; age during 1996 averages 35.26
	*** the paper's 35.34 / 35.31 match the second, so age96 is used below


**## 5.3 - the wage

* footnote 13 defines the wage as annual wage, salary and tip income
* divided by annual hours worked; it is not a survey item
	rename          R5626201 earn96
	rename          R5167100 hours96

* missing sorts above every number in stata, so an unguarded "> 1000"
* would count valid skips as long hours
	gen             byte fulltime = (hours96 > 1000) if !missing(hours96)
	lab var         fulltime "worked more than 1,000 hours in 1995"

	gen             wage = earn96 / hours96 ///
	                    if !missing(earn96, hours96) & earn96 > 0 & hours96 > 0
	gen             lnwage = ln(wage) if fulltime == 1
	lab var         lnwage "ln(wage per hour), full-time workers"
	*** table 2 reports ln(wage) for full-time workers only, per the table note


**## 5.4 - marriage

* marital status in 1996 is 0 never married, 1 married, 2 separated,
* 3 divorced, 6 widowed
	rename          R5166700 marstat96

	gen             byte evermar = 100 * (marstat96 != 0) if !missing(marstat96)
	lab var         evermar "ever married (%)"

* the paper's divorced-or-separated row is conditional on having married,
* which is what the dagger in the table note records
	gen             byte divsep = 100 * inlist(marstat96, 2, 3) ///
	                    if !missing(marstat96) & marstat96 != 0
	lab var         divsep "divorced or separated (%), given ever married"


**## 5.5 - schooling and family background

* the created schooling variable, not the raw 1996 question, which was
* asked only of respondents whose enrolment had changed

	rename          R5166901 educ96
	lab var         educ96 "years of completed schooling, 1996"

	rename          R0006500 mom_educ
	rename          R0007900 dad_educ
	rename          R0009100 siblings

* parental occupation at age 14 is coded on the 1970 census scheme, where
* 001-195 is professional and technical and 201-245 is managerial
	rename          R0002200 mom_occ14
	rename          R0002500 dad_occ14

* the two kinds of missing have to be treated differently here, which is why
* section 3 preserved the reason. a valid skip (.v) means no parent figure
* did paid work when the respondent was 14, so the answer to "was this parent
* in a professional occupation" is no, and the dummy is 0. a refusal, don't
* know or invalid skip (.r .d .i) means the answer is genuinely unknown, and
* the dummy must stay missing so the observation leaves the denominator.
* inrange() alone would not do this: it returns 0 for every missing value,
* including the unknowns, so the "if" condition is doing the real work
	gen             byte mom_prof = 100 * inrange(mom_occ14, 1, 195) ///
	                    if !missing(mom_occ14) | mom_occ14 == .v
	gen             byte dad_prof = 100 * inrange(dad_occ14, 1, 195) ///
	                    if !missing(dad_occ14) | dad_occ14 == .v
	lab var         mom_prof "mother professional (%)"
	lab var         dad_prof "father professional (%)"
	*** 26 mothers and 45-51 fathers per height group are unknown and drop out,
	*** so these two rows of table 2 rest on a slightly smaller denominator

* the 1970 census blocks are 001-195 professional and technical, 201-245
* managerial. the note to table 2 says the nlsy definition is
* professional/managerial, but adding the managerial block gives fathers
* 26.7 and 30.2 per cent against the 12.8 and 14.9 the paper prints, so the
* printed figures can only have come from the professional block alone
	count           if inrange(dad_occ14, 201, 245)
	*** 300 fathers in the managerial block, which the paper's figures exclude


**********************************************************************
**# 6 - sample restrictions
**********************************************************************

* applied in the order given in problem set 1, one block per restriction

* the paper estimates separately by race and gender and reports white men;
* code 3 is the non-black, non-hispanic group
	keep            if race == 3
	*** 5,176 dropped; 7,510 remain

* men only
	keep            if sex == 1
	*** 3,720 dropped; 3,790 remain

* drop the economically disadvantaged non-black, non-hispanic oversample,
* which left the survey after 1990 and so has no 1996 wage (fn. 8)
	drop            if inlist(sample_id, 9, 12)
	*** 742 dropped; 3,048 remain

* drop the military sample, all but 201 of whom left after 1984
	drop            if inrange(sample_id, 15, 20)
	*** 609 dropped; 2,439 remain

* both heights are needed to compare teen and adult stature
	keep            if !missing(teen_height, adult_height)
	*** 224 dropped; 2,215 remain

* the family background block must be observed for the table's lower panel
	keep            if !missing(mom_educ, dad_educ, siblings)
	*** 198 dropped; 2,017 remain -- the paper reports 2,063


**********************************************************************
**# 7 - the last two columns of table 2
**********************************************************************

* split at 70 inches, the median adult height the paper reports in table 1.
* an internally computed median returns 71 here because of ties, which would
* move 267 men between the columns and shift every mean in the table
	gen             byte tall = (adult_height > 70) if !missing(adult_height)
	lab def         tallL 0 "median or below" 1 "above median"
	lab values      tall tallL

	tab             tall
	*** 915 at or below the median, 1,102 above -- the paper reports 931 / 1,132

* the parentheses hold standard errors of the mean, not the standard
* deviations the table note claims: teen height has a standard deviation
* of 2.13 in the lower group but prints as (.07), which is 2.13/sqrt(915)
	local           t2vars    teen_height adult_height age96 lnwage educ96 ///
	                    evermar divsep mom_educ mom_prof dad_educ dad_prof siblings

	tabstat         `t2vars', by(tall) stat(mean semean n) columns(statistics) ///
	                    format(%9.2f) longstub


**********************************************************************
**# 8 - end matter
**********************************************************************

* keep the estimation sample lean before saving it
	keep            id sample_id race sex tall ///
	                    teen_height adult_height age96 age_int ///
	                    earn96 hours96 fulltime wage lnwage ///
	                    marstat96 evermar divsep educ96 ///
	                    mom_educ dad_educ siblings mom_occ14 dad_occ14 ///
	                    mom_prof dad_prof

	qui:            compress
	isid            id
	save            "$derived/analysis_sample.dta", replace
	*** 2,017 observations, one row per respondent

* close the log
	log             close

/* END */
