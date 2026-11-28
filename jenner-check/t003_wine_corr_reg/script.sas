proc means data = ww;
run;

proc corr data=ww;
var fixedAcidity residualSugar pH Price;
with fixedAcidity residualSugar pH Price;
run;

proc reg data=ww;
model price = pH residualSugar fixedAcidity;
run;
