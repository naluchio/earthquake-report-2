# R/01-import.R — Download earthquake data from USGS

library(httr2)

resp <- request("https://earthquake.usgs.gov/fdsnws/event/1/query") |>
  req_url_query(
    format       = "csv",
    starttime    = Sys.Date() - 30,
    endtime      = Sys.Date(),
    minmagnitude = 4.5
  ) |>
  req_perform()

# Write the response body to a file
writeBin(resp_body_raw(resp), "data/raw/earthquakes.csv")

cat("Fetched earthquakes from USGS API\n")