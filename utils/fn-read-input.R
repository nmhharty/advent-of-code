# function to read in input files each day

library(httr2)
library(glue)

get_aoc_input <- function(
  day,
  year = 2026,
  dir = "2026/input",
  as_lines = TRUE
) {
  # 1. Ensure local cache directory exists
  if (!dir.exists(dir)) {
    dir.create(dir, recursive = TRUE)
  }
  file_path <- file.path(dir, sprintf("day%02d.txt", day))

  # 2. Download only if not already cached locally
  if (!file.exists(file_path)) {
    session <- Sys.getenv("AOC_SESSION")
    GitHub_agent_cred <- Sys.getenv("GitHub_agent_cred")
    if (session == "") {
      stop(
        "AOC_SESSION not found. Add it to your .Renviron file.",
        call. = FALSE
      )
    }
    if (GitHub_agent_cred == "") {
      stop(
        "GitHub_agent_cred not found. Add it to your .Renviron file.",
        call. = FALSE
      )
    }

    url <- glue("https://adventofcode.com/{year}/day/{day}/input")

    resp <- request(url) |>
      req_headers(
        Cookie = paste0("session=", session),
        `User-Agent` = GitHub_agent_cred
      ) |>
      req_perform()

    # Save the response to disk so readLines() can find it
    writeLines(resp_body_string(resp), file_path, sep = "")
  }

  message("Current Year is ", year, " and current directory is ", dir, "/")

  # 3. Return the data so you can assign it outside the function
  if (as_lines) {
    return(readLines(file_path, warn = FALSE))
  } else {
    return(paste(readLines(file_path, warn = FALSE), collapse = "\n"))
  }
}
