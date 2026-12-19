SELECT 
neighbourhood_cleansed AS council,
Snapshot_date AS snapshot_date,
COUNT(*) AS total_listings
FROM clean_listings
GROUP BY snapshot_date, neighbourhood_cleansed
ORDER BY neighbourhood_cleansed, snapshot_date DESC;