library(tidyverse)
library(janitor)
library(broom)

# Load raw CSV files
batting <- read_csv("data/raw/2024_batting.csv") %>%
  clean_names()

pitching <- read_csv("data/raw/2024_pitching.csv") %>%
  clean_names()

wins_2025 <- read_csv("data/raw/2025_wins.csv") %>%
  clean_names()

# Select and rename useful columns
batting_small <- batting %>%
  select(
    team,
    prev_wins = w,
    ops,
    r_gm
  )

pitching_small <- pitching %>%
  select(
    team,
    era,
    fip,
    whip
  )

wins_small <- wins_2025 %>%
  select(
    team,
    next_wins
  )

# Merge into one modeling dataset
team_data <- batting_small %>%
  left_join(pitching_small, by = "team") %>%
  left_join(wins_small, by = "team")

# Check result
print(nrow(team_data))
print(team_data)

# Save clean modeling dataset
write_csv(team_data, "data/processed/team_modeling_data.csv")