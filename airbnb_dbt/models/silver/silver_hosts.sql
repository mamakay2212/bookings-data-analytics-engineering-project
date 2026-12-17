{{ 
    config(
        materialized='incremental',
        unique_key='host_id'
    )
}}

SELECT 
    host_id,
    REPLACE(host_name, ' ', '_') AS host_name,
    host_since,
    is_superhost,
    response_rate,
    CASE WHEN response_rate > 95 THEN 'Excellent'
         WHEN response_rate > 85 THEN 'Very Good'
         WHEN response_rate > 70 THEN 'Good'
         WHEN response_rate > 60 THEN 'Average'
         ELSE 'Poor'
    END AS response_rating,
    date_diff(current_date(), host_since, year) AS host_tenure_years,
    created_at
FROM {{ ref("bronze_hosts")}}
