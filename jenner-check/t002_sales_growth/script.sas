*this program creates the Sales Growth;
data a1; set sgraw;
gvkey2=gvkey*1;
nyear=year(datadate);
if not missing(sale);
if not missing(nyear);
if not missing(gvkey2);
keep gvkey2 cusip nyear sale ;
proc sort nodupkey; by gvkey2 nyear;

data a2; set a1; by gvkey2;
first_gvkey = first.gvkey2;
sale_py = lag(sale);
if first_gvkey=0 then prior_sale = sale_py;
if first_gvkey=1 then prior_sale = 0;

data a3; set a2;
if prior_sale ne 0;
growth = (sale - prior_sale)/prior_sale;

data a4; set a3;
if growth ne ".";
if nyear>=1975;
keep gvkey2 cusip nyear growth;
proc sort nodupkey; by gvkey2 nyear;
data a5; set a4;
proc means; run;
proc print data=a5 (obs=200); run;
