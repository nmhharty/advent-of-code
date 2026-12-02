# solution for 2026 day 1

## PART 1 ##

library(dplyr)

# load functions
source("utils/fn-read-input.R")

# get today's data
data <- get_aoc_input(day = 1)

data <- data |>
  as.data.frame() |>
  mutate(data = as.numeric(data))

top_three <- data |>
  group_by(data) |>
  summarise(count = n()) |>
  arrange(desc(count)) |>
  slice_head(n = 3)

top_three[1, 1] * top_three[2, 1] * top_three[3, 1]
# answer = 125968030

## PART 2 ##
bottom_three <- data |>
  group_by(data) |>
  summarise(count = n()) |>
  arrange(count) |>
  slice_head(n = 3)

bottom_three[1, 1] * bottom_three[2, 1] * bottom_three[3, 1]
# answer = 40129375
