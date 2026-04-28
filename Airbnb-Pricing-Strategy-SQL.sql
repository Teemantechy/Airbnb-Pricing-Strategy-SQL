##property_type Total_Listings (The count of how many times that property type appears in the database).
SELECT 
    property_type, COUNT(property_type) total_listing, ROUND(AVG(price)) average_price
FROM
    airbnb_listings
GROUP BY property_type
HAVING total_listing >100
ORDER BY average_price DESC
LIMIT 10;

## _Neighborhood_Pricing
SELECT 
    neighbourhood, 
    COUNT(property_type) AS total_listings, 
    ROUND(AVG(price)) AS average_price
FROM airbnb_listings
WHERE property_type = "Entire Villa" or property_type = "Entire house"
GROUP BY neighbourhood
HAVING COUNT(property_type) > 10
ORDER BY ROUND(AVG(price)) DESC 
LIMIT 5;

## 3_Bedroom_Capacity_Pricing.csv.
SELECT 
    bedrooms, 
    COUNT(bedrooms) AS total_listings, 
    ROUND(AVG(price)) AS average_price
FROM airbnb_listings
WHERE property_type = 'Entire villa' OR property_type = 'Entire house'
GROUP BY bedrooms
HAVING COUNT(bedrooms) > 10
ORDER BY ROUND(AVG(price)) DESC
LIMIT 10;