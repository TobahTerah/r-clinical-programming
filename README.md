# r-clinical-programming
## Findings: DM

- 306 subjects, with one record per subject
- 52 screen failures; 254 subjects randomised
- Planned arms: Placebo 86, Xanomeline High Dose 84, Xanomeline Low Dose 84
- 12 subjects planned for High Dose have an actual arm of Low Dose, which
  affects safety denominators
- Age is similar across arms (mean 74.4 to 75.7 years)
- The High Dose arm has a lower proportion of females (48%) than Placebo (62%)
  or Low Dose (60%)
  
  `02_dplyr_joins.R` - SAS DATA step and MERGE rewritten in dplyr, with checks