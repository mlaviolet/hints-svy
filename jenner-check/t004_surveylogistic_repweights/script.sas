/* Bundle t004 - HINTS multivariable survey logistic regression
   (page 17 of hints.sas).

   This reproduces the multivariable logistic model from "hints.sas":
   SeekCancerInfo (descending) regressed on gender and education using
   PROC SURVEYLOGISTIC with the jackknife variance method, the public-use
   replicate weights, reference-cell CLASS parameterization (param=REF),
   profile confidence limits (CLPARM), and exponentiated estimates (EXPB).

   The repo runs this against library.hints5_cycle3_public with 50 replicate
   weights. Here the same call (with a representative four-replicate weight
   set) runs against a small set of sample rows carrying the outcome, the two
   class predictors, and the full-sample + replicate weight columns. */

data hints5_cycle3;
  input seekcancerinfo gender edu
        TG_all_FINWT0 TG_all_FINWT1 TG_all_FINWT2 TG_all_FINWT3 TG_all_FINWT4;
  datalines;
1 1 1 120 118 122 119 121
0 1 2 95  97  93  96  94
1 2 3 110 112 108 111 109
0 2 4 88  90  87  89  88
1 1 3 102 104 100 103 101
0 2 2 130 128 132 129 131
1 1 4 76  78  75  77  74
0 2 1 140 142 138 141 139
1 2 2 100 101  99 100 101
0 1 3 115 116 114 115 116
1 2 4 84  86  83  85  82
0 1 1 108 110 106 109 107
;
run;

title "Multivariable logistic regression of gender and education on SeekCancerInfo";
title2 "page 17";
proc surveylogistic data = hints5_cycle3 varmethod = jackknife;
  weight TG_all_FINWT0;
  repweights TG_all_FINWT1 - TG_all_FINWT4 / df = 3 jkcoefs = 0.98;
  class edu (ref = "1")
    gender (ref = "1") / param=REF;
  model seekcancerinfo (descending) = gender edu / CLPARM EXPB;
run;
title;
title2;
