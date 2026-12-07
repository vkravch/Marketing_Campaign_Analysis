SELECT campaigns.channel,
    COUNT(DISTINCT leads.lead_id) as total_leads,
    COUNT(DISTINCT conversions.lead_id) as purchased_leads,
    ROUND(CAST(COUNT(DISTINCT conversions.lead_id) as REAL) / COUNT(DISTINCT leads.lead_id) * 100, 2) as purchase_conversion_rate
from leads inner join campaigns on leads.campaign_id = campaigns.campaign_id
LEFT JOIN conversions on conversions.lead_id = leads.lead_id and conversions.conversion_type = 'purchase'
GROUP BY campaigns.channel
ORDER BY purchase_conversion_rate DESC