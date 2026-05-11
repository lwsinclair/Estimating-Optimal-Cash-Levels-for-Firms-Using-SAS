*this program creates the merged file for components;
data a1; set mergedata_new;

proc corr data = a1; var che2 nwc capx2 size growth cfo xrd2 tfi age sigmacash dvc_dummy dma; run;
proc reg data = a1;
model che2 = growth capx2 nwc size cfo xrd2 tfi age sigmacash dvc_dummy dma;
run;
