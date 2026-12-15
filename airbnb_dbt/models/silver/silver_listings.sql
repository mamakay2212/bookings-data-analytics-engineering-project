{{ config(
    materialized='incremental',
    unique_key='listing_id'
    ) 
}}

SELECT 
    listing_id,
    host_id,
    property_type,
    room_type,
    city,
    {{ trimmer('country') }} AS country,
    accommodates,
    bathrooms,
    bedrooms,
    price_per_night,
    {{ tag('price_per_night') }} AS price_tag,
    created_at
FROM {{ ref("bronze_listings") }}

