library(dplyr)
library(ggplot2)
library(scales)
Pre_health_data1 <- read.csv("Qualtrics_data_extraction(Exp_values).csv")
str(Pre_health_data1)


questions <- c(42, 43, 44, 45, 46)

df$yes_count <- rowSums(df[, cols] == "Yes", na.rm = TRUE)
yes_values <- c("yes", "Yes", "YES", "1", 1, TRUE)

df$yes_count <- apply(df[, questions], 1, function(x) {
  sum(tolower(as.character(x)) %in% tolower(yes_values), na.rm = TRUE)
})
