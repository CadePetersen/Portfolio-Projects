*proc format takes a numeric variable and makes it a character variable;

proc format;
	value Ridefmt
		0="died"
		1="survived"
		;
run;

proc freq data=Titanic;
tables Survived;
run;

proc freq data=Titanic;
tables sex*Survived / chisq;
run;

proc freq data=Titanic;
tables sex*Survived / chisq;
exact or;
run;
