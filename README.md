# Mamaearth D2C Retention and Channel Mix Analysis

## Overview

This is a learning portfolio project by Arijit Majumder, MBA Data Analytics graduate and fresher Data Analyst.
Industry: D2C consumer brand. Primary tool: Python plus SQL plus Excel. Dashboard font: Palatino style elegant serif.

Business question: Which product lines and acquisition channels produce a second order fastest?

## Data honesty note

The dataset is clearly labelled realistic synthetic data generated for learning.
It is not internal company data and it does not claim any real company performance.
Every insight below was computed from the included cleaned CSV with 3,480 records.

## Dashboard

![Dashboard](dashboard.png)

The dashboard uses a company inspired colour theme, KPI cards, a category bar chart,
a monthly trend, an outcome rate chart and a scatter view. It is not a plain white template.

## Key insights

| Metric | Value | Business meaning |
|---|---|---|
| Records analysed | 3,480 | Enough rows to compare categories and months with stable averages |
| Total order value inr | 61.89 lakh INR | Overall scale of the analysed activity |
| Average order value inr | 1,778 INR | Typical value before skew is considered |
| Median order value inr | 1,686 INR | Midpoint record, useful beside the mean |
| Average days between orders | 93.1 | Operating level of the secondary driver |
| Second Order Placed rate | 36.7% | Share of records reaching the tracked outcome |
| Top category | Body Care | Largest contributor at 21.2% of total value |
| Top segment | Marketplace | Largest segment at 25.9% of total value |
| Peak month | December 2025 | Highest monthly total at 5.90 lakh INR |
| Correlation, value with secondary metric | 0.39 | Direction and strength of association, not causation |
| Average rating | 3.99 out of 5 | Experience quality signal in the synthetic records |

## Category summary

| Product Line | Records | Total value | Outcome rate |
|---|---|---|---|
| Body Care | 542 | 13.11 lakh INR | 42.1% |
| Sunscreen | 524 | 11.51 lakh INR | 35.7% |
| Baby Care | 845 | 10.27 lakh INR | 35.1% |
| Face Wash | 505 | 10.03 lakh INR | 40.4% |
| Hair Care | 548 | 9.44 lakh INR | 33.9% |
| Skin Care | 516 | 7.53 lakh INR | 34.1% |

## Segment summary

| Acquisition Channel | Records | Total value | Outcome rate |
|---|---|---|---|
| Marketplace | 903 | 16.06 lakh INR | 37.3% |
| Brand Website | 878 | 15.47 lakh INR | 36.6% |
| Retail Store | 869 | 15.34 lakh INR | 36.2% |
| Social Ads | 830 | 15.03 lakh INR | 36.7% |

## Process, step by step

1. Framed the business question before touching the data, so every chart answers a decision.
2. Generated clearly labelled synthetic records with a fixed random seed for reproducibility.
3. Checked missing values, duplicates, date range and numeric ranges after generation.
4. Standardised category and segment labels so grouping does not split the same label twice.
5. Created the cleaned CSV with one row per record and typed columns for order_value_inr, days_between_orders and second_order_placed.
6. Aggregated by product_line to compare volume, total value, average value and outcome rate together.
7. Aggregated by acquisition_channel to see whether segment mix explains category differences.
8. Built a monthly trend to separate steady movement from one month spikes.
9. Compared mean with median to spot skew from large records.
10. Measured correlation between order_value_inr and days_between_orders and treated it as association, not proof of cause.
11. Ranked categories and segments so recommendations start where impact is largest.
12. Designed the dashboard with KPI cards first, then category, trend, outcome and scatter views.
13. Used Palatino style elegant serif on the dashboard so this project has its own visual identity.
14. Wrote findings only from numbers computed in the included data file.
15. Added limitations and a short interview explanation so the work can be defended honestly.

## Findings and recommendations

### Finding 1: Body Care leads on total value

It contributes 13.11 lakh INR, which is 21.2% of the total across 3,480 records.

Recommendation: Protect the drivers behind this category first, because small percentage gains here move the overall number most.

### Finding 2: Body Care has the strongest outcome rate

Its second order placed rate is 42.1%, against 33.9% for Hair Care.

Recommendation: Study what differs in process, mix and timing before copying the playbook to weaker categories.

### Finding 3: Marketplace is the largest segment

It accounts for 25.9% of total value.

Recommendation: Segment level targets should reflect this weight instead of treating every segment as equal.

### Finding 4: Peak month was December 2025

Monthly value reached 5.90 lakh INR in that month.

Recommendation: Check whether seasonality, campaigns or supply explain the peak before forecasting it forward.

### Finding 5: Average value sits above the median

Mean is 1,778 INR and median is 1,686 INR, so larger records pull the average up.

Recommendation: Report median beside mean in reviews so a few large records do not hide the typical experience.

### Finding 6: Secondary metric moves with value, correlation 0.39

Average days between orders is 93.1 across the dataset.

Recommendation: Treat this as association only. Test changes on a small cohort before claiming cause and effect.

### Finding 7: Overall outcome rate is 36.7%

Average rating is 3.99 out of 5 in the synthetic records.

Recommendation: Set the next improvement target from the best category rate, then track weekly with the same definition.

## Files

| File | Purpose |
|---|---|
| README.md | Project file described in the run section |
| dashboard.png | Project file described in the run section |
| data/mamaearth_d2c_retention_mixed_cleaned.csv | Project file described in the run section |
| linkedin_draft.md | Project file described in the run section |
| mamaearth_d2c_retention_mixed_tracker.xlsx | Project file described in the run section |
| sql_queries.sql | Project file described in the run section |
| analysis.db | Project file described in the run section |
| results/ | Project file described in the run section |
| analysis.py | Project file described in the run section |

## How to run or recreate

1. Open the cleaned CSV in the data folder and confirm the column names.
2. Recreate the KPI cards from the key insights table definitions.
3. Build the category bar chart, monthly trend, outcome rate chart and scatter view in that order.
4. Apply the colour theme and the Palatino style elegant serif font family used on dashboard.png.
5. For SQL files, load the CSV into a table named records and run queries in order.
6. For Excel files, start on the Summary sheet, then inspect Data and Formulas Used.
7. For the Docker project, run docker compose up from the project folder, then open localhost port 8501.
8. Containers were not claimed as run during creation. The compose file is provided for local verification.

## Skills demonstrated

1. Business question framing for d2c consumer brand analytics.
2. Data cleaning and typed CSV preparation.
3. Aggregation by category, segment and month.
4. KPI definition with mean, median, share and outcome rate.
5. Correlation reading with honest causation limits.
6. Dashboard storytelling with colour, hierarchy and a distinct font.
7. Tool specific work in Python plus SQL plus Excel.
8. Recommendation writing tied to computed evidence.

## What I learned

1. Averages need medians beside them when large records skew the mean.
2. Category rank changes when volume, value and outcome rate are read together.
3. Monthly peaks need a seasonality check before they become forecasts.
4. A dashboard reads faster when KPI cards answer scale before charts explain mix.
5. Honest synthetic data labelling keeps a learning portfolio credible in interviews.

## Limitations

1. Synthetic data cannot prove real customer or company behaviour.
2. No cost, margin or competitor data is included, so profit conclusions are out of scope.
3. Correlation in this file does not establish cause and effect.
4. Category effects were built into generation, so real data may rank categories differently.
5. The next version should use a public dataset with a cited source and refresh the findings.

## Sixty second interview explanation

I built this d2c consumer brand project to answer one question: Which product lines and acquisition channels produce a second order fastest?
I prepared 3,480 clearly labelled synthetic records, cleaned them into one typed table,
then compared category, segment and monthly views. The headline result is that
Body Care contributes 21.2% of total value, while
Body Care reaches a 42.1% outcome rate.
I used Python plus SQL plus Excel for the analysis layer and designed the dashboard in Palatino style elegant serif
so the story is readable in under a minute. My recommendation is to protect the
leading category, learn from the best outcome rate, and test changes on a small
cohort before scaling, because correlation here is not proof of causation.

## Author

Arijit Majumder, fresher Data Analyst. Strongest tools: Power BI, Advanced Excel and SQL.
