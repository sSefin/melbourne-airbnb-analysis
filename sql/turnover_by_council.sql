WITH sep25 AS (
    SELECT ID,
    neighbourhood_cleansed
    FROM clean_listings
    WHERE snapshot_date = '2025-09-12'
),
sep26 AS (
    SELECT ID,
    neighbourhood_cleansed
    FROM clean_listings
    WHERE snapshot_date = '2026-09-16'
)
SELECT
CASE  
WHEN sep25.ID IS NULL AND sep26.ID IS NOT NULL THEN 'New Listing'
WHEN sep25.ID IS NOT NULL AND sep26.ID IS NULL THEN 'Removed Listing'
WHEN sep25.ID IS NOT NULL AND sep26.ID IS NOT NULL THEN 'Stayed Listing'
END AS listing_status,
COUNT(*) AS listing_count,
COALESCE(sep26.neighbourhood_cleansed, sep25.neighbourhood_cleansed) AS council
FROM sep25
FULL OUTER JOIN sep26 ON sep25.ID = sep26.ID
GROUP BY listing_status, council
ORDER BY council, listing_status;