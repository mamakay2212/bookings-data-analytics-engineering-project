SELECT *
FROM {{ source('airbnb', 'src_bookings') }}