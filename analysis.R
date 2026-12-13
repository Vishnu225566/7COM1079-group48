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

fig1 <- ggplot(sales, aes(x = period, y = Revenue)) +
  geom_boxplot(fill = "grey85", colour = "black", outlier.alpha = 0.15, width = 0.5) +
  stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "white", colour = "black") +
  labs(
    title = "Daily revenue per salesperson",
    subtitle = "Diamond marks the mean",
    x = NULL,
    y = "Revenue per day"
  ) +
  theme_classic(base_size = 12)
ggsave("fig1_boxplot_revenue.png", fig1, width = 7, height = 4.5, dpi = 300)

fig2 <- ggplot(sales, aes(x = Revenue)) +
  geom_histogram(binwidth = 1000, boundary = 0, fill = "grey75", colour = "black") +
  facet_wrap(~ period, ncol = 1, scales = "free_y") +
  labs(
    title = "Distribution of daily revenue",
    x = "Revenue per day",
    y = "Seller-days"
  ) +
  theme_classic(base_size = 12)
ggsave("fig2_histogram_revenue.png", fig2, width = 7, height = 5, dpi = 300)

welch <- t.test(Revenue ~ period, data = sales, var.equal = FALSE)
print(welch)

by_year <- sales |>
  group_by(year = year(Date), period) |>
  summarise(mean_revenue = round(mean(Revenue)), .groups = "drop") |>
  pivot_wider(names_from = period, values_from = mean_revenue)
print(by_year)

if (welch$p.value < 0.05) {
  cat("\nDecision: p < 0.05, so H0 is rejected.\n")
} else {
  cat("\nDecision: p >= 0.05, so H0 is not rejected.\n")
}
