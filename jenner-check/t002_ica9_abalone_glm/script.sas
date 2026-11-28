/* ICA 9 (Jake Mavrides): simple and multiple regressions on abalone. The abalone.csv download is replaced by a small inline sample with the same column names; the four PROC GLM steps are as written */
DATA WORK.sdata;
	INPUT Length Diameter Height WholeWeight;
	DATALINES;
0.455 0.365 0.095 0.514
0.35 0.265 0.09 0.2255
0.53 0.42 0.135 0.677
0.44 0.365 0.125 0.516
0.33 0.255 0.08 0.205
0.425 0.3 0.095 0.3515
0.53 0.415 0.15 0.7775
0.545 0.425 0.125 0.768
0.475 0.37 0.125 0.5095
0.55 0.44 0.15 0.8945
0.525 0.38 0.14 0.6065
0.43 0.35 0.11 0.406
0.49 0.38 0.135 0.5415
0.535 0.405 0.145 0.6845
0.47 0.355 0.1 0.4755
0.5 0.4 0.13 0.6645
0.355 0.28 0.085 0.2905
0.44 0.34 0.1 0.451
0.365 0.295 0.08 0.2555
0.45 0.32 0.1 0.381
;
RUN;

* Step 3:;
PROC GLM DATA=WORK.sdata PLOTS=ALL;
	MODEL WholeWeight = Length/CLPARM /*CLM*/;
RUN;
quit;

* Step 4:;
PROC GLM DATA=WORK.sdata PLOTS=ALL;
	MODEL WholeWeight = Height/CLPARM /*CLM*/;
RUN;
quit;

* Step 5:;
PROC GLM DATA=WORK.sdata PLOTS=ALL;
	MODEL WholeWeight = Height Length/CLPARM /*CLM*/;
RUN;
quit;

* Step 6:;
PROC GLM DATA=WORK.sdata PLOTS=ALL;
	MODEL WholeWeight = Length Height*Length/CLPARM /*CLM*/;
RUN;
quit;
