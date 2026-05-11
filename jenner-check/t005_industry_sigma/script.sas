*this program creates the Industry Sigma;
data a1; set industrysigma;
if oibdp="." then delete;
if xint="." then xint=0;
if txt="." then txt=0;
if dvc="." then dvc=0;
if che="." then delete;
if at="." then delete;
if (at-che)=0 then delete;
nyear=year(datadate);
data a2; set a1;
cashflow=(oibdp - xint - txt - dvc)/(at - che);

data a3; set a2;
if 1964<=nyear and nyear<=1983;
data a4; set a3;
drop consol indfmt datafmt popsrc curcd costat nyear;

data a5; set a4;
sic2=int(sic/100);
proc sort data=a5; by sic2;

proc means noprint; var cashflow; by sic2;
output out=cash1984 std=sigmacash; by sic2;
run;
data a6; set cash1984;
drop _type_ _freq_;
data a7; set a6;
nyear=1984;
proc print data=a7; run;
proc means data=a7; run;
