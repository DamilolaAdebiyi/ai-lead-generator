select
  count(*)                                                        as unique_leads,
  sum(enquiry_count) - count(*)                                   as duplicates_merged,
  count(*) filter (where priority = 'hot')                        as hot_leads,
  round(100.0 * count(*) filter (where scored_by = 'ai') / nullif(count(*), 0), 1) as percent_scored_by_ai,
  round((percentile_cont(0.5) within group (order by extract(epoch from alerted_at - created_at)))::numeric, 1) as median_seconds_to_alert
from leads;
