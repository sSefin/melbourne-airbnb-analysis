CREATE VIEW clean_listings AS
SELECT id,
    NULLIF(price, '')::NUMERIC AS price_quote_price_per_night,
    host_id,
    host_is_superhost = 't' AS host_is_superhost,
    last_scraped::DATE,
    latitude::NUMERIC,
    longitude::NUMERIC,
    neighbourhood_cleansed,
    number_of_reviews::INT,
    review_scores_rating::NUMERIC,
    room_type,
    DATE '2025-09-12' AS snapshot_date
    FROM raw_listings_2025_09
UNION ALL
    SELECT id,
    NULLIF(price, '')::NUMERIC AS price_quote_price_per_night,
    host_id,
    host_is_superhost = 't' AS host_is_superhost,
    last_scraped::DATE,
    latitude::NUMERIC,
    longitude::NUMERIC,
    neighbourhood_cleansed,
    number_of_reviews::INT,
    review_scores_rating::NUMERIC,
    room_type,
    DATE '2025-12-12' AS snapshot_date
    FROM raw_listings_2025_12
UNION ALL
    SELECT id,
    NULLIF(price_quote_price_per_night, '')::NUMERIC AS price_quote_price_per_night,
    host_id,
    host_is_superhost = 't' AS host_is_superhost,
    last_scraped::DATE,
    latitude::NUMERIC,
    longitude::NUMERIC,
    neighbourhood_cleansed,
    number_of_reviews::INT,
    review_scores_rating::NUMERIC,
    room_type,
    DATE '2026-06-16' AS snapshot_date
    FROM raw_listings_2026_06
UNION ALL
    SELECT id,
    NULLIF(price_quote_price_per_night, '')::NUMERIC AS price_quote_price_per_night,
    host_id,
    host_is_superhost = 't' AS host_is_superhost,
    last_scraped::DATE,
    latitude::NUMERIC,
    longitude::NUMERIC,
    neighbourhood_cleansed,
    number_of_reviews::INT,
    review_scores_rating::NUMERIC,
    room_type,
    DATE '2026-09-16' AS snapshot_date
    FROM raw_listings_2026_09;