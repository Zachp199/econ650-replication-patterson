# Data

Raw data files are **not** stored in this repository. This file explains what
files are needed, where they come from, and how the derived files are built.

## Two extracts

The data come from two separate NLS Investigator extracts of NLSY79. Both
are needed.

| Extract | Files | Contents | Used for |
|---|---|---|---|
| `nlsy79_persico` | .dct, .dat, -value-labels.do, .cdb | Demographics, sample ID, family background, heights (1981, 1985), 1996 wages, hours, schooling, marital status, region | Sample restrictions and baseline wage regressions (Tables 2–3, Table 7 col. 1) |
| `nlsy79_channels` | .dct, .dat, -value-labels.do, .cdb | Rosenberg self-esteem (1980), AFQT percentile, high school activities (1984), 1996 occupation | Channel controls in Table 7 cols. 2–7 |

The channel variables were downloaded later as a second extract.
`01_import_clean.do` reads the main extract, converts NLSY missing codes
(see below), then reads the channels extract and merges the two 1:1 on
CASE ID (R0000100). Every respondent in the main extract must appear in
the channels extract; the code checks this with `assert _merge_channels == 3`.

Two consequences of this design:

- The missing-code conversion runs before the merge, so it does not reach
  channel variables. Their negative codes are handled where each variable
  is constructed (`self_esteem`, `AFQT`, `hs_asked`).
- Any variable present in both extracts keeps the main extract's values;
  the channels copy is ignored. `label drop _all` clears the main
  extract's value labels before the channels labels load, so labels for
  shared variables do not clash.

To rebuild either extract, create a tagset in NLS Investigator containing
exactly the variables in its table below, and download it with the options
described under "How to obtain", naming it `nlsy79_persico` or
`nlsy79_channels`.

### Variables in `nlsy79_persico`

| # | Variable | RN | Year |
|---|---|---|---|
| 1 | CASE ID | R00001.00 | 1979 |
| 2 | DATE OF BIRTH - YEAR | R00005.00 | 1979 |
| 3 | OCCUPATION OF ADULT FEMALE PRESENT IN HOUSEHOLD AT AGE 14 (CENSUS 3 DIGIT) | R00022.00 | 1979 |
| 4 | OCCUPATION OF ADULT MALE PRESENT IN HOUSEHOLD AT AGE 14 (CENSUS 3 DIGIT) | R00025.00 | 1979 |
| 5 | HIGHEST GRADE COMPLETED BY R'S MOTHER | R00065.00 | 1979 |
| 6 | DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978? | R00070.00 | 1979 |
| 7 | HIGHEST GRADE COMPLETED BY R'S FATHER | R00079.00 | 1979 |
| 8 | DID FATHER/STEPFATHER WORK > 35 HOURS PER WEEK IN 1978? | R00084.00 | 1979 |
| 9 | NUMBER OF SIBLINGS | R00091.00 | 1979 |
| 10 | DOES HEALTH LIMIT KIND OF WORK R CAN DO? | R01449.00 | 1979 |
| 11 | DOES HEALTH LIMIT AMOUNT OF WORK R CAN DO? | R01450.00 | 1979 |
| 12 | SAMPLE IDENTIFICATION CODE | R01736.00 | 1979 |
| 13 | R'S RACIAL/ETHNIC COHORT FROM SCREENER | R02147.00 | 78SCRN |
| 14 | SEX OF R | R02148.00 | 1979 |
| 15 | HEIGHT OF R | R04816.00 | 1981 |
| 16 | WEIGHT OF R | R04817.00 | 1981 |
| 17 | HEIGHT OF R | R17739.00 | 1985 |
| 18 | WEIGHT OF R | R17740.00 | 1985 |
| 19 | REGION OF CURRENT RESIDENCE | R51665.00 | 1996 |
| 20 | MARITAL STATUS | R51667.00 | 1996 |
| 21 | HIGHEST GRADE COMPLETED AS OF MAY 1 SURVEY YEAR (REVISED) | R51669.01 | 1996 |
| 22 | NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR | R51671.00 | 1996 |
| 23 | TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR (TRUNC) (REVISED) | R56262.01 | 1996 |

### Variables in `nlsy79_channels`

| # | Variable | RN | Year | Used for |
|---|---|---|---|---|
| 1 | CASE ID | R00001.00 | 1979 | Merge key |
| 2 | ROSENBERG SELF-ESTEEM SCORE | R03044.10 | 1980 | `self_esteem` (col. 3) |
| 3 | PROFILES, AFQT PERCENTILE SCORE - 1980 | R06182.00 | 1981 | `AFQT` (col. 5) |
| 4 | HIGH SCHOOL CLUBS - COMMUNITY YOUTH ORGANIZATION | R12164.00 | 1984 | `club_count` |
| 5 | HIGH SCHOOL CLUBS - SCHOOL-SPONSORED HOBBY | R12165.00 | 1984 | `club_count` |
| 6 | HIGH SCHOOL CLUBS - STUDENT GOVERNMENT | R12166.00 | 1984 | `club_count` |
| 7 | HIGH SCHOOL CLUBS - YEARBOOK/NEWSPAPER STAFF | R12167.00 | 1984 | `club_count` |
| 8 | HIGH SCHOOL CLUBS - ATHLETICS | R12168.00 | 1984 | `athlete` |
| 9 | HIGH SCHOOL CLUBS - PERFORMING ARTS | R12169.00 | 1984 | `club_count` |
| 10 | HIGH SCHOOL CLUBS - NATIONAL HONOR SOCIETY | R12170.00 | 1984 | `hs_asked` only (excluded from count, fn. 24) |
| 11 | HIGH SCHOOL CLUBS - OTHER | R12171.00 | 1984 | `club_count` |
| 12 | HIGH SCHOOL CLUBS - NONE | R12172.00 | 1984 | `hs_asked` only |
| 13 | OCCUPATION (CENSUS 3 DIGIT, 70 CODES) (ALL) JOB #01 | R52706.00 | 1996 | `occupation_cat`, `occupation_height` (col. 2) |

Years of completed schooling (col. 6) comes from the main extract, because it
was already needed for Table 2.


### How to obtain

The NLS Investigator is the data extraction website of National Longitudinal Surveys, a program of the US Bureau of Labor. Navigate to the NLS Investigator page and create a log in.
From the list of cohorts select the National Longitudinal Survey of Youth 1979 (NLSY79) from the dropdown menu. Every variable in the NLS collection is identified by a reference number. Open the variable search tab and find variables either by title or Area of Interest tree. 

From the variable search bar input the following reference numbers (RN) corresponding to the variables used in this paper. 
| # | Variable | RN | Year | Extract |
|---|---|---|---|---|
| 1 | CASE ID | R00001.00 | 1979 | Both |
| 2 | DATE OF BIRTH - YEAR | R00005.00 | 1979 | Main |
| 3 | OCCUPATION OF ADULT FEMALE PRESENT IN HOUSEHOLD AT AGE 14 | R00022.00 | 1979 | Main |
| 4 | OCCUPATION OF ADULT MALE PRESENT IN HOUSEHOLD AT AGE 14 | R00025.00 | 1979 | Main |
| 5 | HIGHEST GRADE COMPLETED BY R'S MOTHER | R00065.00 | 1979 | Main |
| 6 | DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978? | R00070.00 | 1979 | Main |
| 7 | HIGHEST GRADE COMPLETED BY R'S FATHER | R00079.00 | 1979 | Main |
| 8 | DID FATHER/STEPFATHER WORK > 35 HOURS PER WEEK IN 1978? | R00084.00 | 1979 | Main |
| 9 | NUMBER OF SIBLINGS | R00091.00 | 1979 | Main |
| 10 | DOES HEALTH LIMIT KIND OF WORK R CAN DO? | R01449.00 | 1979 | Main |
| 11 | DOES HEALTH LIMIT AMOUNT OF WORK R CAN DO? | R01450.00 | 1979 | Main |
| 12 | SAMPLE IDENTIFICATION CODE | R01736.00 | 1979 | Main |
| 13 | R'S RACIAL/ETHNIC COHORT FROM SCREENER | R02147.00 | 78SCRN | Main |
| 14 | SEX OF R | R02148.00 | 1979 | Main |
| 15 | ROSENBERG SELF-ESTEEM SCORE | R03044.10 | 1980 | Channels |
| 16 | HEIGHT OF R | R04816.00 | 1981 | Main |
| 17 | WEIGHT OF R | R04817.00 | 1981 | Main |
| 18 | AFQT PERCENTILE SCORE - 1980 | R06182.00 | 1981 | Channels |
| 19–27 | HIGH SCHOOL CLUBS (9 items, incl. NONE) | R12164.00–R12172.00 | 1984 | Channels |
| 28 | HEIGHT OF R | R17739.00 | 1985 | Main |
| 29 | WEIGHT OF R | R17740.00 | 1985 | Main |
| 30 | REGION OF CURRENT RESIDENCE | R51665.00 | 1996 | Main |
| 31 | MARITAL STATUS | R51667.00 | 1996 | Main |
| 32 | HIGHEST GRADE COMPLETED AS OF MAY 1 SURVEY YEAR (REVISED) | R51669.01 | 1996 | Main |
| 33 | NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR | R51671.00 | 1996 | Main |
| 34 | OCCUPATION (CENSUS 3 DIGIT, 70 CODES) JOB #01 | R52706.00 | 1996 | Channels |
| 35 | TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR (REVISED) | R56262.01 | 1996 | Main |


All variables should be added to the tagset, which is the running selection. Open the Review Selected Variables tab and ensure all variables are present. One the save/download tab save the tagset to your account. Go to Advanced Download and request the Stata dictionary file  and the codebook of selected variables. Select the comma delimited data file. Name the extract and download.Unzip or save the files into `data/raw/` under exactly the names in the table above. Do not rename them and do not edit them. Files must be unzipped to be utilized. 
## Building the derived file

`code/stata/01_import_clean.do` reads both extracts, recodes missing values,
constructs the analysis variables, applies the sample restrictions below, and
saves `data/derived/analysis_sample.dta`. `code/stata/02_analysis.do` adds the
occupation variables at the start of the analysis step.

### Missing-value codes

NLSY79 stores non-responses as negative numbers. Every one is converted to a
Stata extended missing value, so the reason a value is missing is kept.

| NLSY code | Meaning | Stata value |
|---|---|---|
| −1 | Refused | `.r` |
| −2 | Don't know | `.d` |
| −3 | Invalid skip | `.i` |
| −4 | Valid skip (question did not apply) | `.v` |
| −5 | Non-interview | `.n` |

### Height recode

The two height questions are stored in different formats:

| Variable | RN | Raw format | Recode |
|---|---|---|---|
| `height_81` | R04816.00 | Feet × 100 + inches (e.g. `510` = 5′10″) | `floor(x/100)*12 + mod(x,100)` → inches |
| `height_85` | R17739.00 | Inches | None |

The 1981 format is visible as soon as the raw variable is summarized (values in
the 500s and 600s). After the recode, both heights are in inches.

### Constructed variables

| Variable | Source RN | Construction | Paper reference |
|---|---|---|---|
| `height_81` | R04816.00 | Teen height, inches (recoded above) | Table 1, Table 3 |
| `height_85` | R17739.00 | Adult height, inches | Table 1, Table 3 |
| `age` | R00005.00 | 1996 − (1900 + birth year); approximate, ignores birth month | Table 2 |
| `tot_wage_yr` | R56262.01 | Wage and salary income, past calendar year | fn. 13 |
| `tot_hr_yr` | R51671.00 | Hours worked, past calendar year | fn. 13 |
| `full_time` | R51671.00 | 1 if hours > 1,000; 0 if ≤ 1,000 | fn. 13 |
| `ln_wage_hr` | R56262.01, R51671.00 | ln(annual wage income / annual hours); full-time workers with positive wage income only | fn. 13; Table 2 |
| `yrsschooling` | R51669.01 | Highest grade completed as of May 1, 1996 | Table 2; Table 7 col. 6 |
| `ever_married` | R51667.00 | 100 × (marital status ≠ never married) | Table 2 |
| `divorced_separated` | R51667.00 | 100 × (separated or divorced); only among the ever-married | Table 2, note a |
| `region` | R51665.00 | Region of residence, 1996; enters as `i.region` | Table 3 note |
| `mother_yrsschooling` | R00065.00 | Highest grade completed by mother | Table 2 |
| `father_yrsschooling` | R00079.00 | Highest grade completed by father | Table 2 |
| `siblingcount` | R00091.00 | Number of siblings | Table 2 |
| `mother_professional` | R00022.00 | 1 if 1970 Census code 1–195 (professional/technical); 0 otherwise, including valid skip (no adult female worker) | Table 2 note |
| `father_professional` | R00025.00 | Same as above, for the adult male in the household | Table 2 note |
| `mother_prof_miss`, `father_prof_miss` | R00022.00, R00025.00 | 1 if the parent's occupation is unknown; the parent's `_professional` is then set to 0 so the respondent stays in the sample (built in `02_analysis.do`) | — |
| `sample_id` | R01736.00 | Used for restriction 1 | p. 1025, fn. 8 |
| `male` | R02148.00 | 1 if male | p. 1025 |
| `hispanic_black` | R02147.00 | 0 if non-black, non-Hispanic (kept); 1 if Hispanic or black | p. 1025 |
| `self_esteem` | R03044.10 | Rosenberg self-esteem score, 1980 | Table 7 col. 3; fn. 23 |
| `AFQT` | R06182.00 | AFQT percentile (1980 norms) | Table 7 col. 5 |
| `hs_asked` | R12164.00–R12172.00 | 1 if the respondent answered any item in the 1984 high school activities block | Table 7 col. 4 |
| `athlete` | R12168.00 | 1 if participated in athletics; missing if `hs_asked` = 0 | Table 7 col. 4; fn. 25 |
| `club_count` | R12164.00, R12165.00, R12166.00, R12167.00, R12169.00, R12171.00 | Count of: youth organization, hobby club, student government, yearbook/newspaper, performing arts, other. Excludes athletics, honor society and "none" | Table 7 col. 4; fn. 24 |
| `occupation_cat` | R52706.00 | 12 groups from 1996 1970-Census occupation codes (built in `02_analysis.do`) | Table 7 note |
| `occupation_height` | R52706.00, R04816.00 | Leave-one-out mean of `height_81` among respondents in the same `occupation_cat`, excluding the respondent (built in `02_analysis.do`) | Table 7 col. 2 and note |

## Sample restrictions

Every restriction applied in `01_import_clean`, in the order it is applied, with
the number of observations remaining after each one. This is the single most
common source of failed replications: if your count diverges from the paper's at
some step, that step is where the problem is.

| # | Rule | Reason (given or inferred) | N remaining | Source in paper |
|---|---|---|---|---|
| 0 | Start: full extract as downloaded | | 12686 | |
| 1 |Drop the supplemental oversample of economically disadvantaged whites |Given: this group was dropped from the survey after 1990, so it has no adult wages in 1996 |9763 |p. 1025, fn. 8 |
| 2 |Keep men only |Given: to avoid confounding the height effect with gender discrimination |4837 |p. 1025, 1027 |
| 3 |Keep white respondents who are not Hispanic |Given: to avoid confounding the height effect with race discrimination |2439 |p. 1025, 1027 |
| 4 |Keep those with height reported in both 1981 and 1985 |equation (1) needs both heights for every observation |2215 |p. 1025; Table 1 note, p. 1026 |
| 5 |Keep those with complete family background|hese are controls in every Table 3 specification |2017 |table 1 note,p. 1026; Table 2 (931 + 1,132) |

### Further Restrictions

The sample above (N = 2,017) is the one compared with the paper's 2,063.
`01_import_clean.do` then applies two more restrictions, which the wage
regressions need. The saved `derived/analysis_sample.dta` therefore has 1,600
observations.

| # | Rule | Reason (given or inferred) | N remaining | Source in paper |
|---|---|---|---|---|
| 6 | Keep full-time workers: more than 1,000 hours worked in the past calendar year (1996 survey) |ln(wage per hour) is built only for full-time workers | 1638 | |
| 7 | Keep those with a valid 1996 wage | the wage is the dependent variable | 1600 | |


**Final N reported in the paper:**
Table 2: 2063
Table 3: 1577
**Final N obtained here:**
Table 2: 2017 
Table 3: 1600
**If these differ, explain where and why:**
The 46-observation gap (2,017 vs 2,063) most likely comes from NLS having revised several variables since 2000 (eg: the 1996 schooling and wage variables used here are flagged as revised). The small size of the gap is consistent with these small differences.