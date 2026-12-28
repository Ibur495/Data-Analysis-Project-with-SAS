/* joining and Mergning in SAS*/


/* Create data set*/
Data A;
Input ID Name$ Height;
cards;
1 A 1
3 B 2
5 C 2
7 D 2
9 E 2
;
run;

Data B;
Input ID Name$ Weight;
cards;
2 A 2
4 B 3
5 C 4
7 D 5
;
run;

proc sort data=a;
by id;
run;

proc sort data=b;
by id;
run;


data dummy;      
merge a (in=x) b(in=y);
by id;
a = x;
b = y;
run;

/* 19.data Merging/blending*/

data abmerge;
merge a (in=x)b(in=y);
by id;
a=x;
b=y;
run;

/* 20.Inner Join*/


proc sort data=a;
by id;
run;

proc sort data=b;
by id;
run;

data innerjoin;

merge a(in=x)b(in=y);
by id;
if x and y;
run;


/*21.lef join */

proc sort data=a;
by id;
run;

proc sort data=b;
by id;
run;

data leftjoin;
merge a (in=x)b(in=y);
by id;
if x;
run;


/* 22.right join */

proc sort data=a;
by id;
run;

proc sort data=b;
by id;
run;

data rightjoin;
merge a(in=x)b(in=y);
by id;
if y;
run;


/* 23.union in SAS*/

data uniondata;
set a b;
run;

/*Data Lebeling in SAS*/

DATA auto ;
  INPUT make $  mpg rep78 weight foreign ;
CARDS;
AMC     22 3 2930 0
AMC     17 3 3350 0
AMC     22 . 2640 0
Audi    17 5 2830 1
Audi    23 3 2070 1
BMW     25 4 2650 1
Buick   20 3 3250 0
Buick   15 4 4080 0
Buick   18 3 3670 0
Buick   26 . 2230 0
Buick   20 3 3280 0
Buick   16 3 3880 0
Buick   19 3 3400 0
Cad.    14 3 4330 0
Cad.    14 2 3900 0
Cad.    21 3 4290 0
Chev.   29 3 2110 0
Chev.   16 4 3690 0
Chev.   22 3 3180 0
Chev.   22 2 3220 0
Chev.   24 2 2750 0
Chev.   19 3 3430 0
Datsun  23 4 2370 1
Datsun  35 5 2020 1
Datsun  24 4 2280 1
Datsun  21 4 2750 1
;
RUN;
PROC CONTENTS DATA=auto;
RUN;


data Auto3;
set Auto;
label rep78='1978 Repair Record'
      mpg='Miles Per Gallon'
      foreign='Where Car was Made'
      ;
run;

proc contents data=Auto3;
run;

proc means data=Auto3;
run;

Proc Format;
Value forgnf 0="dm"
              1="fn" ;
             
value $makef   "AMC" ="American Motors"
                "Buick"  ="Buick (GM)"
                "Cad."   ="Cadillac (GM)"
                "Chev."  ="Chevrolet (GM)"
                "Datsun" ="Datsun (Nissan)";
                
run;

proc FREQ data=auto3;
format foreign forgnf.
make    $makef.;
Tables foreign make;
run;






