# Data

Raw data files are **not** stored in this repository. This file explains what
files are needed, where they come from, and how the derived files are built.


## Required raw files

Every file that must be present in `raw/` before the code will run. One row per
file, named exactly as the code expects to find it.

| File name | Source (dataset, provider) | Access | Version / vintage | Notes |
|---|---|---|---|---|
| nlsy79_persico.dct | NLS Investigator National Longitudinal Survey of Youth 1979-2022 | Accessed October 1, 2026 | DCT file | data source |
| nlsy79_persico-value-labels.do | NLS Investigator National Longitudinal Survey of Youth 1979-2022 | Accessed October 1, 2026 | Stata dictionary file | for stata integration |
| nlsy79_persico.cdb | NLS Investigator National Longitudinal Survey of Youth 1979-2022 | Accessed October 1, 2026 | CDB file | codebook |


### How to obtain

The NLS Investigator is the data extraction website of National Longitudinal Surveys, a program of the US Bureau of Labor. Navigate to the NLS Investigator page and create a log in.
From the list of cohorts select the National Longitudinal Survey of Youth 1979 (NLSY79) from the dropdown menu. Every variable in the NLS collection is identified by a reference number. Open the variable search tab and find variables either by title or Area of Interest tree. 

From the variable search bar input the following reference numbers (RN) corresponding to the variables used in this paper. 
| # | Variable | RN | Year |
|---|---|---|---|
| 1 | CASE ID | R00001.00 | 1979 |
| 2 | HIGHEST GRADE COMPLETED BY R'S MOTHER | R00065.00 | 1979 |
| 3 | OCCUPATION OF LONGEST JOB IN 1978, R'S MOTHER/STEPMOTHER (CENSUS 3 DIGIT) | R00069.00 | 1979 |
| 4 | DID MOTHER/STEPMOTHER WORK > 35 HOURS PER WEEK IN 1978? | R00070.00 | 1979 |
| 5 | HIGHEST GRADE COMPLETED BY R'S FATHER | R00079.00 | 1979 |
| 6 | OCCUPATION OF LONGEST JOB IN 1978, R'S FATHER/STEPFATHER (CENSUS 3 DIGIT) | R00083.00 | 1979 |
| 7 | DID FATHER/STEPFATHER WORK > 35 HOURS PER WEEK IN 1978? | R00084.00 | 1979 |
| 8 | NUMBER OF SIBLINGS | R00091.00 | 1979 |
| 9 | TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR | R01554.00 | 1979 |
| 10 | SAMPLE IDENTIFICATION CODE | R01736.00 | 1979 |
| 11 | R'S RACIAL/ETHNIC COHORT FROM SCREENER | R02147.00 | 78SCRN |
| 12 | SEX OF R | R02148.00 | 1979 |
| 13 | NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR | R02157.10 | 1979 |
| 14 | REGION OF CURRENT RESIDENCE | R02164.00 | 1979 |
| 15 | HEIGHT OF R | R04816.00 | 1981 |
| 16 | HEIGHT OF R | R17739.00 | 1985 |
| 17 | REGION OF CURRENT RESIDENCE | R51665.00 | 1996 |
| 18 | MARITAL STATUS | R51667.00 | 1996 |
| 19 | AGE OF R AT INTERVIEW DATE | R51670.00 | 1996 |
| 20 | NUMBER OF HOURS WORKED IN PAST CALENDAR YEAR | R51671.00 | 1996 |
| 21 | NUMBER OF HOURS WORKED SINCE LAST INT | R51676.00 | 1996 |
| 22 | HIGHEST GRADE COMPLETED | R52218.00 | 1996 |
| 23 | TOTAL INCOME FROM WAGES AND SALARY IN PAST CALENDAR YEAR (TRUNC) (REVISED) | R56262.01 | 1996 |
| 24 | ROSENBERG SELF-ESTEEM - I AM A PERSON OF WORTH | R03035.00 | 1980 |
| 25 | ROSENBERG SELF-ESTEEM - I HAVE A NUMBER OF GOOD QUALITIES | R03036.00 | 1980 |
| 26 | ROSENBERG SELF-ESTEEM - I AM INCLINED TO FEEL THAT I AM A FAILURE | R03037.00 | 1980 |
| 27 | ROSENBERG SELF-ESTEEM - I AM AS CAPABLE AS OTHERS | R03038.00 | 1980 |
| 28 | ROSENBERG SELF-ESTEEM - I FEEL I DO NOT HAVE MUCH TO BE PROUD OF | R03039.00 | 1980 |
| 29 | ROSENBERG SELF-ESTEEM - I HAVE A POSITIVE ATTITUDE | R03040.00 | 1980 |
| 30 | ROSENBERG SELF-ESTEEM - I AM SATISFIED WITH MYSELF | R03041.00 | 1980 |
| 31 | ROSENBERG SELF-ESTEEM - I WISH I HAD MORE SELF-RESPECT | R03042.00 | 1980 |
| 32 | ROSENBERG SELF-ESTEEM - I FEEL USELESS AT TIMES | R03043.00 | 1980 |
| 33 | ROSENBERG SELF-ESTEEM - I SOMETIMES THINK I AM "NO GOOD" AT ALL | R03044.00 | 1980 |
| 34 | PROFILES, ARMED FORCES QUALIFICATION TEST (AFQT) PERCENTILE SCORE - 1980 | R06182.00 | 1981 |
| 35 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - COMMUNITY YOUTH ORGANIZATION | R12164.00 | 1984 |
| 36 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - SCHOOL-SPONSORED HOBBY | R12165.00 | 1984 |
| 37 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - STUDENT GOVERNMENT | R12166.00 | 1984 |
| 38 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - YEARBOOK/NEWSPAPER STAFF | R12167.00 | 1984 |
| 39 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - ATHLETICS | R12168.00 | 1984 |
| 40 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - PERFORMING ARTS | R12169.00 | 1984 |
| 41 | PARTICIPATED IN OTHER TYPE OF HIGH SCHOOL CLUBS - OTHER | R12171.00 | 1984 |
| 42 | HIGHEST GRADE COMPLETED AS OF MAY 1 SURVEY YEAR (REVISED) | R51669.01 | 1996 |
| 43 | OCCUPATION (CENSUS 3 DIGIT, 70 CODES) (ALL) JOB #01 | R52706.00 | 1996 |
| 44 | HEALTH LIMIT KIND OF WORK R CAN DO? | R00480.00 | 1979 |
| 45 | HEALTH LIMIT AMOUNT OF WORK R CAN DO? | R00481.00 | 1979 |
| 46 | WEIGHT (POUNDS) | R04817.00 | 1981 |
| 47 | WEIGHT (POUNDS) | R17740.00 | 1985 |


All variables should be added to the tagset, which is the running selection. Open the Review Selected Variables tab and ensure all variables are present. One the save/download tab save the tagset to your account. Go to Advanced Download and request the Stata dictionary file  and the codebook of selected variables. Select the comma delimited data file. Name the extract and download.Unzip or save the files into `data/raw/` under exactly the names in the table above. Do not rename them and do not edit them.

## Sample restrictions

Every restriction applied in `01_import_clean`, in the order it is applied, with
the number of observations remaining after each one. This is the single most
common source of failed replications: if your count diverges from the paper's at
some step, that step is where the problem is.

| # | Rule | Reason (given or inferred) | N remaining | Source in paper |
|---|---|---|---|---|
| 0 | Start: full extract as downloaded |12686 | | |
| 1 |Drop the supplemental oversample of economically disadvantaged whites |Given: this group was dropped from the survey after 1990, so it has no adult wages in 1996 |11043 |p. 1025, fn. 8 |
| 2 |Keep men only |Given: to avoid confounding the height effect with gender discrimination |5661 |p. 1025, 1027 |
| 3 |Keep white respondents who are not Hispanic |Given: to avoid confounding the height effect with race discrimination |3048 |p. 1025, 1027 |
| 4 |Keep those with height reported in both 1981 and 1985 |Inferred : equation (1) needs both heights for every observation |2281 |p. 1025; Table 1 note, p. 1026 |
| 5 |Keep those with complete family background|Inferred : these are controls in every Table 3 specification. After this step N = 2,063 |2000 |table 1 note,p. 1026; Table 2 (931 + 1,132) |
| 6 |Keep full time workers:more than 1,000 hours worked in the previous year |nferred : hourly wages of part time workers are noisier and reflect a labor supply choice. The paper reports results are robust to including them |1615 |p. 1029, fn. 13; Table 3 notes |
| 7 |Keep those with a valid 1996 wage |nferred : the outcome has to be observed. |1577 | Table 3, NLSY columns|
**Final N reported in the paper:**
2063
**Final N obtained here:**
1577
**If these differ, explain where and why:**
There is a significant disparity between N values likely due to issues in obtaining the correct occupation data for fathers and mothers in the dataset. There appears to be a discrepancy with occupation groupings and whether certain occupation missing values should be dropped.
