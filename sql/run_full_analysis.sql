-- Full SQL analysis runner for the 120-row synthetic project dataset.
-- In DB Fiddle: select PostgreSQL, keep the CREATE TABLE statement in Schema SQL,
-- and paste this complete file into Query SQL before clicking Run.
-- The INSERT and analysis queries are intentionally in one script because the
-- online SQL session may reset each time it runs.

-- Load all 120 rows from the synthetic project CSV
INSERT INTO marketing_campaign_performance
(date, channel, campaign, region, impressions, clicks, ad_spend_inr, conversions, revenue_inr)
VALUES
('2026-01-01', 'Google Ads', 'Brand Awareness', 'North', 12000, 216, 1800, 5, 4500),
('2026-01-02', 'Meta Ads', 'Retargeting', 'South', 13873, 347, 2231, 12, 12444),
('2026-01-03', 'LinkedIn Ads', 'Lead Generation', 'East', 15746, 520, 2662, 23, 27002),
('2026-01-04', 'YouTube Ads', 'Seasonal Offer', 'West', 17619, 317, 3093, 6, 7866),
('2026-01-05', 'Google Ads', 'Retargeting', 'North', 19492, 429, 3524, 13, 18824),
('2026-01-06', 'Meta Ads', 'Lead Generation', 'South', 21365, 620, 3955, 18, 28530),
('2026-01-07', 'LinkedIn Ads', 'Seasonal Offer', 'East', 23238, 860, 4386, 28, 48216),
('2026-01-08', 'YouTube Ads', 'Product Launch', 'West', 25111, 377, 4817, 16, 29744),
('2026-01-09', 'Google Ads', 'Lead Generation', 'North', 26984, 513, 5248, 12, 23952),
('2026-01-10', 'Meta Ads', 'Seasonal Offer', 'South', 28857, 750, 5679, 21, 44793),
('2026-01-11', 'LinkedIn Ads', 'Product Launch', 'East', 30730, 1045, 6110, 28, 63560),
('2026-01-12', 'YouTube Ads', 'Brand Awareness', 'West', 32603, 619, 6541, 22, 52954),
('2026-01-13', 'Google Ads', 'Seasonal Offer', 'North', 34476, 793, 6972, 33, 83952),
('2026-01-14', 'Meta Ads', 'Product Launch', 'South', 36349, 1090, 7403, 23, 61663),
('2026-01-15', 'LinkedIn Ads', 'Brand Awareness', 'East', 38222, 1185, 7834, 38, 107084),
('2026-01-16', 'YouTube Ads', 'Retargeting', 'West', 40095, 642, 8265, 16, 47280),
('2026-01-17', 'Google Ads', 'Product Launch', 'North', 41968, 839, 8696, 29, 28768),
('2026-01-18', 'Meta Ads', 'Brand Awareness', 'South', 43841, 1184, 1927, 53, 59837),
('2026-01-19', 'LinkedIn Ads', 'Retargeting', 'East', 45714, 1600, 2358, 30, 37980),
('2026-01-20', 'YouTube Ads', 'Lead Generation', 'West', 47587, 952, 2789, 29, 40687),
('2026-01-21', 'Google Ads', 'Brand Awareness', 'North', 49460, 1187, 3220, 34, 52360),
('2026-01-22', 'Meta Ads', 'Retargeting', 'South', 13333, 320, 3651, 10, 16770),
('2026-01-23', 'LinkedIn Ads', 'Lead Generation', 'East', 15206, 487, 4082, 21, 38094),
('2026-01-24', 'YouTube Ads', 'Seasonal Offer', 'West', 17079, 290, 4513, 7, 13657),
('2026-01-25', 'Google Ads', 'Retargeting', 'North', 18952, 398, 4944, 11, 22968),
('2026-01-26', 'Meta Ads', 'Lead Generation', 'South', 20825, 583, 5375, 16, 35600),
('2026-01-27', 'LinkedIn Ads', 'Seasonal Offer', 'East', 22698, 817, 5806, 29, 68498),
('2026-01-28', 'YouTube Ads', 'Product Launch', 'West', 24571, 516, 6237, 21, 52479),
('2026-01-29', 'Google Ads', 'Lead Generation', 'North', 26444, 476, 6668, 10, 26360),
('2026-01-30', 'Meta Ads', 'Seasonal Offer', 'South', 28317, 708, 7099, 23, 63779),
('2026-01-31', 'LinkedIn Ads', 'Product Launch', 'East', 30190, 996, 7530, 25, 72750),
('2026-02-01', 'YouTube Ads', 'Brand Awareness', 'West', 32063, 577, 7961, 20, 18940),
('2026-02-02', 'Google Ads', 'Seasonal Offer', 'North', 33936, 747, 8392, 34, 36856),
('2026-02-03', 'Meta Ads', 'Product Launch', 'South', 35809, 1038, 8823, 20, 24420),
('2026-02-04', 'LinkedIn Ads', 'Brand Awareness', 'East', 37682, 1394, 2054, 42, 57036),
('2026-02-05', 'YouTube Ads', 'Retargeting', 'West', 39555, 593, 2485, 17, 25415),
('2026-02-06', 'Google Ads', 'Product Launch', 'North', 41428, 787, 2916, 25, 40800),
('2026-02-07', 'Meta Ads', 'Brand Awareness', 'South', 43301, 1126, 3347, 48, 84912),
('2026-02-08', 'LinkedIn Ads', 'Retargeting', 'East', 45174, 1536, 3778, 35, 66710),
('2026-02-09', 'YouTube Ads', 'Lead Generation', 'West', 47047, 894, 4209, 25, 51075),
('2026-02-10', 'Google Ads', 'Brand Awareness', 'North', 48920, 1125, 4640, 30, 65400),
('2026-02-11', 'Meta Ads', 'Retargeting', 'South', 12793, 384, 5071, 14, 32438),
('2026-02-12', 'LinkedIn Ads', 'Lead Generation', 'East', 14666, 455, 5502, 19, 46626),
('2026-02-13', 'YouTube Ads', 'Seasonal Offer', 'West', 16539, 265, 5933, 6, 15546),
('2026-02-14', 'Google Ads', 'Retargeting', 'North', 18412, 368, 6364, 12, 32736),
('2026-02-15', 'Meta Ads', 'Lead Generation', 'South', 20285, 548, 6795, 14, 40110),
('2026-02-16', 'LinkedIn Ads', 'Seasonal Offer', 'East', 22158, 776, 7226, 26, 23452),
('2026-02-17', 'YouTube Ads', 'Product Launch', 'West', 24031, 481, 7657, 22, 22858),
('2026-02-18', 'Google Ads', 'Lead Generation', 'North', 25904, 622, 8088, 12, 14112),
('2026-02-19', 'Meta Ads', 'Seasonal Offer', 'South', 27777, 667, 8519, 20, 26260),
('2026-02-20', 'LinkedIn Ads', 'Product Launch', 'East', 29650, 949, 8950, 28, 40600),
('2026-02-21', 'YouTube Ads', 'Brand Awareness', 'West', 31523, 536, 2181, 17, 26979),
('2026-02-22', 'Google Ads', 'Seasonal Offer', 'North', 33396, 701, 2612, 30, 51720),
('2026-02-23', 'Meta Ads', 'Product Launch', 'South', 35269, 988, 3043, 23, 42803),
('2026-02-24', 'LinkedIn Ads', 'Brand Awareness', 'East', 37142, 1337, 3474, 37, 73926),
('2026-02-25', 'YouTube Ads', 'Retargeting', 'West', 39015, 819, 3905, 22, 46970),
('2026-02-26', 'Google Ads', 'Product Launch', 'North', 40888, 736, 4336, 26, 59072),
('2026-02-27', 'Meta Ads', 'Brand Awareness', 'South', 42761, 1069, 4767, 44, 105996),
('2026-02-28', 'LinkedIn Ads', 'Retargeting', 'East', 44634, 1473, 5198, 31, 78926),
('2026-03-01', 'YouTube Ads', 'Lead Generation', 'West', 46507, 837, 5629, 27, 72441),
('2026-03-02', 'Google Ads', 'Brand Awareness', 'North', 48380, 1064, 6060, 27, 76140),
('2026-03-03', 'Meta Ads', 'Retargeting', 'South', 12253, 355, 6491, 12, 35484),
('2026-03-04', 'LinkedIn Ads', 'Lead Generation', 'East', 14126, 523, 6922, 24, 23856),
('2026-03-05', 'YouTube Ads', 'Seasonal Offer', 'West', 15999, 240, 7353, 5, 5655),
('2026-03-06', 'Google Ads', 'Retargeting', 'North', 17872, 340, 7784, 10, 12680),
('2026-03-07', 'Meta Ads', 'Lead Generation', 'South', 19745, 513, 8215, 15, 21075),
('2026-03-08', 'LinkedIn Ads', 'Seasonal Offer', 'East', 21618, 735, 8646, 24, 37008),
('2026-03-09', 'YouTube Ads', 'Product Launch', 'West', 23491, 446, 1877, 19, 31901),
('2026-03-10', 'Google Ads', 'Lead Generation', 'North', 25364, 583, 2308, 13, 23608),
('2026-03-11', 'Meta Ads', 'Seasonal Offer', 'South', 27237, 817, 2739, 23, 44919),
('2026-03-12', 'LinkedIn Ads', 'Product Launch', 'East', 29110, 902, 3170, 24, 50160),
('2026-03-13', 'YouTube Ads', 'Brand Awareness', 'West', 30983, 496, 3601, 18, 40086),
('2026-03-14', 'Google Ads', 'Seasonal Offer', 'North', 32856, 657, 4032, 27, 63828),
('2026-03-15', 'Meta Ads', 'Product Launch', 'South', 34729, 938, 4463, 20, 50020),
('2026-03-16', 'LinkedIn Ads', 'Brand Awareness', 'East', 36602, 1281, 4894, 41, 108158),
('2026-03-17', 'YouTube Ads', 'Retargeting', 'West', 38475, 770, 5325, 19, 52725),
('2026-03-18', 'Google Ads', 'Product Launch', 'North', 40348, 968, 5756, 33, 96096),
('2026-03-19', 'Meta Ads', 'Brand Awareness', 'South', 42221, 1013, 6187, 46, 43654),
('2026-03-20', 'LinkedIn Ads', 'Retargeting', 'East', 44094, 1411, 6618, 27, 29322),
('2026-03-21', 'YouTube Ads', 'Lead Generation', 'West', 45967, 781, 7049, 23, 28129),
('2026-03-22', 'Google Ads', 'Brand Awareness', 'North', 47840, 1005, 7480, 29, 39440),
('2026-03-23', 'Meta Ads', 'Retargeting', 'South', 49713, 1392, 7911, 45, 67365),
('2026-03-24', 'LinkedIn Ads', 'Lead Generation', 'East', 13586, 489, 8342, 21, 34314),
('2026-03-25', 'YouTube Ads', 'Seasonal Offer', 'West', 15459, 325, 8773, 7, 12397),
('2026-03-26', 'Google Ads', 'Retargeting', 'North', 17332, 312, 2004, 9, 17172),
('2026-03-27', 'Meta Ads', 'Lead Generation', 'South', 19205, 480, 2435, 13, 26585),
('2026-03-28', 'LinkedIn Ads', 'Seasonal Offer', 'East', 21078, 696, 2866, 25, 54550),
('2026-03-29', 'YouTube Ads', 'Product Launch', 'West', 22951, 413, 3297, 17, 39423),
('2026-03-30', 'Google Ads', 'Lead Generation', 'North', 24824, 546, 3728, 11, 27016),
('2026-03-31', 'Meta Ads', 'Seasonal Offer', 'South', 26697, 774, 4159, 25, 64825),
('2026-04-01', 'LinkedIn Ads', 'Product Launch', 'East', 28570, 1057, 4590, 26, 70980),
('2026-04-02', 'YouTube Ads', 'Brand Awareness', 'West', 30443, 457, 5021, 16, 45872),
('2026-04-03', 'Google Ads', 'Seasonal Offer', 'North', 32316, 614, 5452, 28, 25312),
('2026-04-04', 'Meta Ads', 'Product Launch', 'South', 34189, 889, 5883, 17, 17697),
('2026-04-05', 'LinkedIn Ads', 'Brand Awareness', 'East', 36062, 1226, 6314, 37, 43586),
('2026-04-06', 'YouTube Ads', 'Retargeting', 'West', 37935, 721, 6745, 21, 27615),
('2026-04-07', 'Google Ads', 'Product Launch', 'North', 39808, 916, 7176, 29, 42108),
('2026-04-08', 'Meta Ads', 'Brand Awareness', 'South', 41681, 1250, 7607, 54, 85806),
('2026-04-09', 'LinkedIn Ads', 'Retargeting', 'East', 43554, 1350, 8038, 31, 53506),
('2026-04-10', 'YouTube Ads', 'Lead Generation', 'West', 45427, 727, 8469, 20, 37260),
('2026-04-11', 'Google Ads', 'Brand Awareness', 'North', 47300, 946, 8900, 26, 52000),
('2026-04-12', 'Meta Ads', 'Retargeting', 'South', 49173, 1328, 2131, 48, 102576),
('2026-04-13', 'LinkedIn Ads', 'Lead Generation', 'East', 13046, 457, 2562, 19, 43206),
('2026-04-14', 'YouTube Ads', 'Seasonal Offer', 'West', 14919, 298, 2993, 6, 14466),
('2026-04-15', 'Google Ads', 'Retargeting', 'North', 16792, 403, 3424, 13, 33124),
('2026-04-16', 'Meta Ads', 'Lead Generation', 'South', 18665, 448, 3855, 11, 29535),
('2026-04-17', 'LinkedIn Ads', 'Seasonal Offer', 'East', 20538, 657, 4286, 22, 62084),
('2026-04-18', 'YouTube Ads', 'Product Launch', 'West', 22411, 381, 4717, 17, 50303),
('2026-04-19', 'Google Ads', 'Lead Generation', 'North', 24284, 510, 5148, 10, 9960),
('2026-04-20', 'Meta Ads', 'Seasonal Offer', 'South', 26157, 732, 5579, 22, 24926),
('2026-04-21', 'LinkedIn Ads', 'Product Launch', 'East', 28030, 1009, 6010, 29, 36830),
('2026-04-22', 'YouTube Ads', 'Brand Awareness', 'West', 29903, 628, 6441, 20, 28140),
('2026-04-23', 'Google Ads', 'Seasonal Offer', 'North', 31776, 572, 6872, 25, 38600),
('2026-04-24', 'Meta Ads', 'Product Launch', 'South', 33649, 841, 7303, 19, 31939),
('2026-04-25', 'LinkedIn Ads', 'Brand Awareness', 'East', 35522, 1172, 7734, 33, 59994),
('2026-04-26', 'YouTube Ads', 'Retargeting', 'West', 37395, 673, 8165, 18, 35190),
('2026-04-27', 'Google Ads', 'Product Launch', 'North', 39268, 864, 8596, 31, 64852),
('2026-04-28', 'Meta Ads', 'Brand Awareness', 'South', 41141, 1193, 1827, 49, 109221),
('2026-04-29', 'LinkedIn Ads', 'Retargeting', 'East', 43014, 1592, 2258, 33, 78078),
('2026-04-30', 'YouTube Ads', 'Lead Generation', 'West', 44887, 673, 2689, 22, 55066);

-- 1. Overall KPIs
SELECT
  COUNT(*) AS total_records,
  SUM(impressions) AS total_impressions,
  SUM(clicks) AS total_clicks,
  SUM(ad_spend_inr) AS total_spend_inr,
  SUM(conversions) AS total_conversions,
  SUM(revenue_inr) AS total_revenue_inr,
  ROUND(100.0 * SUM(clicks) / NULLIF(SUM(impressions), 0), 2) AS ctr_pct,
  ROUND(SUM(ad_spend_inr) / NULLIF(SUM(clicks), 0), 2) AS cpc_inr,
  ROUND(100.0 * SUM(conversions) / NULLIF(SUM(clicks), 0), 2) AS conversion_rate_pct,
  ROUND(SUM(ad_spend_inr) / NULLIF(SUM(conversions), 0), 2) AS cpa_inr,
  ROUND(SUM(revenue_inr) / NULLIF(SUM(ad_spend_inr), 0), 2) AS roas
FROM marketing_campaign_performance;

-- 2. Channel performance
SELECT channel,
       SUM(ad_spend_inr) AS spend_inr,
       SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions,
       ROUND(SUM(revenue_inr) / NULLIF(SUM(ad_spend_inr), 0), 2) AS roas,
       ROUND(SUM(ad_spend_inr) / NULLIF(SUM(conversions), 0), 2) AS cpa_inr
FROM marketing_campaign_performance
GROUP BY channel
ORDER BY roas DESC;

-- 3. Campaign performance
SELECT campaign,
       SUM(ad_spend_inr) AS spend_inr,
       SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions,
       ROUND(SUM(revenue_inr) / NULLIF(SUM(ad_spend_inr), 0), 2) AS roas,
       ROUND(SUM(ad_spend_inr) / NULLIF(SUM(conversions), 0), 2) AS cpa_inr
FROM marketing_campaign_performance
GROUP BY campaign
ORDER BY roas DESC;

-- 4. Monthly performance
SELECT DATE_TRUNC('month', date)::date AS month,
       SUM(ad_spend_inr) AS spend_inr,
       SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions,
       ROUND(SUM(revenue_inr) / NULLIF(SUM(ad_spend_inr), 0), 2) AS roas
FROM marketing_campaign_performance
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;

-- 5. Regional performance (interpret with the README limitation)
SELECT region,
       SUM(ad_spend_inr) AS spend_inr,
       SUM(revenue_inr) AS revenue_inr,
       SUM(conversions) AS conversions,
       ROUND(SUM(revenue_inr) / NULLIF(SUM(ad_spend_inr), 0), 2) AS roas
FROM marketing_campaign_performance
GROUP BY region
ORDER BY revenue_inr DESC;
