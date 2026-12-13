# 7COM1079 Group 48: December sales at a department store

Group project for 7COM1079 Team Research and Development Project, University of Hertfordshire (2026).

## Team

| Name | Student ID |
|---|---|
| Vishnuvardhan Peddi Reddy (submitting student) | 25036243 |
| Madhan Salupala | 25036242 |
| Nithin Bejjanki | 25053861 |
| Madhuri Kamsamsetty | 25022926 |
| Harika Kalam | 25021404 |

## About the project

Shops usually treat December as their best month. We checked whether that is also true for the individual salespeople at one department store, measured as the money each person takes on a single day.

**Research question:** Is the mean daily revenue per salesperson different in December from the mean in the other eleven months?

**Data:** dataset ds063, daily sales for 19 salespeople in seven departments from 2017 to 2022 (41,629 salesperson-days). Every day was labelled either December or other months.

**Result:** mean daily revenue was 5,215.75 in December and 4,219.99 in the other months. A Welch two-sample t-test gives t = 12.918, df = 4128, p < 2.2e-16, so we reject the null hypothesis. A December day brings in about 996 more on average (95% confidence interval 845 to 1,147).

## Who did what

| Member | Work in this repository |
|---|---|
| Vishnuvardhan Peddi Reddy | Created the repository and added the dataset; put the final report and Git log together |
| Madhan Salupala | Read the data and ran the first checks; wrote the Welch t-test |
| Nithin Bejjanki | Split the data into December and other months with a summary table; added the yearly check and the decision |
| Madhuri Kamsamsetty | Made the boxplot (Figure 1); ran the script and added the output and figures |
| Harika Kalam | Made the histogram (Figure 2); wrote the project summary |

## Files

| File | What it is |
|---|---|
| `department_store_dataset.csv` | The dataset (ds063) |
| `analysis.R` | The full R script: checks, groups, summaries, figures and test |
| `Rscript.log` | Output from running the script |
| `fig1_boxplot_revenue.png` | Figure 1: boxplot of daily revenue by period |
| `fig2_histogram_revenue.png` | Figure 2: histogram of daily revenue by period |
| `gitlog.txt` | The Git log shown in Appendix B |
| `7COM1079 Final report Group 48.docx` | The final report |

## How to run

Put `analysis.R` and `department_store_dataset.csv` in one folder and run:

```
Rscript analysis.R > Rscript.log 2>&1
```

Only the tidyverse and base R are used.
