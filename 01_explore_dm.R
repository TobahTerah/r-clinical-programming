library(pharmaversesdtm)
library(dplyr)
library(ggplot2)

dm <- pharmaversesdtm::dm

# Structure (like PROC CONTENTS)
glimpse(dm)

# First rows (like PROC PRINT with obs=10)
head(dm, 10)

# One row per subject? Should return 0 rows
dm |> count(USUBJID) |> filter(n > 1)

# Frequencies (like PROC FREQ)
dm |> count(ARM)
dm |> count(ARM, SEX)

# Planned vs actual arm: any differences?
dm |> 
  filter(ARM != ACTARM) |> 
  select(USUBJID, ARM, ACTARM)

# Age by arm (like PROC MEANS with a CLASS statement)
dm |>
  filter(ARM != "Screen Failure") |>
  group_by(ARM) |>
  summarise(
    n      = n(),
    mean   = mean(AGE, na.rm = TRUE),
    sd     = sd(AGE, na.rm = TRUE),
    median = median(AGE, na.rm = TRUE),
    min    = min(AGE, na.rm = TRUE),
    max    = max(AGE, na.rm = TRUE)
  )

# Age distribution by arm
dm |>
  filter(ARM != "Screen Failure") |>
  ggplot(aes(x = ARM, y = AGE)) +
  geom_boxplot() +
  labs(title = "Age by planned treatment arm", x = NULL, y = "Age (years)")
