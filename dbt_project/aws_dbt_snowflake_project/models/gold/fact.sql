{% set congigs =[
{
    "table" : "AIRBNB.GOLD.OBJ",
    "columns": "GOLD_OBJ.TOTAL_AMOUNT, GOLD_OBJ.BEDROOMS, GOLD_OBJ.BATHROOMS, GOLD_OBJ.HOST_ID, GOLD_OBJ.RESPONSE_RATE, GOLD_OBJ.LISTING_ID, GOLD_OBJ.BOOKING_ID",
    "alias": "GOLD_OBJ"
},
{    
    "table" : "AIRBNB.GOLD.DIM_LISTINGS",
    "columns" : "",
    "alias" : "DIM_listings",
    "join_condition" : "GOLD_OBJ.listing_id = DIM_listings.listing_id"
},  
{    
    "table" : "AIRBNB.GOLD.DIM_HOSTS",
    "columns" : "",
    "alias" : "DIM_hosts",
    "join_condition" :  "GOLD_OBJ.host_id = DIM_hosts.host_id"
}   
] %}

SELECT
     {{ congigs[0]['columns'] }}
FROM 
    {% for config in congigs %}
    {% if loop.first %}
      {{config['table']}} AS {{config['alias']}}
    {% else %}
      LEFT JOIN {{config['table']}} AS {{config['alias']}}
      ON {{ config['join_condition']}}
    {% endif %}
    {% endfor %}
