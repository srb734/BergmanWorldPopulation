load("data/WorldPopulation.rda")
head(WorldPopulation)
@@ -15,7 +15,11 @@
  #' @export
  CountryPopulation <- function(country_name) {
    # Filter the data for the provided country
    -  df <- cleaned_world_pop_est %>%
      +  if (!(country_name %in% WorldPopulation$Country)) {
        +    stop("Country not found in the dataset.")
        +  }
    +
      +  df <- WorldPopulation %>%
        filter(Country == country_name) %>%
        mutate(Population = as.numeric(Population))
