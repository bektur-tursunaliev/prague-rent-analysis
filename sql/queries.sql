-- Cheapest districts for a 2+kk flat
SELECT district, median_rent_czk
FROM rent
WHERE layout = '2+kk'
ORDER BY median_rent_czk ASC;

-- Average rent by district across layouts
SELECT district, AVG(median_rent_czk) AS avg_rent_czk
FROM rent
GROUP BY district
ORDER BY avg_rent_czk ASC;
-- (GROUP BY groups rows by district, then AVG calculates the average rent for each group)

-- Cheapest districts by price per square metre
SELECT DISTINCT district, rent_per_m2_czk
FROM rent
ORDER BY rent_per_m2_czk ASC;

-- Average rent by layout across districts
SELECT layout, ROUND(AVG(median_rent_czk), 0) AS avg_rent_czk
FROM rent
GROUP BY layout
ORDER BY avg_rent_czk ASC;

-- Districts where a 2+kk is cheaper than the Prague average for 2+kk
SELECT district, median_rent_czk
FROM rent
WHERE layout = '2+kk'
  AND median_rent_czk < (
      SELECT AVG(median_rent_czk)
      FROM rent
      WHERE layout = '2+kk'
  )
ORDER BY median_rent_czk ASC;

-- Price category of each district for a 2+kk flat (CASE WHEN)
SELECT
    district,
    median_rent_czk,
    CASE
        WHEN median_rent_czk < 24000 THEN 'budget'
        WHEN median_rent_czk <= 28000 THEN 'mid-range'
        ELSE 'premium'
    END AS price_category
FROM rent
WHERE layout = '2+kk'
ORDER BY median_rent_czk ASC;

-- Number of districts in each 2+kk price category (COUNT with CASE WHEN)
SELECT
    CASE
        WHEN median_rent_czk < 24000 THEN 'budget'
        WHEN median_rent_czk <= 28000 THEN 'mid-range'
        ELSE 'premium'
    END AS price_category,
    COUNT(*) AS district_count
FROM rent
WHERE layout = '2+kk'
GROUP BY price_category
ORDER BY MIN(median_rent_czk) ASC;
