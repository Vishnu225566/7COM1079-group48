# Group 48 - ds063 department store sales

library(tidyverse)

sales <- read_csv("department_store_dataset.csv", show_col_types = FALSE)

cat("Rows:", nrow(sales), "\n")
cat("Salespeople:", n_distinct(sales$Seller), "\n")
cat("Missing values:", sum(is.na(sales)), "\n")
cat("Dates:", format(min(sales$Date)), "to", format(max(sales$Date)), "\n\n")

sales <- sales |>
  mutate(
    period = if_else(month(Date) == 12, "December", "Other months"),
    period = factor(period, levels = c("December", "Other months"))
  )

revenue_summary <- sales |>
  group_by(period) |>
  summarise(
    seller_days = n(),
    mean_revenue = round(mean(Revenue), 2),
    sd_revenue = round(sd(Revenue), 2),
    median_revenue = round(median(Revenue), 2)
  )
print(revenue_summary)

monthly <- sales |>
  group_by(month = month(Date)) |>
  summarise(mean_revenue = round(mean(Revenue)))
print(monthly, n = 12)

