# solution for 2026 day 2

## PART 1 ##

library(dplyr)
library(stringr)

# load functions
source("utils/fn-read-input.R")

# get today's data
data <- get_aoc_input(day = 2)

data <- as.data.frame(data)

# waypoints, repeat pattern
waypoint <- "roygbv"

# determine how long the program is, to determine # sequences of the waypoint are needed
program_length <- nchar(data$data) # this tells me how many positions the robot moves to

full_waypoints <- strrep(waypoint, program_length)

# identifying locations of each waypoint requires the data to be a character vector
data_indiv_char <- str_split(data, "")
data_indiv_char <- data.frame(
  x = as.character((unlist(data_indiv_char)))
)

# build data frame with the position count from one waypoint to next based upon the program (aka data_indiv_char)
position_count <- data.frame(start = 1)

# position 1
start_pos <- 1
sub_text <- str_sub(full_waypoints, start = start_pos)
match_pos <- str_locate(sub_text, fixed(data_indiv_char[1, ]))[1, "start"]
final_pos <- match_pos - 1

position_count <- position_count |>
  bind_rows(final_pos)
position_count <- position_count |>
  mutate(next_start = cumsum(position_count$start))

# position 2
start_pos_2 <- position_count[2, 2]
sub_text_2 <- str_sub(full_waypoints, start = start_pos_2)
match_pos_2 <- str_locate(sub_text_2, fixed(data_indiv_char[2, ]))[1, "start"]
final_pos_2 <- match_pos_2 - 1

position_count <- position_count |>
  bind_rows(final_pos_2)
position_count <- position_count |>
  mutate(next_start = cumsum(position_count$start))


# position 3
start_pos_3 <- position_count[3, 2]
sub_text_3 <- str_sub(full_waypoints, start = start_pos_3)
match_pos_3 <- str_locate(sub_text_3, fixed(data_indiv_char[3, ]))[1, "start"]
final_pos_3 <- match_pos_3 - 1

position_count <- position_count |>
  bind_rows(final_pos_3)
position_count <- position_count |>
  mutate(next_start = cumsum(position_count$start))

# build a for loop
## the pattern starts with position 2
position_count_fp <- data.frame(start = 1)

# position 1
start_pos <- 1
sub_text <- str_sub(full_waypoints, start = start_pos)
match_pos <- str_locate(sub_text, fixed(data_indiv_char[1, ]))[1, "start"]
final_pos <- match_pos - 1

position_count_fp <- position_count_fp |>
  bind_rows(final_pos)
position_count_fp <- position_count_fp |>
  mutate(next_start = cumsum(position_count_fp$start))

# # position 2
# start_pos_2 <- position_count[2, 2]
# sub_text_2 <- str_sub(full_waypoints, start = start_pos_2)
# match_pos_2 <- str_locate(sub_text_2, fixed(data_indiv_char[2, ]))[1, "start"]
# final_pos_2 <- match_pos_2 - 1
#
# position_count_fp <- position_count_fp |>
#   bind_rows(final_pos_2)

for (i in 2:program_length) {
  start_pos_i <- position_count_fp[i, 2]
  sub_text_i <- str_sub(full_waypoints, start = start_pos_i)
  match_pos_i <- str_locate(sub_text_i, fixed(data_indiv_char[i, ]))[1, "start"]
  final_pos_i <- match_pos_i - 1

  position_count_fp <- position_count_fp |>
    bind_rows(final_pos_i)
  position_count_fp <- position_count_fp |>
    mutate(next_start = cumsum(position_count_fp$start))
## ART 2 ##
