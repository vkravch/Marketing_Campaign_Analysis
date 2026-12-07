select channel, campaigns.campaign_id, conversion_id, conversions.lead_id, revenue from conversions
inner join leads on leads.lead_id=conversions.lead_id
inner join campaigns on campaigns.campaign_id=leads.campaign_id
where conversion_type = 'purchase'
order by  revenue desc