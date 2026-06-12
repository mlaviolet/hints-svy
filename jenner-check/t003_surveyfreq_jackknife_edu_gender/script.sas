/* Bundle t003 - HINTS replicate-weight cross-tabulation (page 15 of hints.sas).

   This reproduces the signature HINTS analysis from "hints.sas": a two-way
   cross-tabulation of education by gender using PROC SURVEYFREQ with the
   jackknife variance method and the public-use replicate weights
   (TG_all_FINWT0 as the full-sample weight, TG_all_FINWT1-50 as replicates,
   df = 49, jkcoefs = 0.98), requesting confidence limits, row/column
   percentages, and a Rao-Scott Wald chi-square test.

   The repo runs this against library.hints5_cycle3_public with 50 replicate
   weights. Here the same SURVEYFREQ call (with a representative four-replicate
   weight set) runs against a small set of sample rows carrying edu, gender,
   and the full-sample + replicate weight columns. */

data hints5_cycle3;
  input edu gender TG_all_FINWT0 TG_all_FINWT1 TG_all_FINWT2 TG_all_FINWT3 TG_all_FINWT4;
  format gender 1.;
  datalines;
1 1 120.5 118 122 119 121
1 2 140.9 142 138 141 139
2 1 95.2  97  93  96  94
2 2 130.1 128 132 129 131
3 1 102.3 104 100 103 101
3 2 110.0 112 108 111 109
4 1 76.4  78  75  77  74
4 2 88.7  90  87  89  88
1 1 115.0 116 114 117 113
2 2 99.5  101 98  100 99
3 1 108.2 110 106 109 107
4 2 84.3  86  83  85  82
;
run;

title "Frequency table and chi-square test";
title2 "page 15";
proc surveyfreq data = hints5_cycle3 varmethod = jackknife;
  weight TG_all_FINWT0;
  repweights TG_all_FINWT1 - TG_all_FINWT4 / df = 3 jkcoefs = 0.98;
  tables edu * gender / cl row col wchisq;
run;
title;
title2;
