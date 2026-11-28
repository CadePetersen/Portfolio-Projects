/*
Program: class1.sas
Author(s): Kevin Greenberg
Date: 09/28/2022
Project: Homework #4 
*/

/* First we want to load in our data set using the code below. */

data Snacks;
	set work.snacks_src;
	run;

proc print data=Snacks;
run;

/* Now that I have looked at the data, I know what columns I need to subset the table to retain only the columns of interest. */

data Snacks;
	set work.snacks_src;
keep Product Price;
run;

/* Now we want to sort the data from most expensive to least expensive. */

proc sort data=Snacks;
by descending Price;
run;


/* Now we want to get a table that has snacks that are more expensive than 2 dollars. */

/* First create a new dataset. */

data snacks2;
	set work.snacks_src;
run;


/* Second sort the dataset; */

proc sort data=snacks2;
by descending Price;
run;




/*Third add a ranking variable; */

data snacks2;
	set work.snacks_src;

Rank=_N_;
run;



/* Fourth and last we print out a table that has snacks that're more expensive than two dollar. */

proc print data=snacks2;
where Rank >=2.00;
run;



/* Now weirdly enough, we see that the most expensive product was Wheat Crackers at 3.49. For the product with the most quantities sold it was Baked Potato chips and the day(s) this occured 
 was late november and all of december! I guess people feel giving around that time! */


/* Extra credit: Print the top 10 most expensive products. */

proc print data=snacks2;
where Rank >=10;
run;
