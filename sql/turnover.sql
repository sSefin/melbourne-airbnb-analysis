WITH sep25 AS (
    SELECT ID
    FROM clean_listings
    WHERE snapshot_date = '2025-09-12'
),
sep26 AS (
    SELECT ID
    FROM clean_listings
    WHERE snapshot_date = '2026-09-16'
)
SELECT
CASE  
WHEN sep25.ID IS NULL AND sep26.ID IS NOT NULL THEN 'New Listing'
WHEN sep25.ID IS NOT NULL AND sep26.ID IS NULL THEN 'Removed Listing'
WHEN sep25.ID IS NOT NULL AND sep26.ID IS NOT NULL THEN 'Stayed Listing'
END AS listing_status,
COUNT(*) AS listing_count
FROM sep25
FULL OUTER JOIN sep26 ON sep25.ID = sep26.ID
GROUP BY listing_status;