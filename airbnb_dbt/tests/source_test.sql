
SELECT 1
FROM {{ source('airbnb', 'src_bookings') }}
WHERE booking_amount < 200