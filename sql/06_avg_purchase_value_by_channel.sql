select channel, ROUND(AVG(revenue),0) as avg_purchase_value from leads
inner join campaigns on campaigns.campaign_id=leads.campaign_id
inner join conversions on conversions.lead_id=leads.lead_id
where conversion_type='purchase'
group by channel
order by avg_purchase_value DESC