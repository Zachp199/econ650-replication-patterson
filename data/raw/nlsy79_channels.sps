
file handle pcdat/name='nlsy79_channels.dat' /lrecl=146.
data list file pcdat free /
  R0000100 (F5)
  R0000500 (F2)
  R0002200 (F3)
  R0002500 (F3)
  R0006500 (F2)
  R0007000 (F2)
  R0007900 (F2)
  R0008400 (F2)
  R0009100 (F2)
  R0047800 (F2)
  R0048000 (F2)
  R0048100 (F2)
  R0144900 (F2)
  R0145000 (F2)
  R0173600 (F2)
  R0214700 (F2)
  R0214800 (F2)
  R0216400 (F2)
  R0304410 (F2)
  R0481600 (F3)
  R0481700 (F3)
  R0618200 (F2)
  R1216400 (F2)
  R1216500 (F2)
  R1216600 (F2)
  R1216700 (F2)
  R1216800 (F2)
  R1216900 (F2)
  R1217000 (F2)
  R1217100 (F2)
  R1217200 (F2)
  R1773900 (F2)
  R1774000 (F3)
  R5166500 (F2)
  R5166700 (F2)
  R5166901 (F2)
  R5167000 (F2)
  R5167100 (F4)
  R5167600 (F5)
  R5221800 (F2)
  R5270600 (F3)
  R5626201 (F6)
.

* The following code works with current versions of SPSS.

missing values all (-5 thru -1).
* older versions of SPSS may require this:
* recode all (-5,-3,-2,-1=-4).
* missing values all (-4).



variable labels
  R0000100  "ID# (1-12686) 79"
  R0000500  "DATE OF BIRTH - YR 79"
  R0002200  "OCC OF ADLT FEM IN HH 3D @ AGE 14 79"
  R0002500  "OCC OF ADLT MALE IN HH 3D @ AGE 14 79"
  R0006500  "HGC BY RS MOTHER 79"
  R0007000  "MOTHER/STEP WRK &gt; 35 HRS/WK 78 79"
  R0007900  "HGC BY RS FATHER 79"
  R0008400  "FATHER/STEP WRK &gt; 35 HRS/WK 78 79"
  R0009100  "# OF SIBS 79"
  R0047800  "FRINGE BNFTS HLTH INSURANCE 79"
  R0048000  "FRINGE BNFTS PAID VAC 79"
  R0048100  "J-CHAR VARIETY 79"
  R0144900  "DOES HLTH LIMIT KIND WRK R CAN DO 79"
  R0145000  "DOES HLTH LIMIT AMT WRK R CAN DO 79"
  R0173600  "SAMPLE ID  79 INT"
  R0214700  "RACL/ETHNIC COHORT /SCRNR 79"
  R0214800  "SEX OF R 79"
  R0216400  "REGION OF CURRENT RESIDENCE 79"
  R0304410  "ROSENBERG SELF ESTEEM SCORE 80"
  R0481600  "HEIGHT OF R 81"
  R0481700  "WEIGHT OF R 81"
  R0618200  "PROFILES AFQT PRCTILE SCORE-80 81"
  R1216400  "PARTCPTD O-TYP CLUB COMMUNITY YTH ORG 84"
  R1216500  "PARTCPTD O-TYP CLUB SCHL-SPON HOBBY 84"
  R1216600  "PARTCPTD O-TYP CLUB STUDENT GOVT 84"
  R1216700  "PARTCPTD O-TYP CLUB YRBK/PAPER 84"
  R1216800  "PARTCPTD O-TYP CLUB ATHLETICS 84"
  R1216900  "PARTCPTD O-TYP CLUB PERFORMANCE ARTS 84"
  R1217000  "PARTCPTD O-TYP CLUB NATL HONOR SOC 84"
  R1217100  "PARTCPTD O-TYP CLUB OTHER 84"
  R1217200  "PARTCPTD O-TYP CLUB NONE 84"
  R1773900  "HEIGHT OF R 85"
  R1774000  "WEIGHT OF R 85"
  R5166500  "REGION OF RESIDENCE 96"
  R5166700  "MARITAL STATUS 96"
  R5166901  "HIGHEST GRADE COMPLTD (REV) 96"
  R5167000  "AGE AT INTERVIEW DATE 96"
  R5167100  "HRS WRKD IN PAST CAL YR 96"
  R5167600  "HRS WRKD SINCE LAST INT 96"
  R5221800  "HGHST GRADE/YR COMPLTD &amp; GOT CREDIT 96"
  R5270600  "OCCUPATION (70 CODES) ALL JOB #1 96"
  R5626201  "AMT OF R&#39;S WAGES/SALARY/TIPS (PCY) 96"
.

* Recode continuous values.
* recode
  R0000500
    (0 thru 56 eq 0)
    /
    (57 thru 57 eq 57)
    /
    (58 thru 58 eq 58)
    /
    (59 thru 59 eq 59)
    /
    (60 thru 60 eq 60)
    /
    (61 thru 61 eq 61)
    /
    (62 thru 62 eq 62)
    /
    (63 thru 63 eq 63)
    /
    (64 thru 64 eq 64)
    /
    (65 thru 65 eq 65)
    /
    (66 thru 66 eq 66)
    /
    (67 thru 67 eq 67)
    /
    (68 thru 68 eq 68)
    /
    (69 thru 69 eq 69)
    /
    (70 thru 70 eq 70)
    /
    (71 thru 71 eq 71)
    /
    (72 thru 72 eq 72)
    /
    (73 thru 99999 eq 73)
    /
  R0002200
    (1 thru 195 eq 1)
    /
    (201 thru 245 eq 201)
    /
    (260 thru 285 eq 260)
    /
    (301 thru 395 eq 301)
    /
    (401 thru 575 eq 401)
    /
    (580 thru 590 eq 580)
    /
    (601 thru 715 eq 601)
    /
    (740 thru 785 eq 740)
    /
    (801 thru 802 eq 801)
    /
    (821 thru 824 eq 821)
    /
    (901 thru 965 eq 901)
    /
    (980 thru 984 eq 980)
    /
    (0 thru 0 eq 0)
    /
    (990 thru 990 eq 990)
    /
    (995 thru 995 eq 995)
    /
    (996 thru 996 eq 996)
    /
  R0002500
    (1 thru 195 eq 1)
    /
    (201 thru 245 eq 201)
    /
    (260 thru 285 eq 260)
    /
    (301 thru 395 eq 301)
    /
    (401 thru 575 eq 401)
    /
    (580 thru 590 eq 580)
    /
    (601 thru 715 eq 601)
    /
    (740 thru 785 eq 740)
    /
    (801 thru 802 eq 801)
    /
    (821 thru 824 eq 821)
    /
    (901 thru 965 eq 901)
    /
    (980 thru 984 eq 980)
    /
    (0 thru 0 eq 0)
    /
    (990 thru 990 eq 990)
    /
    (995 thru 995 eq 995)
    /
    (996 thru 996 eq 996)
    /
  R0009100
    (0 thru 0 eq 0)
    /
    (1 thru 1 eq 1)
    /
    (2 thru 2 eq 2)
    /
    (3 thru 3 eq 3)
    /
    (4 thru 4 eq 4)
    /
    (5 thru 5 eq 5)
    /
    (6 thru 6 eq 6)
    /
    (7 thru 7 eq 7)
    /
    (8 thru 8 eq 8)
    /
    (9 thru 9 eq 9)
    /
    (10 thru 10 eq 10)
    /
    (11 thru 11 eq 11)
    /
    (12 thru 12 eq 12)
    /
    (13 thru 13 eq 13)
    /
    (14 thru 14 eq 14)
    /
    (15 thru 15 eq 15)
    /
    (16 thru 99999 eq 16)
    /
  R0304410
    (0 thru 0 eq 0)
    /
    (1 thru 4 eq 1)
    /
    (5 thru 9 eq 5)
    /
    (10 thru 14 eq 10)
    /
    (15 thru 19 eq 15)
    /
    (20 thru 24 eq 20)
    /
    (25 thru 29 eq 25)
    /
    (30 thru 34 eq 30)
    /
  R0481600
    (0 thru 0 eq 0)
    /
    (1 thru 99 eq 1)
    /
    (100 thru 199 eq 100)
    /
    (200 thru 299 eq 200)
    /
    (300 thru 399 eq 300)
    /
    (400 thru 499 eq 400)
    /
    (500 thru 599 eq 500)
    /
    (600 thru 699 eq 600)
    /
    (700 thru 799 eq 700)
    /
    (800 thru 899 eq 800)
    /
    (900 thru 999 eq 900)
    /
    (1000 thru 9999999 eq 1000)
    /
  R0481700
    (0 thru 0 eq 0)
    /
    (1 thru 24 eq 1)
    /
    (25 thru 49 eq 25)
    /
    (50 thru 74 eq 50)
    /
    (75 thru 99 eq 75)
    /
    (100 thru 124 eq 100)
    /
    (125 thru 149 eq 125)
    /
    (150 thru 174 eq 150)
    /
    (175 thru 199 eq 175)
    /
    (200 thru 224 eq 200)
    /
    (225 thru 249 eq 225)
    /
    (250 thru 9999999 eq 250)
    /
  R1773900
    (0 thru 0 eq 0)
    /
    (1 thru 9 eq 1)
    /
    (10 thru 19 eq 10)
    /
    (20 thru 29 eq 20)
    /
    (30 thru 39 eq 30)
    /
    (40 thru 49 eq 40)
    /
    (50 thru 59 eq 50)
    /
    (60 thru 69 eq 60)
    /
    (70 thru 79 eq 70)
    /
    (80 thru 89 eq 80)
    /
    (90 thru 99 eq 90)
    /
    (100 thru 9999999 eq 100)
    /
  R1774000
    (0 thru 0 eq 0)
    /
    (1 thru 24 eq 1)
    /
    (25 thru 49 eq 25)
    /
    (50 thru 74 eq 50)
    /
    (75 thru 99 eq 75)
    /
    (100 thru 124 eq 100)
    /
    (125 thru 149 eq 125)
    /
    (150 thru 174 eq 150)
    /
    (175 thru 199 eq 175)
    /
    (200 thru 224 eq 200)
    /
    (225 thru 249 eq 225)
    /
    (250 thru 9999999 eq 250)
    /
  R5167000
    (0 thru 26 eq 0)
    /
    (27 thru 27 eq 27)
    /
    (28 thru 28 eq 28)
    /
    (29 thru 29 eq 29)
    /
    (30 thru 30 eq 30)
    /
    (31 thru 31 eq 31)
    /
    (32 thru 32 eq 32)
    /
    (33 thru 33 eq 33)
    /
    (34 thru 34 eq 34)
    /
    (35 thru 35 eq 35)
    /
    (36 thru 36 eq 36)
    /
    (37 thru 37 eq 37)
    /
    (38 thru 38 eq 38)
    /
    (39 thru 39 eq 39)
    /
    (40 thru 99 eq 40)
    /
  R5167100
    (0 thru 0 eq 0)
    /
    (1 thru 499 eq 1)
    /
    (500 thru 999 eq 500)
    /
    (1000 thru 1499 eq 1000)
    /
    (1500 thru 1999 eq 1500)
    /
    (2000 thru 2499 eq 2000)
    /
    (2500 thru 2999 eq 2500)
    /
    (3000 thru 3499 eq 3000)
    /
    (3500 thru 3999 eq 3500)
    /
    (4000 thru 4499 eq 4000)
    /
    (4500 thru 4999 eq 4500)
    /
    (5000 thru 99999999 eq 5000)
    /
  R5167600
    (0 thru 0 eq 0)
    /
    (1 thru 499 eq 1)
    /
    (500 thru 999 eq 500)
    /
    (1000 thru 1499 eq 1000)
    /
    (1500 thru 1999 eq 1500)
    /
    (2000 thru 2499 eq 2000)
    /
    (2500 thru 2999 eq 2500)
    /
    (3000 thru 3499 eq 3000)
    /
    (3500 thru 3999 eq 3500)
    /
    (4000 thru 4499 eq 4000)
    /
    (4500 thru 4999 eq 4500)
    /
    (5000 thru 99999999 eq 5000)
    /
  R5270600
    (1 thru 195 eq 1)
    /
    (201 thru 245 eq 201)
    /
    (260 thru 285 eq 260)
    /
    (301 thru 395 eq 301)
    /
    (401 thru 575 eq 401)
    /
    (580 thru 590 eq 580)
    /
    (601 thru 715 eq 601)
    /
    (740 thru 785 eq 740)
    /
    (801 thru 802 eq 801)
    /
    (821 thru 824 eq 821)
    /
    (901 thru 965 eq 901)
    /
    (980 thru 984 eq 980)
    /
    (0 thru 0 eq 0)
    /
    (990 thru 990 eq 990)
    /
    (995 thru 996 eq 995)
    /
  R5626201
    (0 thru 0 eq 0)
    (1 thru 999 eq 1)
    (1000 thru 1999 eq 1000)
    (2000 thru 2999 eq 2000)
    (3000 thru 3999 eq 3000)
    (4000 thru 4999 eq 4000)
    (5000 thru 5999 eq 5000)
    (6000 thru 6999 eq 6000)
    (7000 thru 7999 eq 7000)
    (8000 thru 8999 eq 8000)
    (9000 thru 9999 eq 9000)
    (10000 thru 14999 eq 10000)
    (15000 thru 19999 eq 15000)
    (20000 thru 24999 eq 20000)
    (25000 thru 49999 eq 25000)
    (50000 thru 99999999 eq 50000)
.

* value labels
 R0000500
    0 "0 TO 56: < 57"
    57 "57"
    58 "58"
    59 "59"
    60 "60"
    61 "61"
    62 "62"
    63 "63"
    64 "64"
    65 "65"
    66 "66"
    67 "67"
    68 "68"
    69 "69"
    70 "70"
    71 "71"
    72 "72"
    73 "73 TO 99999: 73+"
    /
 R0002200
    1 "1 TO 195: 001-195 PROFESSIONAL,TECHNICAL AND KINDRED"
    201 "201 TO 245: 201-245 MANAGERS,OFFICIALS AND PROPRIETORS"
    260 "260 TO 285: 260-285 SALES WORKERS"
    301 "301 TO 395: 301-395 CLERICAL AND KINDRED"
    401 "401 TO 575: 401-575 CRAFTSMEN,FOREMEN AND KINDRED"
    580 "580 TO 590: 580-590 ARMED FORCES"
    601 "601 TO 715: 601-715 OPERATIVES AND KINDRED"
    740 "740 TO 785: 740-785 LABORERS, EXCEPT FARM"
    801 "801 TO 802: 801-802 FARMERS AND FARM MANAGERS"
    821 "821 TO 824: 821-824 FARM LABORERS AND FOREMAN"
    901 "901 TO 965: 901-965 SERVICE WORKERS, EXCEPT PRIVATE HOUSEHOLD"
    980 "980 TO 984: 980-984 PRIVATE HOUSEHOLD"
    0 "0: 00      NONE"
    990 "990: 990     SAME AS PRESENT JOB"
    995 "995: 995     DID NOT WORK"
    996 "996: 996     NEVER WORKED"
    /
 R0002500
    1 "1 TO 195: 001-195 PROFESSIONAL,TECHNICAL AND KINDRED"
    201 "201 TO 245: 201-245 MANAGERS,OFFICIALS AND PROPRIETORS"
    260 "260 TO 285: 260-285 SALES WORKERS"
    301 "301 TO 395: 301-395 CLERICAL AND KINDRED"
    401 "401 TO 575: 401-575 CRAFTSMEN,FOREMEN AND KINDRED"
    580 "580 TO 590: 580-590 ARMED FORCES"
    601 "601 TO 715: 601-715 OPERATIVES AND KINDRED"
    740 "740 TO 785: 740-785 LABORERS, EXCEPT FARM"
    801 "801 TO 802: 801-802 FARMERS AND FARM MANAGERS"
    821 "821 TO 824: 821-824 FARM LABORERS AND FOREMAN"
    901 "901 TO 965: 901-965 SERVICE WORKERS, EXCEPT PRIVATE HOUSEHOLD"
    980 "980 TO 984: 980-984 PRIVATE HOUSEHOLD"
    0 "0: 00      NONE"
    990 "990: 990     SAME AS PRESENT JOB"
    995 "995: 995     DID NOT WORK"
    996 "996: 996     NEVER WORKED"
    /
 R0006500
    0 "NONE"
    1 "1ST GRADE"
    2 "2ND GRADE"
    3 "3RD GRADE"
    4 "4TH GRADE"
    5 "5TH GRADE"
    6 "6TH GRADE"
    7 "7TH GRADE"
    8 "8TH GRADE"
    9 "9TH GRADE"
    10 "10TH GRADE"
    11 "11TH GRADE"
    12 "12TH GRADE"
    13 "1ST YR COL"
    14 "2ND YR COL"
    15 "3RD YR COL"
    16 "4TH YR COL"
    17 "5TH YR COL"
    18 "6TH YR COL"
    19 "7TH YR COL"
    20 "8TH YR COL OR MORE"
    95 "UNGRADED"
    /
 R0007000
    1 "35 HOURS OR MORE"
    2 "LESS THAN 35 HOURS"
    /
 R0007900
    0 "NONE"
    1 "1ST GRADE"
    2 "2ND GRADE"
    3 "3RD GRADE"
    4 "4TH GRADE"
    5 "5TH GRADE"
    6 "6TH GRADE"
    7 "7TH GRADE"
    8 "8TH GRADE"
    9 "9TH GRADE"
    10 "10TH GRADE"
    11 "11TH GRADE"
    12 "12TH GRADE"
    13 "1ST YR COL"
    14 "2ND YR COL"
    15 "3RD YR COL"
    16 "4TH YR COL"
    17 "5TH YR COL"
    18 "6TH YR COL"
    19 "7TH YR COL"
    20 "8TH YR COL OR MORE"
    95 "UNGRADED"
    /
 R0008400
    1 "35 HOURS OR MORE"
    2 "LESS THAN 35 HOURS"
    /
 R0009100
    0 "0"
    1 "1"
    2 "2"
    3 "3"
    4 "4"
    5 "5"
    6 "6"
    7 "7"
    8 "8"
    9 "9"
    10 "10"
    11 "11"
    12 "12"
    13 "13"
    14 "14"
    15 "15"
    16 "16 TO 99999: 16+"
    /
 R0047800
    1 "YES"
    0 "NO"
    /
 R0048000
    1 "YES"
    0 "NO"
    /
 R0048100
    1 "MINIMUM AMOUNT"
    2 "NOT TOO MUCH"
    3 "MODERATE AMOUNT"
    4 "QUITE A LOT"
    5 "MAXIMUM AMOUNT"
    /
 R0144900
    1 "YES"
    0 "NO"
    /
 R0145000
    1 "YES"
    0 "NO"
    /
 R0173600
    1 "CROSS MALE WHITE"
    2 "CROSS MALE WH. POOR"
    3 "CROSS MALE BLACK"
    4 "CROSS MALE HISPANIC"
    5 "CROSS FEMALE WHITE"
    6 "CROSS FEMALE WH POOR"
    7 "CROSS FEMALE BLACK"
    8 "CROSS FEMALE HISPANIC"
    9 "SUP MALE WH POOR"
    10 "SUP MALE BLACK"
    11 "SUP MALE HISPANIC"
    12 "SUP FEM WH POOR"
    13 "SUP FEMALE BLACK"
    14 "SUP FEMALE HISPANIC"
    15 "MIL MALE WHITE"
    16 "MIL MALE BLACK"
    17 "MIL MALE HISPANIC"
    18 "MIL FEMALE WHITE"
    19 "MIL FEMALE BLACK"
    20 "MIL FEMALE HISPANIC"
    /
 R0214700
    1 "HISPANIC"
    2 "BLACK"
    3 "NON-BLACK, NON-HISPANIC"
    /
 R0214800
    1 "MALE"
    2 "FEMALE"
    /
 R0216400
    1 "NORTHEAST"
    2 "NORTH CENTRAL"
    3 "SOUTH"
    4 "WEST"
    /
 R0304410
    0 "0"
    1 "1 TO 4"
    5 "5 TO 9"
    10 "10 TO 14"
    15 "15 TO 19"
    20 "20 TO 24"
    25 "25 TO 29"
    30 "30 TO 34"
    /
 R0481600
    0 "0"
    1 "1 TO 99"
    100 "100 TO 199"
    200 "200 TO 299"
    300 "300 TO 399"
    400 "400 TO 499"
    500 "500 TO 599"
    600 "600 TO 699"
    700 "700 TO 799"
    800 "800 TO 899"
    900 "900 TO 999"
    1000 "1000 TO 9999999: 1000+"
    /
 R0481700
    0 "0"
    1 "1 TO 24"
    25 "25 TO 49"
    50 "50 TO 74"
    75 "75 TO 99"
    100 "100 TO 124"
    125 "125 TO 149"
    150 "150 TO 174"
    175 "175 TO 199"
    200 "200 TO 224"
    225 "225 TO 249"
    250 "250 TO 9999999: 250+"
    /
 R1216400
    1 "COMMUNITY YOUTH ORGANIZATION"
    /
 R1216500
    2 "SCHOOL SPONSORED HOBBY OR SUBJECT MATTER CLUBS"
    /
 R1216600
    3 "STUDENT COUNCIL, GOVERNMENT"
    /
 R1216700
    4 "STAFF OF SCHOOL YEARBOOK OR NEWSPAPER"
    /
 R1216800
    5 "ATHLETICS, CHEERLEADING, PEP CLUBS"
    /
 R1216900
    6 "BAND, DRAMA, ORCHESTRA"
    /
 R1217000
    7 "NATIONAL HONOR SOCIETY, SCHOLASTIC ACHIEVEMENT CLUB"
    /
 R1217100
    8 "OTHER"
    /
 R1217200
    0 "NONE"
    /
 R1773900
    0 "0"
    1 "1 TO 9"
    10 "10 TO 19"
    20 "20 TO 29"
    30 "30 TO 39"
    40 "40 TO 49"
    50 "50 TO 59"
    60 "60 TO 69"
    70 "70 TO 79"
    80 "80 TO 89"
    90 "90 TO 99"
    100 "100 TO 9999999: 100+"
    /
 R1774000
    0 "0"
    1 "1 TO 24"
    25 "25 TO 49"
    50 "50 TO 74"
    75 "75 TO 99"
    100 "100 TO 124"
    125 "125 TO 149"
    150 "150 TO 174"
    175 "175 TO 199"
    200 "200 TO 224"
    225 "225 TO 249"
    250 "250 TO 9999999: 250+"
    /
 R5166500
    1 "1: NORTHEAST"
    2 "2: NORTH CENTRAL"
    3 "3: SOUTH"
    4 "4: WEST"
    /
 R5166700
    0 "0: NEVER MARRIED"
    1 "1: MARRIED"
    2 "2: SEPARATED"
    3 "3: DIVORCED"
    6 "6: WIDOWED"
    /
 R5166901
    0 "NONE"
    93 "PRE-KINDERGARTEN"
    94 "KINDERGARTEN"
    1 "1ST GRADE"
    2 "2ND GRADE"
    3 "3RD GRADE"
    4 "4TH GRADE"
    5 "5TH GRADE"
    6 "6TH GRADE"
    7 "7TH GRADE"
    8 "8TH GRADE"
    9 "9TH GRADE"
    10 "10TH GRADE"
    11 "11TH GRADE"
    12 "12TH GRADE"
    13 "1ST YEAR COLLEGE"
    14 "2ND YEAR COLLEGE"
    15 "3RD YEAR COLLEGE"
    16 "4TH YEAR COLLEGE"
    17 "5TH YEAR COLLEGE"
    18 "6TH YEAR COLLEGE"
    19 "7TH YEAR COLLEGE"
    20 "8TH YEAR COLLEGE OR MORE"
    95 "UNGRADED"
    /
 R5167000
    0 "0 TO 26: < 26"
    27 "27"
    28 "28"
    29 "29"
    30 "30"
    31 "31"
    32 "32"
    33 "33"
    34 "34"
    35 "35"
    36 "36"
    37 "37"
    38 "38"
    39 "39"
    40 "40 TO 99: 40+"
    /
 R5167100
    0 "0"
    1 "1 TO 499"
    500 "500 TO 999"
    1000 "1000 TO 1499"
    1500 "1500 TO 1999"
    2000 "2000 TO 2499"
    2500 "2500 TO 2999"
    3000 "3000 TO 3499"
    3500 "3500 TO 3999"
    4000 "4000 TO 4499"
    4500 "4500 TO 4999"
    5000 "5000 TO 99999999: 5000+"
    /
 R5167600
    0 "0"
    1 "1 TO 499"
    500 "500 TO 999"
    1000 "1000 TO 1499"
    1500 "1500 TO 1999"
    2000 "2000 TO 2499"
    2500 "2500 TO 2999"
    3000 "3000 TO 3499"
    3500 "3500 TO 3999"
    4000 "4000 TO 4499"
    4500 "4500 TO 4999"
    5000 "5000 TO 99999999: 5000+"
    /
 R5221800
    1 "1ST GRADE"
    2 "2ND GRADE"
    3 "3RD GRADE"
    4 "4TH GRADE"
    5 "5TH GRADE"
    6 "6TH GRADE"
    7 "7TH GRADE"
    8 "8TH GRADE"
    9 "9TH GRADE"
    10 "10TH GRADE"
    11 "11TH GRADE"
    12 "12TH GRADE"
    13 "1ST YEAR COLLEGE"
    14 "2ND YEAR COLLEGE"
    15 "3RD YEAR COLLEGE"
    16 "4TH YEAR COLLEGE"
    17 "5TH YEAR COLLEGE"
    18 "6TH YEAR COLLEGE"
    19 "7TH YEAR COLLEGE"
    20 "8TH YEAR COLLEGE OR MORE"
    95 "UNGRADED"
    /
 R5270600
    1 "1 TO 195: PROFESSIONAL,TECHNICAL AND KINDRED"
    201 "201 TO 245: MANAGERS,OFFICIALS AND PROPRIETORS"
    260 "260 TO 285: SALES WORKERS"
    301 "301 TO 395: CLERICAL AND KINDRED"
    401 "401 TO 575: CRAFTSMEN,FOREMEN AND KINDRED"
    580 "580 TO 590: ARMED FORCES"
    601 "601 TO 715: OPERATIVES AND KINDRED"
    740 "740 TO 785: LABORERS, EXCEPT FARM"
    801 "801 TO 802: FARMERS AND FARM MANAGERS"
    821 "821 TO 824: FARM LABORERS AND FOREMAN"
    901 "901 TO 965: SERVICE WORKERS, EXCEPT PRIVATE HOUSEHOLD"
    980 "980 TO 984: PRIVATE HOUSEHOLD"
    0 "0: NONE"
    990 "990: OCCUPATION NOT REPORTED"
    995 "995 TO 996: NEVER WORKED/DID NOT WORK DURING THAT PERIOD"
    /
 R5626201
    0 "0"
    1 "1 TO 999"
    1000 "1000 TO 1999"
    2000 "2000 TO 2999"
    3000 "3000 TO 3999"
    4000 "4000 TO 4999"
    5000 "5000 TO 5999"
    6000 "6000 TO 6999"
    7000 "7000 TO 7999"
    8000 "8000 TO 8999"
    9000 "9000 TO 9999"
    10000 "10000 TO 14999"
    15000 "15000 TO 19999"
    20000 "20000 TO 24999"
    25000 "25000 TO 49999"
    50000 "50000 TO 99999999: 50000+"
    /
.


/* Crosswalk for Reference number & Question name
 * Uncomment and edit this RENAME VARIABLES statement to rename variables for ease of use.
 * This command does not guarantee uniqueness
 */  /* *start* */

* RENAME VARIABLES
  (R0000100 = CASEID_1979)
  (R0000500 = Q1_3_A_Y_1979)  /* Q1-3_A~Y */
  (R0002200 = FAM_9A_1979)  /* FAM-9A */
  (R0002500 = FAM_11A_1979)  /* FAM-11A */
  (R0006500 = HGC_MOTHER_1979)  /* HGC-MOTHER */
  (R0007000 = FAM_19C_1979)  /* FAM-19C */
  (R0007900 = HGC_FATHER_1979)  /* HGC-FATHER */
  (R0008400 = FAM_26C_1979)  /* FAM-26C */
  (R0009100 = FAM_28A_1979)  /* FAM-28A */
  (R0047800 = CPS_QES_84E_1979)  /* CPS-QES-84E */
  (R0048000 = CPS_QES_84NA_1_1979)  /* CPS-QES-84NA_1 */
  (R0048100 = CPS_23_000001_1979)  /* CPS-23_000001 */
  (R0144900 = Q11_4_1979)  /* Q11-4 */
  (R0145000 = Q11_5_1979)  /* Q11-5 */
  (R0173600 = SAMPLE_ID_1979)
  (R0214700 = SAMPLE_RACE_78SCRN)
  (R0214800 = SAMPLE_SEX_1979)
  (R0216400 = REGION_1979)
  (R0304410 = ROSENBERG_ESTEEM_SCORE_1980)
  (R0481600 = HEALTH_HEIGHT_1981)  /* HEALTH-HEIGHT */
  (R0481700 = Q11_9_1981)  /* Q11-9 */
  (R0618200 = AFQT_1_1981)  /* AFQT-1 */
  (R1216400 = SCHOOL_46_000001_1984)  /* SCHOOL-46_000001 */
  (R1216500 = SCHOOL_46_000002_1984)  /* SCHOOL-46_000002 */
  (R1216600 = SCHOOL_46_000003_1984)  /* SCHOOL-46_000003 */
  (R1216700 = SCHOOL_46_000004_1984)  /* SCHOOL-46_000004 */
  (R1216800 = SCHOOL_46_000005_1984)  /* SCHOOL-46_000005 */
  (R1216900 = SCHOOL_46_000006_1984)  /* SCHOOL-46_000006 */
  (R1217000 = SCHOOL_46_000007_1984)  /* SCHOOL-46_000007 */
  (R1217100 = SCHOOL_46_000008_1984)  /* SCHOOL-46_000008 */
  (R1217200 = SCHOOL_46_000000_1984)  /* SCHOOL-46_000000 */
  (R1773900 = HEALTH_HEIGHT_1985)  /* HEALTH-HEIGHT */
  (R1774000 = Q11_9_1985)  /* Q11-9 */
  (R5166500 = REGION_1996)
  (R5166700 = MARSTAT_KEY_1996)  /* MARSTAT-KEY */
  (R5166901 = HGCREV96_1996)
  (R5167000 = AGEATINT_1996)
  (R5167100 = HRSWK_PCY_1996)  /* HRSWK-PCY */
  (R5167600 = HRSWK_SLI_1996)  /* HRSWK-SLI */
  (R5221800 = Q3_4_1996)  /* Q3-4 */
  (R5270600 = OCCALL_EMP_01_1996)  /* OCCALL-EMP.01 */
  (R5626201 = Q13_5_TRUNC_REVISED_1996)  /* Q13-5_TRUNC_REVISED */
.
  /* *end* */

descriptives all.

*--- Tabulations using reference number variables.
*freq var=R0000100,
  R0000500,
  R0002200,
  R0002500,
  R0006500,
  R0007000,
  R0007900,
  R0008400,
  R0009100,
  R0047800,
  R0048000,
  R0048100,
  R0144900,
  R0145000,
  R0173600,
  R0214700,
  R0214800,
  R0216400,
  R0304410,
  R0481600,
  R0481700,
  R0618200,
  R1216400,
  R1216500,
  R1216600,
  R1216700,
  R1216800,
  R1216900,
  R1217000,
  R1217100,
  R1217200,
  R1773900,
  R1774000,
  R5166500,
  R5166700,
  R5166901,
  R5167000,
  R5167100,
  R5167600,
  R5221800,
  R5270600,
  R5626201.

*--- Tabulations using qname variables.
*freq var=CASEID_1979,
  Q1_3_A_Y_1979,
  FAM_9A_1979,
  FAM_11A_1979,
  HGC_MOTHER_1979,
  FAM_19C_1979,
  HGC_FATHER_1979,
  FAM_26C_1979,
  FAM_28A_1979,
  CPS_QES_84E_1979,
  CPS_QES_84NA_1_1979,
  CPS_23_000001_1979,
  Q11_4_1979,
  Q11_5_1979,
  SAMPLE_ID_1979,
  SAMPLE_RACE_78SCRN,
  SAMPLE_SEX_1979,
  REGION_1979,
  ROSENBERG_ESTEEM_SCORE_1980,
  HEALTH_HEIGHT_1981,
  Q11_9_1981,
  AFQT_1_1981,
  SCHOOL_46_000001_1984,
  SCHOOL_46_000002_1984,
  SCHOOL_46_000003_1984,
  SCHOOL_46_000004_1984,
  SCHOOL_46_000005_1984,
  SCHOOL_46_000006_1984,
  SCHOOL_46_000007_1984,
  SCHOOL_46_000008_1984,
  SCHOOL_46_000000_1984,
  HEALTH_HEIGHT_1985,
  Q11_9_1985,
  REGION_1996,
  MARSTAT_KEY_1996,
  HGCREV96_1996,
  AGEATINT_1996,
  HRSWK_PCY_1996,
  HRSWK_SLI_1996,
  Q3_4_1996,
  OCCALL_EMP_01_1996,
  Q13_5_TRUNC_REVISED_1996.
