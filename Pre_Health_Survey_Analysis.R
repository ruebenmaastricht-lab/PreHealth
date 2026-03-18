library(tidyverse)
data <- read.csv("Pre_Health_Survey_Data.csv")
head(data)
glimpse(data)


library(janitor)
data <- clean_names(data)
data <- janitor::remove_empty(data)
head(data) 
glimpse(data)
data_copy <- data

correct_answers <- c(Q22 = "Process where fertilization occurs outside the body in a laboratory setting",
                     Q23 = "In a laboratory dish",
                     Q24 = "Younger women generally have higher success rates",
                     Q25 = "20-40",
                     Q26 = "No",
                     Q27 = "No",
                     Q28 = "No",
                     Q29 = "No",
                     Q30 = "No"
                     )
df <- read.csv("Pre_Health_Survey_data.csv")
df[paste0(names(correct_answers), "_recode")] <- 
  lapply(names(correct_answers), function(q) {
    ifelse(df[[q]] == correct_answers[q], 1, 2)
  })

library(tidyverse)

columns_to_plot <- c("Q22", "Q23", "Q24", "Q25")

out_dir <- "selected_charts"
if (!dir.exists(out_dir)) dir.create(out_dir)

for (v in columns_to_plot) {
  
  p <- ggplot(df, aes(x = .data[[v]])) +
    geom_bar(fill = "#2c7fb8") +
    labs(title = paste("Distribution for", v),
         x = v,
         y = "Count") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 25, hjust = 1))
  
  ggsave(filename = file.path(out_dir, paste0(v, ".png")),
         plot = p, width = 6, height = 4, dpi = 150)
}

