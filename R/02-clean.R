# how many earthquakes are >5.0?

library(tidyverse)
raw <- read_csv("data/raw/earthquakes.csv")

n_eq_g5 <- raw |>
  filter(mag>5) |> 
  count()

min_date <- raw |> 
  summarize(min=min(ymd_hms(time)))

max_date <- raw |> 
  summarize(max=max(ymd_hms(time)))

save(n_eq_g5, min_date, max_date,
     file = "data/clean/number_earthquakes.RData")

# make clean dataset

clean <- raw |>
  select(time, mag)

save(clean, file = here::here("data/clean/clean.RData"))
save(clean, file=here::here("data", "clean", "clean.RData"))
#write_csv(clean, file=here::here("data", "clean", "clean.csv"))
