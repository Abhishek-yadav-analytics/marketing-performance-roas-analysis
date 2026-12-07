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
- `data/` — synthetic source dataset
- `sql/` — analysis queries
- `README.md` — project documentation

## Project status
Dataset and starter SQL queries are included. Complete the Excel/Power BI dashboard and add screenshots plus your own evidence-based insights before presenting this as a finished project.

**Transparency:** This is a learning project using synthetic data, not professional client work.
