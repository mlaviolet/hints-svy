/* Bundle t005 - HINTS multivariable survey linear regression
   (page 18 of hints.sas).

   This reproduces the multivariable linear model from "hints.sas":
   GeneralHealth regressed on education and gender using PROC SURVEYREG
   with the jackknife variance method, the public-use replicate weights, a
   CLASS statement for the categorical predictors, and the SOLUTION option to
   print the estimated regression coefficients.

   The repo runs this against library.hints5_cycle3_public with 50 replicate
   weights. Here the same call (with a representative four-replicate weight
   set) runs against a small set of sample rows carrying GeneralHealth, the
   two class predictors, and the full-sample + replicate weight columns. */

data hints5_cycle3;
  input generalhealth gender edu
        TG_all_FINWT0 TG_all_FINWT1 TG_all_FINWT2 TG_all_FINWT3 TG_all_FINWT4;
  datalines;
2 1 1 120 118 122 119 121
3 1 2 95  97  93  96  94
1 2 3 110 112 108 111 109
4 2 4 88  90  87  89  88
2 1 3 102 104 100 103 101
3 2 2 130 128 132 129 131
1 1 4 76  78  75  77  74
5 2 1 140 142 138 141 139
2 2 2 100 101  99 100 101
3 1 3 115 116 114 115 116
1 2 4 84  86  83  85  82
4 1 1 108 110 106 109 107
;
run;

title "Multivariable linear regression of gender and education on GeneralHealth";
title2 "page 18";
title3 "Using replicate weights";
proc surveyreg data = hints5_cycle3 varmethod = jackknife;
  weight TG_all_FINWT0;
  repweights TG_all_FINWT1 - TG_all_FINWT4 / df = 3 jkcoefs = 0.98;
  class edu (ref = "1") gender (ref = "1");
  model generalhealth = edu gender / solution;
run;
title;
title2;
title3;
