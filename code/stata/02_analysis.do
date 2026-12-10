* ============================================================
* File:     02_analysis.do
* Purpose:  Estimation and tables.
* Inputs:   $derived/analysis_sample.dta
* Outputs:  $tables.tex (or .rtf / .csv)
* ============================================================

use "$derived/analysis_sample", clear


*4: Construct average height of occupation, the column 2 regressor

*** construct occupation categories from NLSY79 codes
*** construct 12 occupation categories

cap drop occupation_cat
gen occupation_cat = .

replace occupation_cat = 1  if inrange(R5270600, 1, 195)
replace occupation_cat = 2  if inrange(R5270600, 201, 245)
replace occupation_cat = 3  if inrange(R5270600, 260, 285)
replace occupation_cat = 4  if inrange(R5270600, 301, 395)
replace occupation_cat = 5  if inrange(R5270600, 401, 575)
replace occupation_cat = 6  if inrange(R5270600, 580, 590)
replace occupation_cat = 7  if inrange(R5270600, 601, 715)
replace occupation_cat = 8  if inrange(R5270600, 740, 785)
replace occupation_cat = 9  if inrange(R5270600, 801, 802)
replace occupation_cat = 10 if inrange(R5270600, 821, 824)
replace occupation_cat = 11 if inrange(R5270600, 901, 965)
replace occupation_cat = 12 if inrange(R5270600, 980, 984)

***Construct Occupation-level height stats and leave one out average
*** calculate occupation height totals and counts
cap drop occupation_sum
bysort occupation_cat: egen occupation_sum = total(height_81) ///
    if !missing(occupation_cat)
cap drop occupation_n
bysort occupation_cat: egen occupation_n = count(height_81) ///
    if !missing(occupation_cat)

*** construct leave-one-out average height
cap drop occupation_height
gen occupation_height = ///
    (occupation_sum - height_81) / (occupation_n - 1) ///
    if !missing(occupation_cat, height_81) & occupation_n > 1
	
	
*** inspect results

summarize occupation_height, detail


*** verify classification

tab occupation_cat, missing

label define occupation_lbl ///
    1  "Professional and technical" ///
    2  "Managers and officials" ///
    3  "Sales workers" ///
    4  "Clerical workers" ///
    5  "Craftsmen and foremen" ///
    6  "Armed forces" ///
    7  "Operatives" ///
    8  "Laborers" ///
    9  "Farmers and farm managers" ///
    10 "Farm laborers" ///
    11 "Service workers" ///
    12 "Private household workers"

label values occupation_cat occupation_lbl

tab occupation_cat, missing

**********************************************************************
**# parental occupation: keep as a control, not a restriction
**********************************************************************

* an unknown parental occupation is set to zero and flagged with its own
* indicator, so the respondent stays in the sample. a valid skip (no paid
* work) was already coded zero in 01_import_clean.do
foreach p in mother father {
    gen byte    `p'_prof_miss = missing(`p'_professional)
    replace     `p'_professional = 0 if `p'_prof_miss == 1
}

count if mother_prof_miss == 1
*** respondents with mother's occupation unknown
count if father_prof_miss == 1
*** respondents with father's occupation unknown

*Table Regressions

eststo clear

* one estimation sample for all seven columns
mark    est_sample
markout est_sample ln_wage_hr height_85 height_81 occupation_height ///
        self_esteem athlete club_count AFQT yrsschooling age ///
        mother_yrsschooling father_yrsschooling siblingcount region

tab est_sample
*** observations in the common estimation sample

reg ln_wage_hr height_85 height_81 age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m1

reg ln_wage_hr height_85 height_81 occupation_height age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m2

reg ln_wage_hr height_85 height_81 self_esteem age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m3

reg ln_wage_hr height_85 height_81 athlete club_count age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m4

reg ln_wage_hr height_85 height_81 AFQT age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m5

reg ln_wage_hr height_85 height_81 yrsschooling age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m6

reg ln_wage_hr height_85 height_81 occupation_height self_esteem athlete club_count AFQT yrsschooling age mother_yrsschooling father_yrsschooling siblingcount father_professional mother_professional i.region if est_sample == 1, vce(robust)
eststo m7


esttab m1 m2 m3 m4 m5 m6 m7 using "$tables/table7_panelA.rtf", replace ///
keep(height_85 height_81 occupation_height ///
         self_esteem athlete club_count AFQT yrsschooling) ///
    order(height_85 height_81 occupation_height ///
          self_esteem athlete club_count AFQT yrsschooling) ///
    b(%9.3f) ///
    se(%9.4f) ///
    stats(r2_a F N)


*Close
