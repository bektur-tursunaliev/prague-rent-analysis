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
