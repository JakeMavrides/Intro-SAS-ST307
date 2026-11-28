/* ICA 3 (Liz Davis): name the unnamed columns of the hate-crimes data. The tab-separated import is replaced by a small inline sample with the columns PROC IMPORT creates when GETNAMES=NO (var1-var11); the DATA step and PROC PRINT are as written. */
DATA hatecrimes;
	INPUT var1 :$14. var2-var11;
	DATALINES;
Alabama 42278 0.06 0.64 0.82 0.02 0.12 0.35 0.63 0.12 0.04
Alaska 67629 0.064 0.63 0.91 0.04 0.06 0.42 0.53 0.19 0.07
Arizona 49254 0.063 0.9 0.84 0.1 0.09 0.49 0.5 0.11 0.03
Arkansas 44922 0.052 0.69 0.81 0.04 0.12 0.26 0.6 0.07 0.02
California 60487 0.059 0.97 0.81 0.14 0.09 0.61 0.33 0.29 0.1
Colorado 60940 0.04 0.8 0.89 0.03 0.07 0.31 0.44 0.18 0.09
;
RUN;

data mycrimes;
    SET hatecrimes;
    RENAME  var1 = state
            var2 = med_inc
            var3 = unemp
            var4 = pop_metro
            var5 = pop_hs
            var6 = non_citizen
            var7 = white_poverty
            var8 = non_white
            var9 = vote_trump
            var10 = hate_crimes_per_100k
            var11 = avg_hatecrimes_per_100k;
run;

* Print the data with labels;
PROC PRINT DATA = mycrimes;
RUN;
