library(tidyverse)
data <- read.csv("Pre_Health_Survey_Data.csv")
head(data)
glimpse(data)


library(janitor)
data <- clean_names(data)
data <- janitor::remove_empty(data)

#--- Q11 Graph ---#
q20 = na.omit(as.numeric(data[, "q20"]))
counts = table(q20)
counts = counts[c("3", "4")]
barplot(counts,
        names.arg = c("Yes", "No"),
        col = c("green", "red"),
        main = "Q20: Awareness of IVF",
        ylab = "Number of responses",
        ylim = c(0, 500),
        xlim = c(0, 10))
legend("topright",
       legend = c("Yes", "No"),
       fill = c("green", "red"))

data <- read.csv("Pre_Health_Survey_Data.csv", header = TRUE, stringsAsFactors = FALSE, check.names = FALSE, quote = "\"", sep = ",")
data <- read.csv(
  "Pre_Health_Survey_Data.csv",
  header = TRUE,
  stringsAsFactors = FALSE,
  quote = "\"",
  sep = ",",
  fill = TRUE
)

head(data) 
glimpse(data)

table(data$q20, useNA = "ifany")
names(data)
which(names(data) %like% "q20")
head(data[ , grepl("q20", names(data)) ])
names(data)

