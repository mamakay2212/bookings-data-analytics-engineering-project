SELECT *
FROM {{ source('airbnb', 'src_listings') }}
