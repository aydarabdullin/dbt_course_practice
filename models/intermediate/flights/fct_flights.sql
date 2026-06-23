{{
    config(
        materialized = 'table',
    )
}}

select
    flight_id,
    flight_no,
    scheduled_departure,
    scheduled_arrival,
    departure_airport,
    arrival_airport,
    status,
    aircraft_code,
    actual_departure,
    actual_arrival,
    current_date      as load_date  -- дата загрузки
from {{ ref('stg_flights__flights') }} as s
{% if is_incremental() %}
    where s.load_date > (
        select coalesce(max(load_date), timestamp '2000-01-01')
        from {{ this }}
    )
{% endif %}