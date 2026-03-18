library(readxl)
library(dplyr)
library(tidyr)
library(stringer)
library(ggplot2)
library(DescTools)
library(effsize)
library(lm.beta)
library(effects)
library(ggeffects)
library(patchwork)

data <- read.csv("Qualtrics_data_extraction(Exp_values).csv")

str(data)
summary(data)
colSums(is.na(data))


data <- data %>%
