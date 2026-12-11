source("R/names.R")
library(tidyverse)

# Read Data -----------------------------------------------------------------

# Read Revenue CSV
years <- 2015:2026
read_revenue <- function(year) {
path <- file.path("data/", paste0("revenue_", year, ".csv"))
read.csv(path)
}
revenue_data <- lapply(years, read_revenue)
names(revenue_data) <- paste0("revenue_", years)

# Read Public GHG CSV
years <- 2020:2022
read_ghg <- function(year) {
path <- file.path("data/", paste0("public_ghg", year, ".csv"))
read.csv(path)
}
public_ghg <- lapply(years, read_ghg)
names(public_ghg) <- paste0("public_ghg", years)

# Read Green CSV
years <- 2020:2024
read_green <- function(year) {
path <- file.path("data/", paste0("green_", year, ".csv"))
read.csv(path)
}
green_data <- lapply(years, read_green)
names(green_data) <- paste0("green_", years)

# Read employees 2026 CSV
employees_2026 <- read.csv("data/employees_2026.csv")

# Rename Columns  -----------------------------------------------------------

# Rename for every GHG
ghg20 <- public_ghg$public_ghg2020 |>
  select(company = Company.Name,
         scope1  = Scope.1.GHG.emissions.tons.CO.e,
         scope2  = Scope.2.emissions..tons.CO.e,
         scope3  = Scope.3.emissions..tons.CO.e,
         revenue = Sales.Revenue,
         profit  = Profit,
         country = Country.Territory,
         scope12    = Scope.1.2,
         profit_12  = Profit.per.ton.in.Scope.1.2,
         profit_123 = Profit.per.ton.in.Scope.1.2.3,
         carbon_usd = CO2.intensity.gram.CO2.USD...Scope.1.3.Revenue.,
         industry = Industry)

ghg21 <- public_ghg$public_ghg2021 |>
  select(company = Company.Name,
         scope1  = X2021.Scope.1.emissions.tons.CO.e,
         scope2  = X2021.Scope.2.emissions.tons.CO.e,
         scope3  = X2021.Scope.3.emissions.tons.CO.e,
         revenue = X2021.Sales...Revenue..Million.USD.,
         profit  = X2021.Profit..Million.USD.,
         scope12 = X2021.Scope.1.2,
         profit_12  = X2021.Profit.per.scope.1.2.emissions,
         profit_123 = X2021.Profit.per.scope.1.2.3.emissions,
         carbon_usd = X2022.CO2.intensity...gram.CO2.per.USD.
         )  |> 
        slice(1:216) # Drop the extra rows in GHG 2021

ghg22 <- public_ghg$public_ghg2022 |>
  select(company = Company.Name,
         scope1  = X2022.Scope.1.emissions.tons.CO.e,
         scope2  = X2022.Scope.2.emissions.tons.CO.e,
         scope3  = X2022.Scope.3.emissions.tons.CO.e,
         revenue = X2022.Sales...Revenue..Millions.USD.,
         profit  = X2022.Profit..Millions.USD.,
         scope12 = X2022.Scope.1.2,
         profit_12 = X2022Profit.per.scope.1.2.emissions,
         profit_123 = X2022Profit.per.scope.1.2.3.emissions,
         carbon_usd = X2022.CO2.intensity...gram.CO2.per.USD.,
         industry = X)

# Rename for green 
green20 <- green_data$green_2020 |> 
     rename(
    company = Partner.Name,
    green_power = Annual.Green.Power.Usage..kWh.,
    gp_pct = GP...of.Total.Electricity.Use,
    industry = Industry,
    gp_resources = Green.Power.Resources
  )

green21 <- green_data$green_2021 |> 
     rename(
    company = Partner.Name,
    green_power = Annual.Green.Power.Usage..kWh.,
    gp_pct = GP...of.Total.Electricity.Use,
    industry = Industry,
    gp_resources = Green.Power.Resources
  )

green22 <- green_data$green_2022 |> 
     rename(
    company = Partner.Name,
    green_power = Annual.Green.Power.Usage..kWh.,
    gp_pct = GP...of.Total.Electricity.Use,
    industry = Industry,
    gp_resources = Green.Power.Resources
  )

green23 <- green_data$green_2023 |> 
     rename(
    company = Partner.Name,
    green_power = Annual.Green.Power.Usage..kWh.,
    gp_pct = GP...of.Total.Electricity.Use,
    industry = Industry,
    gp_resources = Green.Power.Resources
  )

green24 <- green_data$green_2024 |> 
     rename(
    company = Company,
    green_power = Annual.Green.Power.Usage..kWh.,
    gp_pct = GP...of.Total.Electricity.Use.,
    industry = Industry,
    gp_resources = Green.Power.Resources
  )

# Clean and bind data  ------------------------------------------------------

# Green data stack
green_clean <- bind_rows(`2020` = green20,
 `2021` = green21,
  `2022` = green22,
   `2023` = green23, `2024` = green24, .id = "year")


# Clean values inside GHG stack
ghg_clean <- bind_rows(`2020` = ghg20, `2021` = ghg21, `2022` = ghg22,
                    .id = "year") |>
  mutate(
    company = str_squish(company),
    company = replace_values(company,
                     "Facebook" ~ "Meta Platforms",
                     "Anthem" ~ "Elevance Health",
                     "Home Depot" ~ "The Home Depot"),
    scope1     = parse_number(str_remove_all(scope1, "\\s")), # remove spaces and any symbols
    scope2     = parse_number(str_remove_all(scope2, "\\s")),
    scope3     = parse_number(str_remove_all(scope3, "\\s")),
    scope12    = parse_number(str_remove_all(scope12, "\\s")),
    revenue    = parse_number(str_remove_all(revenue, "\\s")),
    # Convert 2020 revenue to match other years
    revenue    = if_else(year == "2020", revenue / 1000000, revenue), # unit in the billions USD
    profit     = parse_number(str_remove_all(profit, "\\s")),
    profit    = if_else(year == "2020", profit / 1000000, profit),
    profit_12  = parse_number(str_remove_all(profit_12, "\\s")),
    profit_123 = parse_number(str_remove_all(profit_123, "\\s")),
    carbon_usd = parse_number(str_remove_all(carbon_usd, "\\s")))

# Create countries df from 2020
countries <- ghg_clean |>
  filter(country != "") |>
  distinct(company, country) |>
  distinct(company, .keep_all = TRUE)

# Fill with countries
ghg_clean <- ghg_clean |>
  select(-country) |>
  left_join(countries, by = "company")

# Fill in 2021 missing industry
industries <- ghg_clean |>
  filter(industry != "") |>
  distinct(company, industry_2020 = industry) |>
  distinct(company, .keep_all = TRUE)

ghg_clean <- ghg_clean |>
  left_join(industries, by = "company") |>
  mutate(
    industry = coalesce(as.character(industry_2020), as.character(industry)),
    industry = as.factor(industry)
  ) |>
  select(-industry_2020)

# Employee data for 2026
employees_clean <- employees_2026 |>
  select(company = Name,
         country = Country,
         industry = Sector,
         employees = Employees,
         revenue = TTM.Revenue,
         net_income = TTM.Net.Income) |>
  mutate(revenue = revenue / 1000000000,        # Unit in the billions USD
         net_income = net_income / 1000000000) |> 
    mutate(industry = as.factor(industry))

# Lowercase revenue
revenue_data$revenue_2015 <- revenue_data$revenue_2015 |> 
    rename(revenue = Revenue)

revenue_data$revenue_2016 <- revenue_data$revenue_2016 |> 
    rename(revenue = Revenue)

revenue_clean <- bind_rows(revenue_data, .id = "year") |> 
  mutate(year = str_remove(year, "^revenue_"),
revenue = as.numeric(str_remove_all(revenue, "[$,B ]"))
) |>
  janitor::clean_names()


# Green clean df contain the neatest company names
green_clean <- green_clean |>
  mutate(company = sub(" / .*", "", company),
gp_pct = parse_number(gp_pct)) 

green_key <- green_clean |>
  mutate(match = match_name(company)) |>
  distinct(match, green_name = company) |>
  distinct(match, .keep_all = TRUE)

# Use function to rename company column
green_clean <- use_green_names(green_clean)
revenue_clean <- revenue_clean |>
  use_green_names()
ghg_clean <- use_green_names(ghg_clean)
employees_clean <- use_green_names(employees_clean)

# Join data  ---------------------------------------------------
# Join green with revenue from 2020 to 2024
green_revenue <- green_clean |>
  left_join(revenue_clean, by = c("company", "year")) |> 
  mutate(
    year = as.numeric(year),
    gp_pct = parse_number(gp_pct),
    green_power = parse_number(green_power),
    revenue = parse_number(revenue),
    revenue = round(revenue, 2),
    industry = as.factor(industry),
    gp_resources = as.factor(gp_resources)
  ) |>
  select(-compared_with_the_highest)

# Create clean data 
write_csv(ghg_clean, file = "outputs/ghg20_22.csv")
write_csv(green_clean, file = "outputs/green20_24.csv")
write_csv(revenue_clean, file = "outputs/revenue15_26.csv")
write_csv(green_revenue, file = "outputs/green_rev20_24.csv")
write_csv(employees_clean, file = "outputs/employees_26.csv")