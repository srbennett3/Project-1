SELECT app_id, name, positive_ratings, negative_ratings,
  price, release_date
FROM Game;

# Verify Data Warehouse
SELECT COUNT(*)
FROM DWGamePopularity;