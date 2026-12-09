-- AIRBNB WEEK 1 FINAL SQL ANALYSIS

-- 1. Total Listings
SELECT COUNT(*) AS Total_Listings
FROM Listings;

-- 2. Total Reviews
SELECT COUNT(*) AS Total_Reviews
FROM Reviews_Full;

-- 3. Total Cities
SELECT COUNT(DISTINCT city) AS Total_Cities
FROM Listings;

-- 4. Listings by City
SELECT city, COUNT(*) AS Total_Listings
FROM Listings
GROUP BY city
ORDER BY Total_Listings DESC;

-- 5. Room Types
SELECT room_type, COUNT(*) AS Total_Listings
FROM Listings
GROUP BY room_type
ORDER BY Total_Listings DESC;

-- 6. Average Price by City
SELECT city, ROUND(AVG(price), 2) AS Average_Price
FROM Listings
GROUP BY city
ORDER BY Average_Price DESC;

-- 7. Superhost Performance
SELECT
    host_is_superhost,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(review_scores_rating), 2) AS Average_Rating
FROM Listings
GROUP BY host_is_superhost;

-- 8. Review Activity by Year
SELECT
    strftime('%Y', date) AS Review_Year,
    COUNT(*) AS Total_Reviews
FROM Reviews_Full
GROUP BY Review_Year
ORDER BY Review_Year;

-- 9. Average Rating by City
SELECT
    city,
    ROUND(AVG(review_scores_rating), 2) AS Average_Rating
FROM Listings
GROUP BY city
ORDER BY Average_Rating DESC;

-- 10. Host Response and Acceptance Rates
SELECT
    city,
    ROUND(AVG(CAST(REPLACE(host_response_rate, '%', '') AS REAL)), 2) AS Average_Response_Rate,
    ROUND(AVG(CAST(REPLACE(host_acceptance_rate, '%', '') AS REAL)), 2) AS Average_Acceptance_Rate
FROM Listings
GROUP BY city
ORDER BY city;

-- 11. Review Activity by Month
SELECT
    strftime('%m', date) AS Review_Month,
    COUNT(*) AS Total_Reviews
FROM Reviews_Full
GROUP BY Review_Month
ORDER BY Review_Month;

-- 12. Top 10 Most Reviewed Listings
SELECT
    listing_id,
    COUNT(*) AS Total_Reviews
FROM Reviews_Full
GROUP BY listing_id
ORDER BY Total_Reviews DESC
LIMIT 10;

-- 13. Top 10 Most Reviewed Listings with Names and Cities
SELECT
    l.listing_id,
    l.name,
    l.city,
    COUNT(r.review_id) AS Total_Reviews
FROM Listings l
INNER JOIN Reviews_Full r
    ON l.listing_id = r.listing_id
GROUP BY l.listing_id, l.name, l.city
ORDER BY Total_Reviews DESC
LIMIT 10;

-- 14. Duplicate Review IDs
SELECT COUNT(*) AS Duplicate_Review_IDs
FROM (
    SELECT review_id
    FROM Reviews_Full
    GROUP BY review_id
    HAVING COUNT(*) > 1
);

-- 15. Duplicate Listing IDs
SELECT COUNT(*) AS Duplicate_Listing_IDs
FROM (
    SELECT listing_id
    FROM Listings
    GROUP BY listing_id
    HAVING COUNT(*) > 1
);