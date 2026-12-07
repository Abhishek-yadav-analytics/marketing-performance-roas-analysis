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


## Project status
Dataset and starter SQL queries are included. Complete the Excel/Power BI dashboard and add screenshots plus your own evidence-based insights before presenting this as a finished project.

**Transparency:** This is a learning project using synthetic data, not professional client work.

## Key Business Insights

> **Dataset note:** The dataset is synthetic and created for portfolio practice. These findings demonstrate the analysis workflow and do not represent real company performance.

### Overall performance
- The dataset contains **120 daily records** covering **1 January to 30 April 2026**.
- Total advertising spend was **₹6,36,540**, generating **₹52,85,509** in recorded revenue and **2,792 conversions**.
- Overall ROAS was **8.30x**. This means the dataset records ₹8.30 in revenue for every ₹1 of advertising spend.
- Overall click-through rate (CTR) was **2.48%**, and conversion rate (conversions ÷ clicks) was **3.06%**.

### Channel comparison
- **LinkedIn Ads** had the highest ROAS at **10.21x** among the four channels.
- **YouTube Ads** had the lowest ROAS at **6.48x**. In a real campaign, this channel would merit a closer review of targeting, creative, and conversion quality before changing its budget.

### Campaign comparison
- **Brand Awareness** recorded the highest ROAS at **11.84x**.
- **Lead Generation** recorded the lowest ROAS at **6.55x**. This is a useful starting point for investigating campaign-level differences.

### Suggested business actions
1. Review the strongest channel and campaign to understand which audience, offer, and creative factors may be contributing to their results.
2. Investigate the weakest ROAS segments before reallocating budget; compare conversion volume and cost per conversion as well as ROAS.
3. Monitor CTR and conversion rate together. A high CTR does not necessarily mean that clicks are converting efficiently.

*ROAS = revenue ÷ advertising spend. CTR = clicks ÷ impressions. Conversion rate = conversions ÷ clicks. These are descriptive findings from synthetic data, not causal conclusions.*
