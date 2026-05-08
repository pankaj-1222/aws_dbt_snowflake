WITH listings AS
    (
        SELECT 
           LISTING_ID,
           PROPERTY_TYPE,
           CITY,
           COUNTRY,
           PRICE_PER_NIGHT,
           PRICE_PER_NIGHT_TAG,
           LISTING_CREATED_AT
        FROM 
            {{ref("obj")}}
    )  
    SELECT * FROM listings  