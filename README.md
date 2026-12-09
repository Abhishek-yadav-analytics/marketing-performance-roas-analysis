# Marketing Performance & ROAS Analysis

## Project overview
A self-directed portfolio project analysing digital marketing campaign performance with Excel, SQL and Power BI. The dataset is **synthetic and created for practice**; it is not company or client data.

## Business questions
- Which channel and campaign generate the highest revenue and ROAS?
- How do CTR, CPC, conversion rate and CPA compare?
- Which regions contribute most to revenue?
- Which campaigns should be investigated for lower efficiency?

## Dataset
`data/marketing_campaign_performance.csv` contains 120 synthetic daily records from 1 January to 30 April 2026.

| Field | Description |
|---|---|
| date | Reporting date |
| channel | Google Ads, Meta Ads, LinkedIn Ads or YouTube Ads |
| campaign | Campaign objective |
| region | North, South, East or West |
| impressions | Ad impressions |
| clicks | Ad clicks |
| ad_spend_inr | Spend in INR |
| conversions | Attributed conversions |
| revenue_inr | Attributed revenue in INR |

## KPI formulas
- CTR = total clicks / total impressions
- CPC = total ad spend / total clicks
- Conversion rate = total conversions / total clicks
- CPA = total ad spend / total conversions
- ROAS = total revenue / total ad spend

For aggregate KPIs, calculate ratios from summed numerators and denominators rather than averaging row-level percentages.

## Analysis workflow
1. Import the CSV into Excel or Power BI.
2. Validate data types, missing values, duplicates and outliers.
3. Calculate spend, revenue, CTR, CPC, conversion rate, CPA and ROAS.
4. Compare performance by channel, campaign, region and date.
5. Build KPI cards, trend charts and comparison visuals.
6. Document findings and recommendations supported by the analysis.

## Suggested dashboard
KPI cards for spend, revenue, ROAS, conversions and CPA; daily spend/revenue trend; ROAS by channel; revenue by campaign; campaign performance table; slicers for date, channel, campaign and region.

## Repository structure
- `data/` — synthetic marketing campaign dataset
- `sql/` — PostgreSQL and MySQL analysis scripts
- `powerbi/` — DAX measures and Power BI completion notes
- `dashboard/` — static dashboard preview
- `Marketing_Performance_ROAS_Analysis.xlsx` — Excel dashboard workbook
- `README.md` — project documentation

## Key findings (calculated from the synthetic dataset)

The following results were calculated by aggregating the 120 records and then calculating ratios from the totals.

### Overall KPIs

| Metric | Result |
|---|---:|
| Ad spend | ₹6,36,540 |
| Revenue | ₹52,85,509 |
| Conversions | 2,792 |
| ROAS | 8.30x |
| CTR | 2.48% |
| Conversion rate | 3.06% |
| Cost per acquisition (CPA) | ₹227.99 |

### Channel comparison

| Channel | Revenue | ROAS | CPA |
|---|---:|---:|---:|
| LinkedIn Ads | ₹16,36,092 | 10.21x | ₹187.15 |
| Meta Ads | ₹14,35,982 | 9.30x | ₹198.55 |
| Google Ads | ₹11,84,316 | 7.26x | ₹256.11 |
| YouTube Ads | ₹10,29,119 | 6.48x | ₹304.66 |

**Finding 1 — LinkedIn Ads led channel ROAS.** LinkedIn Ads generated the highest revenue (₹16,36,092) and the highest ROAS (10.21x) among the four channels.

**Finding 2 — YouTube Ads had the lowest channel ROAS.** YouTube Ads recorded 6.48x ROAS and the highest CPA (₹304.66), making it a useful area for further investigation in this practice dataset.

### Campaign comparison

| Campaign | Revenue | ROAS |
|---|---:|---:|
| Brand Awareness | ₹14,42,021 | 11.84x |
| Retargeting | ₹9,84,298 | 8.29x |
| Product Launch | ₹11,21,826 | 8.05x |
| Seasonal Offer | ₹9,33,165 | 6.96x |
| Lead Generation | ₹8,04,199 | 6.55x |

**Finding 3 — Brand Awareness had the highest campaign ROAS.** It generated 11.84x ROAS, while Lead Generation had the lowest at 6.55x.

**Finding 4 — Overall campaign return was 8.30x.** Across all 120 records, ₹6,36,540 in ad spend was associated with ₹52,85,509 in revenue and 2,792 conversions.

### Recommendations for further investigation

- Review YouTube Ads' creative, targeting and placement performance before making budget changes.
- Investigate what contributed to Brand Awareness's higher ROAS and test whether those approaches work in other campaigns.
- Examine Lead Generation's cost and conversion quality to identify possible improvements.
- Validate these patterns with real campaign data before making business or budget decisions.

### Data limitation

In this synthetic dataset, each advertising channel is paired with only one region (Google Ads–North, Meta Ads–South, LinkedIn Ads–East and YouTube Ads–West). Therefore, channel and region effects cannot be separated. Regional comparisons should not be interpreted as independent evidence of regional performance.


## Project deliverables

| Deliverable | File |
|---|---|
| Excel dashboard with KPI summary and charts | [Marketing_Performance_ROAS_Analysis.xlsx](Marketing_Performance_ROAS_Analysis.xlsx) |
| Source dataset (120 records) | [marketing_campaign_performance.csv](data/marketing_campaign_performance.csv) |
| PostgreSQL analysis queries | [analysis_queries.sql](sql/analysis_queries.sql) |
| Full PostgreSQL script with dataset inserts | [run_full_analysis.sql](sql/run_full_analysis.sql) |
| MySQL-compatible execution script | [run_full_analysis_mysql.sql](sql/run_full_analysis_mysql.sql) |
| Dashboard visual preview | [marketing_dashboard_preview.svg](dashboard/marketing_dashboard_preview.svg) |
| Power BI DAX measures and visual plan | [marketing_dashboard_measures.dax](powerbi/marketing_dashboard_measures.dax) |

### Dashboard preview

![Marketing Performance dashboard preview](dashboard/marketing_dashboard_preview.svg)

The Excel dashboard and SQL analysis are the completed, executable project deliverables. The SVG is a static visual preview prepared from the same dataset, and the DAX file provides measures for recreating the report in Power BI.

**Power BI limitation:** A native Power BI `.pbix` file and an authentic Power BI Desktop screenshot are not included. They require opening and saving the report in Power BI Desktop. Do not describe this repository as containing a completed Power BI report.

## How to reproduce the analysis

1. Download the CSV dataset from `data/`.
2. Import it into a PostgreSQL table named `marketing_campaign_performance` with matching column names and types.
3. Run `sql/analysis_queries.sql` to calculate the overall KPIs and compare channel, campaign, month and region performance.
4. Open the Excel workbook to review the dashboard, raw data and KPI summary.
5. Use the DAX measures in `powerbi/` if recreating the report in Power BI Desktop.

**Transparency:** This is a learning project using synthetic data, not professional client work.

## Additional portfolio project

### Project 2 — E-commerce Sales Analysis
A separate GitHub repository with a 500-record synthetic retail dataset, PostgreSQL analysis queries, a reproducible Python/pandas analysis script, headline KPIs and a Power BI dashboard build guide.

- [Open Project 2 GitHub repository](https://github.com/Abhishek-yadav-analytics/ecommerce-sales-analysis)

All Project 2 data is synthetic and intended for learning and portfolio demonstration.

## Project 1 Power BI status
The Excel and SQL deliverables remain available. DAX measures and a static dashboard preview are prepared, but a native Power BI `.pbix` report still requires Power BI Desktop. See [Project 1 completion status](powerbi/PROJECT_1_POWER_BI_COMPLETION_STATUS.md).
