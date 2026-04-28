# Airbnb Luxury Real Estate Pricing Strategy 🏡📊

**Live Interactive Dashboard:** [View the Dashboard on Tableau Public](https://public.tableau.com/app/profile/taiwo.adigun/viz/AirbnbLuxuryRealEstatePricingStrategyDashboard/AirbnbLuxuryRealEstatePricingStrategy?publish=yes)

## 📌 The Business Problem
A real estate investment firm needed a data-driven pricing strategy to maximise ROI on Airbnb properties. The objective was to analyse a massive dataset of over 279,000 listings to determine the most lucrative property types, locations, and structural capacities for luxury investments.

## 🛠️ The ETL & Engineering Process
Before analyzing the data, I executed an end-to-end ETL (Extract, Load, Transform) pipeline using **MySQL**:
* **Extracted & Loaded:** Bypassed strict row-length server limits to successfully load a jagged 279,713-row CSV into a local relational database.
* **Transformed & Cleaned:** Wrote janitor logic to strip out currency symbols, handle unexpected text shifts, and standardise data types for accurate mathematical aggregations.

## 💡 Key Business Insights
By filtering out statistical anomalies and focusing on proven, scalable markets, the data revealed three core investment pillars:
1. **The 'What' (Property Type):** "Entire Villas" and "Entire houses" are the undisputed cash cows, generating significantly higher nightly rates than standard apartments while maintaining healthy market volume. 
2. **The 'Where' (Location):** High-end districts like Ward 54 and Bang Rak emerged as the safest, highest-earning neighbourhoods globally for these specific properties.
3. **The 'Size' (Capacity):** The optimal property size is 5 to 8 bedrooms, where nightly average rates see a massive, scalable spike in revenue.

## 💻 The SQL Logic
Below are the final queries used to extract the three pricing pillars, utilising `WHERE` filters, `GROUP BY` aggregations, and `HAVING` clauses to protect the sample size.

### 1. Identifying the Most Profitable Property Types
```sql
SELECT 
    property_type, 
    COUNT(property_type) AS total_listing, 
    ROUND(AVG(price)) AS average_price
FROM airbnb_listings
GROUP BY property_type
HAVING total_listing > 100
ORDER BY average_price DESC
LIMIT 10;


### 2. Pinpointing the Highest-Earning Neighbourhoods

SELECT 
    neighbourhood, 
    COUNT(property_type) AS total_listings, 
    ROUND(AVG(price)) AS average_price
FROM airbnb_listings
WHERE property_type = 'Entire villa' OR property_type = 'Entire house'
GROUP BY neighbourhood
HAVING COUNT(property_type) > 10
ORDER BY average_price DESC 
LIMIT 5;


### 3. Determining the Optimal Bedroom Capacity

SELECT 
    bedrooms, 
    COUNT(bedrooms) AS total_listings, 
    ROUND(AVG(price)) AS average_price
FROM airbnb_listings
WHERE property_type = 'Entire villa' OR property_type = 'Entire house'
GROUP BY bedrooms
HAVING COUNT(bedrooms) > 10
ORDER BY average_price DESC
LIMIT 10;
