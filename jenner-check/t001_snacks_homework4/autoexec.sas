/* cap input rows for the captured run */
options obs=100;

/* stand-in rows with the same columns as the snacks table the script reads */
data work.snacks_src;
	length Product $ 20;
	input Date :date9. Product $ Holiday Advertised Price QtySold;
	format Date date9.;
	datalines;
01OCT2002 Baked_Potato 0 1 1.99 1200
02OCT2002 Wheat_Crackers 0 0 3.49 300
03OCT2002 Baked_Potato 0 0 2.19 900
04OCT2002 Potato_Chips 0 1 1.79 1500
05OCT2002 Wheat_Crackers 1 1 3.29 410
06OCT2002 Tortilla_Chips 0 0 2.49 640
07OCT2002 Baked_Potato 1 1 1.89 1750
08OCT2002 Potato_Chips 0 0 1.99 1100
09OCT2002 Tortilla_Chips 0 1 2.29 820
10OCT2002 Wheat_Crackers 0 1 3.39 350
11OCT2002 Baked_Potato 0 0 2.09 980
12OCT2002 Potato_Chips 1 1 1.69 1900
13OCT2002 Tortilla_Chips 1 0 2.59 600
14OCT2002 Wheat_Crackers 0 0 3.49 280
15OCT2002 Baked_Potato 0 1 1.99 1300
;
run;
