{% set night_bookings = 1 %}

SELECT * FROM {{ref("bronze_bookings")}}
WHERE NIGHTS_BOOKED > {{night_bookings}}




