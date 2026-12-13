# Group 48 - ds063 department store sales

library(tidyverse)

sales <- read_csv("department_store_dataset.csv", show_col_types = FALSE)

cat("Rows:", nrow(sales), "\n")
cat("Salespeople:", n_distinct(sales$Seller), "\n")
cat("Missing values:", sum(is.na(sales)), "\n")
cat("Dates:", format(min(sales$Date)), "to", format(max(sales$Date)), "\n\n")

