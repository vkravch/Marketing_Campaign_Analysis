
SELECT campaigns.campaign_id, campaigns.channel,
COUNT(DISTINCT leads.lead_id) as total_leads from leads
inner join campaigns on leads.campaign_id = campaigns.campaign_id
GROUP BY campaigns.campaign_id, campaigns.channel
ORDER BY total_leads desc
LIMIT 10
