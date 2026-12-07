select channel, SUM(impressions) as total_impressions,
       SUM(clicks) as total_clicks, SUM(spend) as total_spend,
       ROUND((CAST(SUM(clicks) as real)/SUM(impressions))*100.0,2) as CTR,
       Round(cast(sum(spend) as real)/sum(clicks),2) as CPC,
       round(cast(sum(spend) as real)/sum(impressions)*1000.0,2) as CPM
       from daily_spend
inner join campaigns on campaigns.campaign_id=daily_spend.campaign_id
group by channel
order by  CPM desc