-- Cheapest districts for a 2+kk flat
SELECT district, median_rent_czk
FROM rent
WHERE layout = "2+kk"
ORDER BY median_rent_czk ASC;
