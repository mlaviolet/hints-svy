/* Bundle t002 - HINTS 5 Cycle 3 recoding step (pages 14-15 of hints.sas).

   The temporary PROC FORMAT block and the DATA-step recoding logic below are
   taken verbatim from the repository's "hints.sas": GenderC -> gender,
   Education collapsed to four levels (edu), SeekCancerInfo to a 0/1 indicator,
   GeneralHealth with negative codes set to missing, and formats applied to the
   recoded variables. In the repo this runs against library.hints5_cycle3_public;
   here it runs against a small set of sample rows that exercise each recode
   branch (valid levels plus the negative-code paths), then PROC FREQ tallies
   the recoded, formatted variables. */

/* page 14-15 */
proc format; *First create some temporary formats;
  value Genderf
    1 = "Male"
    2 = "Female";
  value Educationf
    1 = "Less than high school"
    2 = "12 years or completed high school"
    3 = "Some college"
    4 = "College graduate or higher";
  value seekcancerinfof
    1 = "Yes"
    0 = "No";
  value Generalf
    1 = "Excellent"
    2 = "Very good"
    3 = "Good"
    4 = "Fair"
    5 = "Poor";
run;

/* sample rows standing in for library.hints5_cycle3_public */
data hints5_cycle3;
  input genderc education seekcancerinfo generalhealth;
  datalines;
1 1 1 1
2 3 2 2
1 5 1 3
2 6 2 4
1 7 1 5
2 2 2 2
1 4 1 3
2 1 2 1
1 3 1 2
2 5 2 4
1 6 1 3
2 7 2 5
1 -9 1 2
2 4 -6 -9
1 2 1 -7
2 6 2 3
;
run;

data hints5_cycle3;
  set hints5_cycle3;
  /*Recode negative values to missing*/
  if genderc = 1 then gender = 1;
  if genderc = 2 then gender = 2;
  if genderc in (-9, -7) then gender = .;
  /*Recode education into four levels, and negative values to missing*/
  if education in (1, 2) then edu = 1;
  if education = 3 then edu = 2;
  if education in (4, 5) then edu = 3;
  if education in (6, 7) then edu = 4;
  if education in (-9, -7) then edu = .;
  /*Recode seekcancerinfo to 0- 1 format for proc rlogist procedure, and negative values to missing */
  if seekcancerinfo = 2 then seekcancerinfo = 0;
  if seekcancerinfo in (-9, -6, -2, -1) then seekcancerinfo = .;
  /*Recode negative values to missing for proc regress procedure*/
  if generalhealth in (-5, -9, -7) then generalhealth = .;
  /*Apply formats to recoded variables */
  format gender genderf. edu educationf. seekcancerinfo seekcancerinfof.
    generalhealth generalf.;
run;

title "Recoded HINTS 5 Cycle 3 variables - frequency tables";
proc freq data = hints5_cycle3;
  tables gender edu seekcancerinfo generalhealth / nocum nopercent;
run;
title;
