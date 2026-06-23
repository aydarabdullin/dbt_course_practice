{{
  config(
    materialized = 'table',
    )
}}

select
    ticket_no,
    flight_id,
    fare_conditions,
    amount,
    current_date      as load_date  -- дата загрузки
from
    {{ ref('stg_flights__ticket_flights') }}
{% if is_incremental() %}
    where s.load_date > (
        select coalesce(max(load_date), timestamp '2000-01-01')
        from {{ this }}
    )
{% endif %}