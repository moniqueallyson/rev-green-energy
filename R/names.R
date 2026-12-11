# Function to only match company names
match_name <- function(x) {
  clean_name(x) |>
    replace_values(
      "amd" ~ "advanced micro devices",
      "bd" ~ "becton dickinson",
      "carmax auto superstores" ~ "carmax",
      "davita kidney care" ~ "davita",
      "dell" ~ "dell technologies",
      "estée lauder" ~ "estee lauder",
      "hartford financial services" ~ "hartford insurance",
      "jacobs engineering" ~ "jacobs solutions",
      c("j", "jm smucker") ~ "j m smucker",
      "johnson controls" ~ "johnson controls international",
      "kohls department stores" ~ "kohls",
      "pnc bank national association" ~ "pnc financial services",
      "starbucks coffee" ~ "starbucks"
    )
}

# Function for new company names
clean_name <- function(x) {
  x <- str_to_lower(x) |>
    str_remove_all("\\(.*?\\)") |> # remove brackets
    str_remove("/[a-z]{2,3}/?$") |> # remove any business letters
    str_remove_all("[.']") |> # remove period
    str_replace_all("[^[:alnum:]]", " ") |> # swap out non-alphanumeric letters
    str_remove_all("\\b(the|inc|incorporated|corp|corporation|co|company|companies|ltd|plc|llc|group|holdings?)\\b") |> # remove business titles
    str_squish()
  case_when(
    str_detect(x, "google") ~ "alphabet",
    str_detect(x, "^amazon") ~ "amazon",
    str_detect(x, "exxon") ~ "exxonmobil",
    x == "citi" ~ "citigroup",
    str_detect(x, "^hertz") ~ "hertz",
    str_detect(x, "^ibm|international business machines") ~ "ibm",
    str_detect(x, "salesforce") ~ "salesforce",
    str_detect(x, "^t mobile") ~ "t mobile",
    .default = x
  )
}

# Function to swap in the green spelling wherever there's a match
use_green_names <- function(df) {
  df |>
    mutate(match = match_name(company)) |>
    left_join(green_key, by = "match") |>
    mutate(company = coalesce(green_name, company)) |>
    select(-match, -green_name)
}