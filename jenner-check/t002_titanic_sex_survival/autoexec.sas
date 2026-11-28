/* cap input rows for the captured run */
options obs=100;

/* stand-in rows with the Survived and Sex columns the script reads */
data work.Titanic;
	length Sex $ 6;
	input PassengerId Survived Sex $;
	datalines;
1 1 female
2 0 male
3 1 female
4 1 female
5 0 male
6 0 male
7 1 male
8 0 male
9 0 male
10 1 female
11 1 female
12 1 male
13 1 male
14 1 male
15 1 female
16 1 male
17 0 male
18 0 male
19 0 male
20 0 male
21 0 male
22 1 female
23 0 male
24 1 female
25 0 male
26 0 male
27 0 male
28 0 male
29 1 female
30 1 female
31 1 male
32 0 male
33 0 male
34 0 male
35 1 female
36 0 male
37 0 male
38 0 male
39 0 male
40 0 male
41 0 female
42 1 male
43 0 male
44 1 male
45 0 male
46 0 male
47 0 male
48 0 male
49 0 male
50 0 male
51 0 male
52 0 male
53 1 female
54 0 male
55 1 female
56 0 male
57 1 male
58 0 male
59 1 female
60 1 male
;
run;
