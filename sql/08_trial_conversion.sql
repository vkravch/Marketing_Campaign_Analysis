
SELECT campaigns.channel,
COUNT(DISTINCT leads.lead_id) AS total_leads,
COUNT(DISTINCT conversions.lead_id) AS trial_leads,
ROUND(CAST(COUNT(DISTINCT conversions.lead_id) AS REAL) / COUNT(DISTINCT leads.lead_id) * 100, 2) AS trial_conversion_rate
FROM leads
INNER JOIN campaigns ON leads.campaign_id = campaigns.campaign_id
LEFT JOIN conversions ON conversions.lead_id = leads.lead_id
AND conversions.conversion_type = 'trial'
GROUP BY campaigns.channel
ORDER BY trial_conversion_rate DESC;
