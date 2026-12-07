select channel, COUNT(conversions.conversion_type) as total_purchases,
       ROUND(SUM(conversions.revenue),2) as total_revenue
       from conversions
inner join leads on conversions.lead_id=leads.lead_id
inner join campaigns on campaigns.campaign_id=leads.campaign_id
where conversion_type = 'purchase'
group by channel
ORDER BY total_revenue DESC