
world_pops_est <- readxl::read_xlsx("data-raw/World_Population.xlsx", sheet = 'ESTIMATES', skip = 16, col_names = TRUE )
WorldPopulation <- world_pops_est %>%
  filter(Type == 'Country/Area') %>%
  rename(`Country Name` = `Region, subregion, country or area *`) %>%
  select(`Country Name`, `1950`:`2020`) %>%
  pivot_longer(cols = `1950`:`2020`, names_to = "Year", values_to = "Population") %>%
  mutate(Year = as.numeric(Year)) %>%
  rename(Country = `Country Name`)



usethis::use_data(WorldPopulation)
