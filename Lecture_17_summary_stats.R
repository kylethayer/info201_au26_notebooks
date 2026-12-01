# Demo of summary stats

# Remember to set session working directory to source file location

heights_df <- read.csv("survey_data/heights-cms.csv")

# load dplyr and then make heights into numbers
library(dplyr)
library(readr) # to convert numbers better
heights_df <- 
  heights_df |>
  mutate(height = parse_number(height))

# try a histogram
library(ggplot2)
library(scales)
ggplot(data = heights_df) +
  geom_histogram(
    mapping = aes(x = height),
    binwidth = 2)

# now let's look at social media engagement
soc_med_eng_df <- read.csv("survey_data/max_social_post_engagement_fixed.csv")

# let's make a histogram of that data
ggplot(data = soc_med_eng_df) +
  geom_histogram(
    mapping = aes(x = fixed_count),
    binwidth = 100000
  ) +
  scale_x_continuous(
    labels = label_number(scale_cut = cut_short_scale())
  )



### Mean meadian and mode

# let's check height
mean_height <- 
  heights_df |>
    pull(height) |>
    mean()

median_height  <- 
  heights_df |>
    pull(height) |>
    median()

# from: https://www.geeksforgeeks.org/r-language/mean-median-and-mode-in-r-programming/
get_mode <- function(v) {
  uniqv <- unique(v)
  uniqv[which.max(tabulate(match(v, uniqv)))]
}

mode_height <-
  heights_df |>
    pull(height) |>
    get_mode()


# mean median mode for social media engagement
mean_soc <- soc_med_eng_df |>
  pull(fixed_count) |>
  mean(na.rm = TRUE)

median_soc <- soc_med_eng_df |>
  pull(fixed_count) |>
  median(na.rm = TRUE)

mode_soc <- soc_med_eng_df |>
  pull(fixed_count) |>
  get_mode()
