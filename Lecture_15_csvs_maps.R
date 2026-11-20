# Demo: making a csv file, then loading it into R Studio

library("dplyr")
skating_medals_df <- read.csv("skating_medals.csv")

skating_medals_df |>
  group_by(country) |>
  summarize(
    medal_count = n()
  )


## Maps demos
library(ggplot2)

# install maps if needed
# install.packages("maps")
state_shape <- map_data("state")


# Make a map outline of US
ggplot(data = state_shape) +
  geom_polygon(aes(
    x = long,
    y = lat,
    group = group,
    fill = region
  ))
 

# Let's add a point to my map, particularly the UW location
uw_location_df <- read.csv("uw_location.csv")

# Make a map with the data point showing UW location
ggplot(data = state_shape) +
  geom_polygon(aes(
    x = long,
    y = lat,
    group = group
  )) +
  geom_point(data = uw_location_df,
             aes(
               x = longitude,
               y = lattitude
             ),
             color = "red" ) +
  coord_map() # helps make map less distorted


# Make Choropleth of am I here
my_location_df <- read.csv("my_location.csv")
my_location_df <- my_location_df |>
  mutate(state_lower = tolower(state))

# Join my location to the state shape
# my location "state" will match state_shape "region"
state_shape_my_location_df <-
  state_shape |>
  inner_join(my_location_df, join_by(region == state_lower))



ggplot(data = state_shape_my_location_df) +
  geom_polygon(aes(
    x = long,
    y = lat,
    group = group,
    fill=am.I.here
  ))
