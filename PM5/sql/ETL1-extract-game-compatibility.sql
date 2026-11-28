SELECT Game.app_id, Game.name, Game.linux,
  MAX(CASE WHEN Genre.name = 'Casual' THEN 1 ELSE 0 END) AS is_casual,
  MAX(CASE WHEN Genre.name = 'Action' THEN 1 ELSE 0 END) AS is_action
FROM Game
LEFT OUTER JOIN GameGenre ON Game.app_id = GameGenre.app_id
LEFT OUTER JOIN Genre ON GameGenre.genre_id = Genre.genre_id
GROUP BY Game.app_id, Game.name, Game.linux;

# Verify Data Warehouse
SELECT COUNT(*)
FROM DWGameCompatibility;

SELECT deck_category, COUNT(*) AS CNT
FROM DWGameCompatibility
GROUP BY deck_category;