{% set cols = ['NIGHTS_BOOKED', 'BOOKING_AMOUNT', 'CLEANING_FEE'] %}

SELECT
{% for col in cols %}
    {{ col }}{% if not loop.last %},{% endif %}
{% endfor %}
FROM {{ ref("bronze_bookings") }}