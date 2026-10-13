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

*HIGHEST GRADE COMPLETED BY R'S MOTHER 
replace R0006500 =. if inlist(R0006500,-1,-2,-3,-4, -5, 95)
*Removing ungraded, Refusal, Don't Know, Invalid Skip, Valid Skip

*OCCUPATION OF LONGEST JOB IN 1978, R'S MOTHER/STEPMOTHER
replace R0006900 =. if inlist(R0006900,-5,-3,-2,-1)
*-4 excluded as a valid skip means they did not work which codes as 0
	
*DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978?
replace R0007000 =. if inlist(R0007000,-1,-2,-3,-4,-5)

*HIGHEST GRADE COMPLETED BY R'S FATHER
replace R0007900 =. if inlist(R0007900,-1,-2,-3,95,-4,-5)
*Removing ungraded, Refusal, Don't Know, Invalid Skip, Valid Skip

*OCCUPATION OF LONGEST JOB IN 1978, R'S FATHER/STEPFATHER
replace R0008300 =. if inlist(R0008300,-5,-3,-2,-1)
*-4 excluded as a valid skip means they did not work which codes as 0

*DID FATHER/STEPFATHER WORK > 35 HOURS PER WEEK IN 1978?
replace R0008400 =. if inrange(R0008400,-5,-1)

*NUMBER OF SIBLINGS
replace R0009100   =. if inrange(R0009100,-5,-1)

*TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR (1996)
replace R5626201 =. if inrange(R5626201,-5,-1)

*REGION OF CURRENT RESIDENCE (1979)
replace R0216400  =. if inlist(R0216400,-5,-1)

*HEIGHT OF R (1981)
replace R0481600 =. if inrange(R0481600,-5,-1)

*HEIGHT OF R (1985)
replace R1773900 =. if inrange(R1773900,-5,-1)

*REGION OF CURRENT RESIDENCE (1996)
replace R5166500 =. if inrange(R5166500, -5,-1)
 
*MARITAL STATUS
replace R5166700 =. if inrange(R5166700,-5,-1)
 
*AGE OF R AT INTERVIEW DATE (1996)
replace R5167000  =. if inrange(R5167000,-5,-1 ) 
 
*NUMBER OF HOURS WORKED SINCE LAST INT *KEY*
replace R5167600 =. if inrange(R5167600, -5,-1)

*NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR *KEY*(1996)
replace R5167100 =. if inrange(R5167100,-5,-1)

*HIGHEST GRADE COMPLETED (1996)
replace R5221800 =. if inlist(R5221800,-5,-4,-3,-2,-1,95)

**********************************************************************
**# 4. Put the two height variables on the same scale. One of the two rounds is not recorded the way you would expect, which you will see the moment you summarize them raw.
**********************************************************************
summarize R0481600 R1773900

replace R0481600 = floor(R0481600/100)*12 + mod(R0481600,100)

***********************************************************************
**# 5. Construct every variable that appears as a row of Table 2, including the wage, which is defined in footnote 13 and is not a survey question. Read the notes under Table 2 before you start. Pay attention to how the numbers for ln(wage per hour) and Divorced or separated were created
*********************************************************************


*HIGHEST GRADE COMPLETED BY R'S MOTHER (1979)
gen mother_yrsschooling = R0006500

* OCCUPATION OF LONGEST JOB IN 1978, R'S MOTHER/STEPMOTHER
gen mother_professional = 1 if inrange(R0006900,1,245)
replace mother_professional = 0 if inrange(R0006900,260,984)|R0006900 ==-4

*DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978?
gen mother_ft = 1 if R0007000 == 2
replace mother_ft = 0 if R0007000 == 1

*HIGHEST GRADE COMPLETED BY R'S FATHER (1979)
gen father_yrsschooling = R0007900

*OCCUPATION OF LONGEST JOB IN 1978, R'S FATHER/STEPFATHER
gen father_professional =.
replace father_professional = 1 if inrange(R0008300,1,245)
replace father_professional = 0 if inrange(R0008300,260,984)|R0008300 ==-4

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
gen ever_married = inlist(R5166700, 1,2,3,6)
replace ever_married = 0 if R5166700 == 0

*Divorced or Separated variable (1996)
gen divorced_separated = 1 if ever_married == 1 & inlist(R5166700,2,3)
replace divorced_separated = 0 if ever_married == 1 & inlist(R5166700,1,6)

*AGE OF R AT INTERVIEW DATE

gen age = R5167000

*NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR (1996) 

gen tot_hr_yr = R5167100

*FULL TIME DUMMY VARIABLE
gen full_time = 1 if R5167100>1000 & R5167100<9999999
replace full_time = 0 if R5167100<=1000

*log of hourly wage

gen ln_wage_hr = ln(tot_wage_yr/tot_hr_yr) if full_time == 1 & tot_wage_yr > 0

*Highest grade completed
gen yrsschooling = R5221800


***********************************************************************
**# 6. Apply the sample restrictions in the order you listed them in Problem Set 1, one block per restriction, each with a *** comment recording how many observations were dropped and how many remain.
***********************************************************************
count
***N=12,686

*1. Drop the supplemental oversample of economically disadvantaged whites

drop if inlist(sample_id, 9, 12)

count
***N=11043
***1643 deleted

*2. Keep men only
gen male = 1 if R0214800 == 1
replace male = 0 if R0214800 == 2

keep if male ==1

count
***N=5661
***5382 deleted

*3. Keep white respondents who are not Hispanic

gen hispanic_black = 1 if inlist(R0214700,1,2)
replace hispanic_black = 0 if R0214700 == 3
keep if hispanic_black == 0

count
***N=3048
***2613 deleted


*4. Keep those with height reported in both 1981 and 1985

keep if height_81 !=. & height_85 !=.

count
***N=2281
***767 deleted

*5. Keep those with complete family background

keep if mother_yrsschooling !=. & mother_professional !=. & father_professional !=. & father_yrsschooling !=. & siblingcount !=.

count
***N=2000
***281 deleted

*6. Keep full time workers:more than 1,000 hours worked in the previous year

keep if full_time == 1

count
***N=1615
***385 deleted

*7. Keep those with a valid 1996 wage

keep if tot_wage_yr !=. & tot_wage_yr <999999

count
***N=1577
***38 deleted

***********************************************************************
**# 7. Split the sample at the median of adult height and compute the entries of the last two columns of Table 2, including the figures in parentheses. The asterisks marking significant differences between the two columns are not required.
***********************************************************************
*Calculating and storing the median
summarize height_85, detail
local median = 70

*Creating above and below median group
gen above_median = .
replace above_median = 1 if height_85 > `median' 
replace above_median = 0 if height_85 <= `median'

*Building Table (Noting that I am inputting standard error and not standard deviation in line with the display of Table 2)

tabstat height_81 height_85 age yrsschooling ln_wage_hr  ever_married divorced_separated mother_yrsschooling mother_professional father_yrsschooling father_professional siblingcount, ///
    by(above_median) ///
    statistics(semean) ///
    columns(statistics) ///
	longstub
	
	
***********************************************************************	
**# 8. compress, check the unit of observation with isid, and save the estimation sample as analysis_sample.dta in the data/derived folder.
***********************************************************************	

* Compress variable storage types, verify unique ID, and save derived sample
compress
isid R0000100 
save "$data/derived/analysis_sample.dta", replace	
* close the log
	log             close

/* END */
