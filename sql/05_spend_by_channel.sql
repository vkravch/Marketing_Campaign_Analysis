select campaigns.channel, SUM(spend) as total_spend from daily_spend
inner join campaigns on daily_spend.campaign_id=campaigns.campaign_id
group by channel
order by total_spend DESC