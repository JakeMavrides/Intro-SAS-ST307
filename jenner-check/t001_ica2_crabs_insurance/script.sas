/* ICA 2 (Jake Mavrides): crabs and insurance summaries. The two PROC IMPORT steps read files that are not in the repo, so small stand-in datasets with the same column names are built inline instead */
DATA WORK.crabs;
	INPUT color spine @@;
	DATALINES;
1 1 1 2 1 3 2 1 2 2 2 3 2 3 3 1 3 2 3 3 2 1 2 3 3 3 1 2 2 2 3 3
2 2 3 1 1 1 2 3 3 3 2 1 1 3
;
RUN;

PROC CONTENTS DATA=WORK.crabs; 
RUN;

DATA WORK.insurance;
	INPUT age sex $ bmi children smoker $ region $ charges;
	DATALINES;
19 female 27.9 0 yes southwest 16884.92
18 male 33.77 1 no southeast 1725.55
28 male 33 3 no southeast 4449.46
33 male 22.7 0 no northwest 21984.47
32 male 28.88 0 no northwest 3866.86
31 female 25.74 0 no southeast 3756.62
46 female 33.44 1 no southeast 8240.59
37 female 27.74 3 no northwest 7281.51
37 male 29.83 2 no northeast 6406.41
60 female 25.84 0 no northwest 28923.14
25 male 26.22 0 no northeast 2721.32
62 female 26.29 0 yes southeast 27808.73
23 male 34.4 0 no southwest 1826.84
56 female 39.82 0 no southeast 11090.72
27 male 42.13 0 yes southeast 39611.76
19 male 24.6 1 no southwest 1837.24
;
RUN;

PROC CONTENTS DATA=WORK.insurance; 
RUN;

*Print out summary statistics about the crabs data;
PROC FREQ DATA = crabs;
TABLES color*spine;
RUN;

*Print out summary statistics about the insurance data;
PROC UNIVARIATE DATA = insurance;
VAR AGE BMI Children;
RUN;
