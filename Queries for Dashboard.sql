-- OPPORTUNITY DASHBOARD 
-- KPI QUERIES

-- Expected Amount
SELECT 
    SUM(`Expected Amount`) AS expected_amount
FROM `opportunity`;

-- Active Opportunities
SELECT 
    COUNT(*) AS active_opportunities
FROM `opportunity`
WHERE `Closed` = 'FALSE';

-- Conversion Rate
SELECT 
    (COUNT(CASE WHEN `Won` = 'TRUE' THEN 1 END) 
    / COUNT(*))*100 AS conversion_rate
FROM `opportunity`;

-- Win Rate
SELECT
    (COUNT(CASE WHEN `Won` = 'TRUE' THEN 1 END) /
    COUNT(CASE WHEN `Closed` = 'TRUE' THEN 1 END))*100 AS win_rate
FROM `opportunity`;

-- Loss Rate
SELECT
    (COUNT(CASE WHEN `Closed` = 'TRUE' AND `Won` = 'FALSE' THEN 1 END) /
    COUNT(*))*100 AS loss_rate
FROM `opportunity`;

-- CHART QUERIES

-- Opportunity by Industry
SELECT 
    `Industry`,
    COUNT(*) AS total_opportunities
FROM `opportunity`
GROUP BY `Industry`
ORDER BY total_opportunities DESC;

-- Active vs Total Opportunities over Time
SELECT
    YEAR(STR_TO_DATE(`Created Date`, '%Y-%m-%d')) AS year,
    COUNT(*) AS total_opportunities,
    COUNT(CASE WHEN `Closed` = 'FALSE' THEN 1 END) AS active_opportunities
FROM `opportunity`
GROUP BY year
ORDER BY year;

-- Closed Won vs Total Opportunities over Time
SELECT
    YEAR(STR_TO_DATE(`Created Date`, '%Y-%m-%d')) AS year,
    COUNT(*) AS total_opportunities,
    COUNT(CASE WHEN `Won` = 'TRUE' THEN 1 END) AS won_opportunities
FROM `opportunity`
GROUP BY year
ORDER BY year;

-- Expected vs Forecast Amount over Time
SELECT
    YEAR(STR_TO_DATE(`Created Date`, '%Y-%m-%d')) AS year,
    SUM(`Expected Amount`) AS expected_amount,
    SUM(`Amount`) AS forecast_amount
FROM `opportunity`
GROUP BY year
ORDER BY year;

-- Closed Won vs Total Closed
SELECT
    YEAR(STR_TO_DATE(`Created Date`, '%Y-%m-%d')) AS year,
    COUNT(*) AS total_closed,
    COUNT(CASE WHEN `Won` = 'TRUE' THEN 1 END) AS won_opportunities
FROM `opportunity`
WHERE `Closed` = 'TRUE'
GROUP BY year
ORDER BY year;

-- LEAD DASHBOARD 
-- KPI QUERIES

-- Total Leads
SELECT COUNT(*) AS total_leads
FROM `lead`;

-- Expected Amount from Converted Leads
SELECT
    SUM(o.`Expected Amount`) AS expected_amount_from_converted_leads
FROM `opportunity` o
JOIN `lead` l
  ON o.`Opportunity ID` = l.`Converted Opportunity ID`
WHERE l.`Converted` = 'TRUE';

-- Lead Conversion Rate
SELECT
    (COUNT(CASE WHEN `Converted` = 'TRUE' THEN 1 END) / COUNT(*))*100 AS lead_conversion_rate
FROM `lead`;

-- Converted Accounts
SELECT
    COUNT(DISTINCT `Converted Account ID`) AS converted_accounts
FROM `lead`
WHERE `Converted Account ID` IS NOT NULL;

-- Converted Opportunities
SELECT
    COUNT(DISTINCT `Converted Opportunity ID`) AS converted_opportunities
FROM `lead`
WHERE `Converted Opportunity ID` IS NOT NULL;

-- Lead by Source
SELECT
    `Lead Source`,
    COUNT(*) AS total_leads
FROM `lead`
GROUP BY `Lead Source`
ORDER BY total_leads DESC;

-- Lead by Industry
SELECT
    `Industry`,
    COUNT(*) AS total_leads
FROM `lead`
GROUP BY `Industry`
ORDER BY total_leads DESC;

-- Lead by Status
SELECT
    `Status`,
    COUNT(*) AS total_leads
FROM `lead`
GROUP BY `Status`;
