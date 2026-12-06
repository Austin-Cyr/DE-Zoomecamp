{{
    config(
        materialized='table'
    )
}}

with green_tripdata2 as (
    select *,
        'Green' as service_type
    from {{ ref('stg_green_tripdata2') }}
),

yellow_tripdata as (
    select *, 
        'Yellow' as service_type
    from {{ ref('stg_yellow_tripdata') }}
),

trips_unioned as (
    select *     from green_tripdata2
    union all
    select *     from yellow_tripdata
),

dim_zones as (
    select * from {{ ref('dim_zones') }}
    where borough != 'Unknown'
)

select 

trips_unioned.*,
pickup_zone.borough as pickup_borough,
pickup_zone.zone as pickup_zone,
dropoff_zone.borough as dropoff_borough,
dropoff_zone.zone as dropoff_zone

from trips_unioned
inner join dim_zones as pickup_zone
on trips_unioned.pickup_location_id = pickup_zone.location_id
inner join dim_zones as dropoff_zone
on trips_unioned.dropoff_location_id = dropoff_zone.location_id

limit 1000