with source as (
    select * from {{ ref('ambulance_response_times') }}
),

renamed as (
    select
        "Call ID" as call_id,
        cast("Date" as date) as call_date,
        cast("Hour" as integer) as call_hour,
        "Zone" as city,
        "Service" as service,
        "Transport Mode" as transport_mode,
        "Priority" as priority,
        case
            when "Priority" like 'P1%' then 'P1'
            when "Priority" like 'P2%' then 'P2'
            else 'P3'
        end as priority_code,
        "Call Type" as call_type,
        cast("Distance Miles" as double) as distance_miles,
        cast("Dispatch Delay Min" as double) as dispatch_delay_min,
        cast("Travel Time Min" as double) as travel_time_min,
        cast("Response Time Min" as double) as response_time_min,
        cast("Target Min" as integer) as target_min,
        case when "On Time" = 'Yes' then 1 else 0 end as is_on_time,
        "Unit" as unit,
        "Outcome" as outcome
    from source
)

select * from renamed
