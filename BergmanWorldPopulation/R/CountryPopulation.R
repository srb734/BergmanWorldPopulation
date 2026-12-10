#' Plot population from a given string of a country.
#'
#' This takes the given country string and creates a pink scatter plot to demonstrate the change over time of the population.
#'
#' This is still in the description part of the documentation and and it
#' will be until we see something that indicates a new section.
#'
#' @param country_name A real country string
#' @return the plot of \code{country_name} population
#' @examples
#' CountryPopulation('United States of America')
#' CountryPopulation("Russian Federation")
#' CountryPopulation("China")

#' @export
CountryPopulation <- function(country_name) {
  # Filter the data for the provided country
  if (!(country_name %in% WorldPopulation$Country)) {
    stop("Country not found in the dataset.")
  }

  df <- WorldPopulation %>%
    filter(Country == country_name) %>%
    mutate(Population = as.numeric(Population))

  # Create the ggplot object
  plot <- ggplot(df, aes(x = Year, y = Population)) +
    geom_line() +
    geom_point(colour = "pink") +
    theme_bw() + # Black and white theme
    labs(title = country_name,
         x = "Year",
         y = "Population")

  return(plot)
}

