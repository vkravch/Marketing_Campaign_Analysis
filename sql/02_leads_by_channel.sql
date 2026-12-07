select  campaigns.channel, COUNT(lead_id) as total_leads, AVG(lead_score) as lead_score_avg from leads
inner join campaigns on leads.campaign_id=campaigns.campaign_id
group by channel
order by total_leads DESC
