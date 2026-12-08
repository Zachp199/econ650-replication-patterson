options nocenter validvarname=any;

*---Read in space-delimited ascii file;

data new_data;

infile 'nlsy79_persico.dat' lrecl=116 missover DSD DLM=' ' print;
input
  R0000100
  R0000500
  R0002200
  R0002500
  R0006500
  R0007000
  R0007900
  R0008400
  R0009100
  R0173600
  R0214700
  R0214800
  R0216400
  R0304410
  R0481600
  R1216400
  R1216500
  R1216600
  R1216700
  R1216800
  R1216900
  R1217000
  R1217100
  R1217200
  R1773900
  R5166500
  R5166700
  R5166901
  R5167000
  R5167100
  R5167600
  R5221800
  R5626201
;
array nvarlist _numeric_;

*---Recode missing values to SAS custom system missing. See SAS
      documentation for use of MISSING option in procedures, e.g. PROC FREQ;

do over nvarlist;
  if nvarlist = -1 then nvarlist = .R;  /* Refused */
  if nvarlist = -2 then nvarlist = .D;  /* Dont know */
  if nvarlist = -3 then nvarlist = .I;  /* Invalid missing */
  if nvarlist = -4 then nvarlist = .V;  /* Valid missing */
  if nvarlist = -5 then nvarlist = .N;  /* Non-interview */
end;

  label R0000100 = "ID# (1-12686) 79";
  label R0000500 = "DATE OF BIRTH - YR 79";
  label R0002200 = "OCC OF ADLT FEM IN HH 3D @ AGE 14 79";
  label R0002500 = "OCC OF ADLT MALE IN HH 3D @ AGE 14 79";
  label R0006500 = "HGC BY RS MOTHER 79";
  label R0007000 = "MOTHER/STEP WRK > 35 HRS/WK 78 79";
  label R0007900 = "HGC BY RS FATHER 79";
  label R0008400 = "FATHER/STEP WRK > 35 HRS/WK 78 79";
  label R0009100 = "# OF SIBS 79";
  label R0173600 = "SAMPLE ID  79 INT";
  label R0214700 = "RACL/ETHNIC COHORT /SCRNR 79";
  label R0214800 = "SEX OF R 79";
  label R0216400 = "REGION OF CURRENT RESIDENCE 79";
  label R0304410 = "ROSENBERG SELF ESTEEM SCORE 80";
  label R0481600 = "HEIGHT OF R 81";
  label R1216400 = "PARTCPTD O-TYP CLUB COMMUNITY YTH ORG 84";
  label R1216500 = "PARTCPTD O-TYP CLUB SCHL-SPON HOBBY 84";
  label R1216600 = "PARTCPTD O-TYP CLUB STUDENT GOVT 84";
  label R1216700 = "PARTCPTD O-TYP CLUB YRBK/PAPER 84";
  label R1216800 = "PARTCPTD O-TYP CLUB ATHLETICS 84";
  label R1216900 = "PARTCPTD O-TYP CLUB PERFORMANCE ARTS 84";
  label R1217000 = "PARTCPTD O-TYP CLUB NATL HONOR SOC 84";
  label R1217100 = "PARTCPTD O-TYP CLUB OTHER 84";
  label R1217200 = "PARTCPTD O-TYP CLUB NONE 84";
  label R1773900 = "HEIGHT OF R 85";
  label R5166500 = "REGION OF RESIDENCE 96";
  label R5166700 = "MARITAL STATUS 96";
  label R5166901 = "HIGHEST GRADE COMPLTD (REV) 96";
  label R5167000 = "AGE AT INTERVIEW DATE 96";
  label R5167100 = "HRS WRKD IN PAST CAL YR 96";
  label R5167600 = "HRS WRKD SINCE LAST INT 96";
  label R5221800 = "HGHST GRADE/YR COMPLTD & GOT CREDIT 96";
  label R5626201 = "AMT OF R'S WAGES/SALARY/TIPS (PCY) 96";

/*---------------------------------------------------------------------*
 *  Crosswalk for Reference number & Question name                     *
 *---------------------------------------------------------------------*
 * Uncomment and edit this RENAME statement to rename variables
 * for ease of use.  You may need to use  name literal strings
 * e.g.  'variable-name'n   to create valid SAS variable names, or 
 * alter variables similarly named across years.
 * This command does not guarantee uniqueness

 * See SAS documentation for use of name literals and use of the
 * VALIDVARNAME=ANY option.     
 *---------------------------------------------------------------------*/
  /* *start* */

* RENAME
  R0000100 = 'CASEID_1979'n
  R0000500 = 'Q1-3_A~Y_1979'n
  R0002200 = 'FAM-9A_1979'n
  R0002500 = 'FAM-11A_1979'n
  R0006500 = 'HGC-MOTHER_1979'n
  R0007000 = 'FAM-19C_1979'n
  R0007900 = 'HGC-FATHER_1979'n
  R0008400 = 'FAM-26C_1979'n
  R0009100 = 'FAM-28A_1979'n
  R0173600 = 'SAMPLE_ID_1979'n
  R0214700 = 'SAMPLE_RACE_78SCRN'n
  R0214800 = 'SAMPLE_SEX_1979'n
  R0216400 = 'REGION_1979'n
  R0304410 = 'ROSENBERG_ESTEEM_SCORE_1980'n
  R0481600 = 'HEALTH-HEIGHT_1981'n
  R1216400 = 'SCHOOL-46_000001_1984'n
  R1216500 = 'SCHOOL-46_000002_1984'n
  R1216600 = 'SCHOOL-46_000003_1984'n
  R1216700 = 'SCHOOL-46_000004_1984'n
  R1216800 = 'SCHOOL-46_000005_1984'n
  R1216900 = 'SCHOOL-46_000006_1984'n
  R1217000 = 'SCHOOL-46_000007_1984'n
  R1217100 = 'SCHOOL-46_000008_1984'n
  R1217200 = 'SCHOOL-46_000000_1984'n
  R1773900 = 'HEALTH-HEIGHT_1985'n
  R5166500 = 'REGION_1996'n
  R5166700 = 'MARSTAT-KEY_1996'n
  R5166901 = 'HGCREV96_1996'n
  R5167000 = 'AGEATINT_1996'n
  R5167100 = 'HRSWK-PCY_1996'n
  R5167600 = 'HRSWK-SLI_1996'n
  R5221800 = 'Q3-4_1996'n
  R5626201 = 'Q13-5_TRUNC_REVISED_1996'n
;
  /* *finish* */
run;

proc means data=new_data n mean min max;
run;

/*---------------------------------------------------------------------*
 *  FORMATTED TABULATIONS                                              *
 *---------------------------------------------------------------------*
 * You can uncomment and edit the PROC FORMAT and PROC FREQ statements 
 * provided below to obtain formatted tabulations. The tabulations 
 * should reflect codebook values.
 * 
 * Please edit the formats below reflect any renaming of the variables
 * you may have done in the first data step. 
 *---------------------------------------------------------------------*/

/*
proc format;
value vx1f
  0-56='0 TO 56: < 57'
  57='57'
  58='58'
  59='59'
  60='60'
  61='61'
  62='62'
  63='63'
  64='64'
  65='65'
  66='66'
  67='67'
  68='68'
  69='69'
  70='70'
  71='71'
  72='72'
  73-99999='73 TO 99999: 73+'
;
value vx2f
  1-195='1 TO 195: 001-195 PROFESSIONAL,TECHNICAL AND KINDRED'
  201-245='201 TO 245: 201-245 MANAGERS,OFFICIALS AND PROPRIETORS'
  260-285='260 TO 285: 260-285 SALES WORKERS'
  301-395='301 TO 395: 301-395 CLERICAL AND KINDRED'
  401-575='401 TO 575: 401-575 CRAFTSMEN,FOREMEN AND KINDRED'
  580-590='580 TO 590: 580-590 ARMED FORCES'
  601-715='601 TO 715: 601-715 OPERATIVES AND KINDRED'
  740-785='740 TO 785: 740-785 LABORERS, EXCEPT FARM'
  801-802='801 TO 802: 801-802 FARMERS AND FARM MANAGERS'
  821-824='821 TO 824: 821-824 FARM LABORERS AND FOREMAN'
  901-965='901 TO 965: 901-965 SERVICE WORKERS, EXCEPT PRIVATE HOUSEHOLD'
  980-984='980 TO 984: 980-984 PRIVATE HOUSEHOLD'
  0='0: 00      NONE'
  990='990: 990     SAME AS PRESENT JOB'
  995='995: 995     DID NOT WORK'
  996='996: 996     NEVER WORKED'
;
value vx3f
  1-195='1 TO 195: 001-195 PROFESSIONAL,TECHNICAL AND KINDRED'
  201-245='201 TO 245: 201-245 MANAGERS,OFFICIALS AND PROPRIETORS'
  260-285='260 TO 285: 260-285 SALES WORKERS'
  301-395='301 TO 395: 301-395 CLERICAL AND KINDRED'
  401-575='401 TO 575: 401-575 CRAFTSMEN,FOREMEN AND KINDRED'
  580-590='580 TO 590: 580-590 ARMED FORCES'
  601-715='601 TO 715: 601-715 OPERATIVES AND KINDRED'
  740-785='740 TO 785: 740-785 LABORERS, EXCEPT FARM'
  801-802='801 TO 802: 801-802 FARMERS AND FARM MANAGERS'
  821-824='821 TO 824: 821-824 FARM LABORERS AND FOREMAN'
  901-965='901 TO 965: 901-965 SERVICE WORKERS, EXCEPT PRIVATE HOUSEHOLD'
  980-984='980 TO 984: 980-984 PRIVATE HOUSEHOLD'
  0='0: 00      NONE'
  990='990: 990     SAME AS PRESENT JOB'
  995='995: 995     DID NOT WORK'
  996='996: 996     NEVER WORKED'
;
value vx4f
  0='NONE'
  1='1ST GRADE'
  2='2ND GRADE'
  3='3RD GRADE'
  4='4TH GRADE'
  5='5TH GRADE'
  6='6TH GRADE'
  7='7TH GRADE'
  8='8TH GRADE'
  9='9TH GRADE'
  10='10TH GRADE'
  11='11TH GRADE'
  12='12TH GRADE'
  13='1ST YR COL'
  14='2ND YR COL'
  15='3RD YR COL'
  16='4TH YR COL'
  17='5TH YR COL'
  18='6TH YR COL'
  19='7TH YR COL'
  20='8TH YR COL OR MORE'
  95='UNGRADED'
;
value vx5f
  1='35 HOURS OR MORE'
  2='LESS THAN 35 HOURS'
;
value vx6f
  0='NONE'
  1='1ST GRADE'
  2='2ND GRADE'
  3='3RD GRADE'
  4='4TH GRADE'
  5='5TH GRADE'
  6='6TH GRADE'
  7='7TH GRADE'
  8='8TH GRADE'
  9='9TH GRADE'
  10='10TH GRADE'
  11='11TH GRADE'
  12='12TH GRADE'
  13='1ST YR COL'
  14='2ND YR COL'
  15='3RD YR COL'
  16='4TH YR COL'
  17='5TH YR COL'
  18='6TH YR COL'
  19='7TH YR COL'
  20='8TH YR COL OR MORE'
  95='UNGRADED'
;
value vx7f
  1='35 HOURS OR MORE'
  2='LESS THAN 35 HOURS'
;
value vx8f
  0='0'
  1='1'
  2='2'
  3='3'
  4='4'
  5='5'
  6='6'
  7='7'
  8='8'
  9='9'
  10='10'
  11='11'
  12='12'
  13='13'
  14='14'
  15='15'
  16-99999='16 TO 99999: 16+'
;
value vx9f
  1='CROSS MALE WHITE'
  2='CROSS MALE WH. POOR'
  3='CROSS MALE BLACK'
  4='CROSS MALE HISPANIC'
  5='CROSS FEMALE WHITE'
  6='CROSS FEMALE WH POOR'
  7='CROSS FEMALE BLACK'
  8='CROSS FEMALE HISPANIC'
  9='SUP MALE WH POOR'
  10='SUP MALE BLACK'
  11='SUP MALE HISPANIC'
  12='SUP FEM WH POOR'
  13='SUP FEMALE BLACK'
  14='SUP FEMALE HISPANIC'
  15='MIL MALE WHITE'
  16='MIL MALE BLACK'
  17='MIL MALE HISPANIC'
  18='MIL FEMALE WHITE'
  19='MIL FEMALE BLACK'
  20='MIL FEMALE HISPANIC'
;
value vx10f
  1='HISPANIC'
  2='BLACK'
  3='NON-BLACK, NON-HISPANIC'
;
value vx11f
  1='MALE'
  2='FEMALE'
;
value vx12f
  1='NORTHEAST'
  2='NORTH CENTRAL'
  3='SOUTH'
  4='WEST'
;
value vx13f
  0='0'
  1-4='1 TO 4'
  5-9='5 TO 9'
  10-14='10 TO 14'
  15-19='15 TO 19'
  20-24='20 TO 24'
  25-29='25 TO 29'
  30-34='30 TO 34'
;
value vx14f
  0='0'
  1-99='1 TO 99'
  100-199='100 TO 199'
  200-299='200 TO 299'
  300-399='300 TO 399'
  400-499='400 TO 499'
  500-599='500 TO 599'
  600-699='600 TO 699'
  700-799='700 TO 799'
  800-899='800 TO 899'
  900-999='900 TO 999'
  1000-9999999='1000 TO 9999999: 1000+'
;
value vx15f
  1='COMMUNITY YOUTH ORGANIZATION'
;
value vx16f
  2='SCHOOL SPONSORED HOBBY OR SUBJECT MATTER CLUBS'
;
value vx17f
  3='STUDENT COUNCIL, GOVERNMENT'
;
value vx18f
  4='STAFF OF SCHOOL YEARBOOK OR NEWSPAPER'
;
value vx19f
  5='ATHLETICS, CHEERLEADING, PEP CLUBS'
;
value vx20f
  6='BAND, DRAMA, ORCHESTRA'
;
value vx21f
  7='NATIONAL HONOR SOCIETY, SCHOLASTIC ACHIEVEMENT CLUB'
;
value vx22f
  8='OTHER'
;
value vx23f
  0='NONE'
;
value vx24f
  0='0'
  1-9='1 TO 9'
  10-19='10 TO 19'
  20-29='20 TO 29'
  30-39='30 TO 39'
  40-49='40 TO 49'
  50-59='50 TO 59'
  60-69='60 TO 69'
  70-79='70 TO 79'
  80-89='80 TO 89'
  90-99='90 TO 99'
  100-9999999='100 TO 9999999: 100+'
;
value vx25f
  1='1: NORTHEAST'
  2='2: NORTH CENTRAL'
  3='3: SOUTH'
  4='4: WEST'
;
value vx26f
  0='0: NEVER MARRIED'
  1='1: MARRIED'
  2='2: SEPARATED'
  3='3: DIVORCED'
  6='6: WIDOWED'
;
value vx27f
  0='NONE'
  93='PRE-KINDERGARTEN'
  94='KINDERGARTEN'
  1='1ST GRADE'
  2='2ND GRADE'
  3='3RD GRADE'
  4='4TH GRADE'
  5='5TH GRADE'
  6='6TH GRADE'
  7='7TH GRADE'
  8='8TH GRADE'
  9='9TH GRADE'
  10='10TH GRADE'
  11='11TH GRADE'
  12='12TH GRADE'
  13='1ST YEAR COLLEGE'
  14='2ND YEAR COLLEGE'
  15='3RD YEAR COLLEGE'
  16='4TH YEAR COLLEGE'
  17='5TH YEAR COLLEGE'
  18='6TH YEAR COLLEGE'
  19='7TH YEAR COLLEGE'
  20='8TH YEAR COLLEGE OR MORE'
  95='UNGRADED'
;
value vx28f
  0-26='0 TO 26: < 26'
  27='27'
  28='28'
  29='29'
  30='30'
  31='31'
  32='32'
  33='33'
  34='34'
  35='35'
  36='36'
  37='37'
  38='38'
  39='39'
  40-99='40 TO 99: 40+'
;
value vx29f
  0='0'
  1-499='1 TO 499'
  500-999='500 TO 999'
  1000-1499='1000 TO 1499'
  1500-1999='1500 TO 1999'
  2000-2499='2000 TO 2499'
  2500-2999='2500 TO 2999'
  3000-3499='3000 TO 3499'
  3500-3999='3500 TO 3999'
  4000-4499='4000 TO 4499'
  4500-4999='4500 TO 4999'
  5000-99999999='5000 TO 99999999: 5000+'
;
value vx30f
  0='0'
  1-499='1 TO 499'
  500-999='500 TO 999'
  1000-1499='1000 TO 1499'
  1500-1999='1500 TO 1999'
  2000-2499='2000 TO 2499'
  2500-2999='2500 TO 2999'
  3000-3499='3000 TO 3499'
  3500-3999='3500 TO 3999'
  4000-4499='4000 TO 4499'
  4500-4999='4500 TO 4999'
  5000-99999999='5000 TO 99999999: 5000+'
;
value vx31f
  1='1ST GRADE'
  2='2ND GRADE'
  3='3RD GRADE'
  4='4TH GRADE'
  5='5TH GRADE'
  6='6TH GRADE'
  7='7TH GRADE'
  8='8TH GRADE'
  9='9TH GRADE'
  10='10TH GRADE'
  11='11TH GRADE'
  12='12TH GRADE'
  13='1ST YEAR COLLEGE'
  14='2ND YEAR COLLEGE'
  15='3RD YEAR COLLEGE'
  16='4TH YEAR COLLEGE'
  17='5TH YEAR COLLEGE'
  18='6TH YEAR COLLEGE'
  19='7TH YEAR COLLEGE'
  20='8TH YEAR COLLEGE OR MORE'
  95='UNGRADED'
;
value vx32f
  0='0'
  1-999='1 TO 999'
  1000-1999='1000 TO 1999'
  2000-2999='2000 TO 2999'
  3000-3999='3000 TO 3999'
  4000-4999='4000 TO 4999'
  5000-5999='5000 TO 5999'
  6000-6999='6000 TO 6999'
  7000-7999='7000 TO 7999'
  8000-8999='8000 TO 8999'
  9000-9999='9000 TO 9999'
  10000-14999='10000 TO 14999'
  15000-19999='15000 TO 19999'
  20000-24999='20000 TO 24999'
  25000-49999='25000 TO 49999'
  50000-99999999='50000 TO 99999999: 50000+'
;
*/

/* 
 *--- Tabulations using reference number variables;
proc freq data=new_data;
tables _ALL_ /MISSING;
  format R0000500 vx1f.;
  format R0002200 vx2f.;
  format R0002500 vx3f.;
  format R0006500 vx4f.;
  format R0007000 vx5f.;
  format R0007900 vx6f.;
  format R0008400 vx7f.;
  format R0009100 vx8f.;
  format R0173600 vx9f.;
  format R0214700 vx10f.;
  format R0214800 vx11f.;
  format R0216400 vx12f.;
  format R0304410 vx13f.;
  format R0481600 vx14f.;
  format R1216400 vx15f.;
  format R1216500 vx16f.;
  format R1216600 vx17f.;
  format R1216700 vx18f.;
  format R1216800 vx19f.;
  format R1216900 vx20f.;
  format R1217000 vx21f.;
  format R1217100 vx22f.;
  format R1217200 vx23f.;
  format R1773900 vx24f.;
  format R5166500 vx25f.;
  format R5166700 vx26f.;
  format R5166901 vx27f.;
  format R5167000 vx28f.;
  format R5167100 vx29f.;
  format R5167600 vx30f.;
  format R5221800 vx31f.;
  format R5626201 vx32f.;
run;
*/

/*
*--- Tabulations using default named variables;
proc freq data=new_data;
tables _ALL_ /MISSING;
  format 'Q1-3_A~Y_1979'n vx1f.;
  format 'FAM-9A_1979'n vx2f.;
  format 'FAM-11A_1979'n vx3f.;
  format 'HGC-MOTHER_1979'n vx4f.;
  format 'FAM-19C_1979'n vx5f.;
  format 'HGC-FATHER_1979'n vx6f.;
  format 'FAM-26C_1979'n vx7f.;
  format 'FAM-28A_1979'n vx8f.;
  format 'SAMPLE_ID_1979'n vx9f.;
  format 'SAMPLE_RACE_78SCRN'n vx10f.;
  format 'SAMPLE_SEX_1979'n vx11f.;
  format 'REGION_1979'n vx12f.;
  format 'ROSENBERG_ESTEEM_SCORE_1980'n vx13f.;
  format 'HEALTH-HEIGHT_1981'n vx14f.;
  format 'SCHOOL-46_000001_1984'n vx15f.;
  format 'SCHOOL-46_000002_1984'n vx16f.;
  format 'SCHOOL-46_000003_1984'n vx17f.;
  format 'SCHOOL-46_000004_1984'n vx18f.;
  format 'SCHOOL-46_000005_1984'n vx19f.;
  format 'SCHOOL-46_000006_1984'n vx20f.;
  format 'SCHOOL-46_000007_1984'n vx21f.;
  format 'SCHOOL-46_000008_1984'n vx22f.;
  format 'SCHOOL-46_000000_1984'n vx23f.;
  format 'HEALTH-HEIGHT_1985'n vx24f.;
  format 'REGION_1996'n vx25f.;
  format 'MARSTAT-KEY_1996'n vx26f.;
  format 'HGCREV96_1996'n vx27f.;
  format 'AGEATINT_1996'n vx28f.;
  format 'HRSWK-PCY_1996'n vx29f.;
  format 'HRSWK-SLI_1996'n vx30f.;
  format 'Q3-4_1996'n vx31f.;
  format 'Q13-5_TRUNC_REVISED_1996'n vx32f.;
run;
*/