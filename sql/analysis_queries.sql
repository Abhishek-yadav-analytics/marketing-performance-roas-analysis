-- Marketing Performance & ROAS Analysis
-- Import data/marketing_campaign_performance.csv as marketing_campaign_performance.
-- Syntax: PostgreSQL

-- Overall KPIs (use aggregate ratios, not averages of row percentages)
SELECT
  SUM(impressions) AS total_impressions,
  SUM(clicks) AS total_clicks,
  SUM(ad_spend_inr) AS total_spend_inr,
  SUM(conversions) AS total_conversions,
  SUM(revenue_inr) AS total_revenue_inr,
  ROUND(100.0 * SUM(clicks) / NULLIF(SUM(impressions),0),2) AS ctr_pct,
  ROUND(SUM(ad_spend_inr)::numeric / NULLIF(SUM(clicks),0),2) AS cpc_inr,
  ROUND(100.0 * SUM(conversions) / NULLIF(SUM(clicks),0),2) AS conversion_rate_pct,
  ROUND(SUM(ad_spend_inr)::numeric / NULLIF(SUM(conversions),0),2) AS cpa_inr,
  ROUND(SUM(revenue_inr)::numeric / NULLIF(SUM(ad_spend_inr),0),2) AS roas
FROM marketing_campaign_performance;

-- Channel comparison
SELECT channel, SUM(ad_spend_inr) AS spend_inr,
       SUM(revenue_inr) AS revenue_inr, SUM(conversions) AS conversions,
       ROUND(SUM(revenue_inr)::numeric / NULLIF(SUM(ad_spend_inr),0),2) AS roas
FROM marketing_campaign_performance
GROUP BY channel ORDER BY roas DESC;

-- Campaign efficiency
SELECT campaign, SUM(ad_spend_inr) AS spend_inr, SUM(clicks) AS clicks,
       SUM(conversions) AS conversions,
       ROUND(SUM(ad_spend_inr)::numeric / NULLIF(SUM(conversions),0),2) AS cpa_inr,
       ROUND(SUM(revenue_inr)::numeric / NULLIF(SUM(ad_spend_inr),0),2) AS roas
FROM marketing_campaign_performance
GROUP BY campaign ORDER BY roas DESC;

-- Monthly performance
SELECT DATE_TRUNC('month', date)::date AS month,
       SUM(ad_spend_inr) AS spend_inr, SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions
FROM marketing_campaign_performance
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;

-- Regional performance
SELECT region, SUM(revenue_inr) AS revenue_inr,
       SUM(ad_spend_inr) AS spend_inr,
       ROUND(SUM(revenue_inr)::numeric / NULLIF(SUM(ad_spend_inr),0),2) AS roas
FROM marketing_campaign_performance
GROUP BY region ORDER BY revenue_inr DESC;
