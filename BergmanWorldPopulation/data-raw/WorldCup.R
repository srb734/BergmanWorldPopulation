
#3 tbl, tournaments, scoring, attendance

url = 'https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics'

page <- rvest::read_html(url)

page %>% rvest::html_nodes('table')

#tbl 1
tournaments <- page %>%
  rvest::html_nodes('table') %>% .[[1]] %>%                 # Grab a particular table - we are interested in [[1]]
  rvest::html_table(header=TRUE, fill=TRUE) %>%
  dplyr::select("Year", "Host")

head(tournaments)

#tbl2
goal_scores <- page %>%
  html_nodes('table') %>% .[[12]]   %>%
  html_table(header= TRUE, fill=FALSE) %>%
  slice(-(1:2))


head(goal_scores)

#tbl 3
attendance <- page %>%
  html_nodes('table') %>% .[[17]]   %>%
  html_table(header=FALSE, fill=FALSE) %>%
  select((1:4)) %>%
  slice(-(0:2)) %>%
  rename(Year = X1, Matches = X2, Total = X3, Average = X4 )

head(attendance)


hosts <- tournaments %>%
  filter(Year <= 2026) #if hasnt happened yet, cant compute stats

match_scores <- goal_scores %>%
  select(Year, Matches, `Goals scored`) %>%
  mutate(`Goals scored` = parse_number(`Goals scored`))

attend_stats <- attendance %>%
  mutate(Year = parse_number(Year), Matches = parse_number(Matches), Total = parse_number(Total)) %>%
  mutate(Average = Total / Matches) %>%
  drop_na() %>%
  rename(TotalAttendance = Total, AverageAttendance = Average)

WorldCup <- hosts %>%
  cbind(attend_stats$Year, attend_stats$AverageAttendance, attend_stats$TotalAttendance) %>%
  cbind(match_scores$Matches, match_scores$`Goals scored`)
str(World_Cup)

World_Cup_Fin <- WorldCup %>%
  mutate(WorldCup = str_c(Year, Host)) %>%
  mutate(AverageAttendance = `attend_stats$AverageAttendance`, TotalAttendance = `attend_stats$TotalAttendance`, Matches = `match_scores$Matches`, Goals = match_scores$`Goals scored`) %>%
  select(WorldCup, Matches, AverageAttendance, TotalAttendance, Goals)

WorldCup <- World_Cup_Fin %>%
  mutate(AverageAttendance = as.numeric(AverageAttendance))

usethis::use_data(WorldCup)
