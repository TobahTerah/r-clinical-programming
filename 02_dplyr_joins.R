library(pharmaversesdtm)
library(dplyr)

dm <- pharmaversesdtm::dm
ae <- pharmaversesdtm::ae
glimpse(dm)
glimpse(ae)

#SAS DATA step and MERGE rewritten in dplyr
# --- Task 1: DATA step ---------------------------------
# data dm2; set dm;
#   where ARM ne 'Screen Failure';
#   if missing(AGE) then AGEGR1 = ' ';
#   else if AGE < 65 then AGEGR1 = '<65';
#   else if AGE <= 80 then AGEGR1 = '65-80';
#   else AGEGR1 = '>80';
#   keep USUBJID ARM ACTARM AGE AGEGR1 SEX;
# run;
# proc sort data=dm2; by USUBJID; run;

dm2 <- dm |>
  filter(!ARM == 'Screen Failure') |>
  mutate(
    AGEGR1 = case_when(
      AGE < 65  ~ "<65",
      AGE  <= 80      ~ "65-80",
      AGE   > 80  ~ ">80"
    )
  )|>
  select(USUBJID, ARM, ACTARM, AGE, AGEGR1, SEX) |>
  arrange(USUBJID)

# --- Task 2: check the derivation ---------
dm2 |>
  group_by(AGE) |>
  summarise(n = n(), min_age = min(AGE), max_age = max(AGE))

# --- Task 3: MERGE with "if a and b" --------------
# data ae_dm; 
#   merge ae(in=a) dm2(in=b);
#   by USUBJID; 
#   if a and b; 
#  run;

ae_dm <- ae |>
  inner_join(dm2, join_by(USUBJID))
ae_dm

# --- Task 4: randomised subjects with no AEs -----------
no_ae <- dm2 |>
  anti_join(ae, by = "USUBJID")

no_ae