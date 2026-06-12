/* Bundle t001 - HINTS 5 Cycle 1 public-use format definitions.

   The VALUE definitions below are taken verbatim from the repository's
   "HINTS 5 Cycle 1 Public Formats.sas" (the NCI-provided public-use format
   library). This bundle runs a representative, diverse subset of those
   formats - numeric value lists, numeric ranges (00-12), $-character
   formats, and character ranges ("A"-"Z") - then applies them to a small
   set of survey rows with PROC PRINT so the labels are exercised end to end. */

proc format;
 Value $Stratum
     "CA" = "Appalachia Stratum"
     "HM" = "High Minority Areas"
     "LM" = "Low Minority Areas"
 ;
 Value HIGHSPAN
     1 = "Yes"
     2 = "No"
 ;
 Value AdultsI
     -9 = "Missing data"
     1 = "Yes"
     2 = "No"
 ;
 Value MailHHA
     -1 = "Inapplicable, coded 2 in AdultsInHH"
     -6 = "Missing data (Filter Missing)"
     -9 = "Missing data (Not Ascertained)"
     00-12 = "Number of adults living in the household"
 ;
 Value SeekCan
     -9 = "Missing data (Not Ascertained)"
     1 = "Yes"
     2 = "No"
 ;
 Value GenderC
     -5 = "Multiple responses selected in error"
     -9 = "Missing data (Not Ascertained)"
     1 = "Male"
     2 = "Female"
 ;
 Value Educati
     -9 = "Missing data (Not Ascertained)"
     1 = "Less than 8 years"
     2 = "8 through 11 years"
     3 = "12 years or completed high school"
     4 = "Post high school training other than college (vocational or technical)"
     5 = "Some college"
     6 = "College graduate"
     7 = "Postgraduate"
 ;
 Value $StrongN
     "-1" = "Inapplicable, coded -5 or 1 or 2 or 3 or 4 or 5 or 6 or 7 or 8 or 9 or 10 or 11 or 12 in"
     "-2" = "Question answered in error (Commission Error)"
     "-6" = "Missing data (Filter Missing)"
     "-9" = "Missing data (Not Ascertained)"
     "A"-"Z" = "Verbatim response"
 ;
run;

/* Apply a representative subset of the Cycle 1 formats to sample rows. */
data hints5_cycle1;
  input Stratum $ HIGHSPANLI AdultsInHH MailHHAdults SeekCancerInfo
        GenderC Education StrongNeedHealthInfo_OS $;
  datalines;
CA 1 1 3 1 1 6 X
HM 2 1 9 2 2 3 K
LM 1 2 12 1 1 7 Q
CA 2 -9 -9 -9 -9 -9 -9
;
run;

title "HINTS 5 Cycle 1 - public-use formats applied";
proc print data = hints5_cycle1;
  format Stratum $Stratum.
         HIGHSPANLI HIGHSPAN.
         AdultsInHH AdultsI.
         MailHHAdults MailHHA.
         SeekCancerInfo SeekCan.
         GenderC GenderC.
         Education Educati.
         StrongNeedHealthInfo_OS $StrongN.;
run;
title;
