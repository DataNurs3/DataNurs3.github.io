with calls as (
    select * from {{ ref('stg_calls') }}
)

select
    priority_code,
    priority,
    count(*) as total_calls,
    sum(is_on_time) as on_time_calls,
    round(100.0 * sum(is_on_time) / count(*), 2) as on_time_rate_pct,
    round(avg(response_time_min), 2) as avg_response_min
from calls
group by priority_code, priority
order by priority_code
