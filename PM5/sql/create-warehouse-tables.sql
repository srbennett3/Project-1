
USE NextQuest;

DROP TABLE IF EXISTS DWGameCompatibility;
DROP TABLE IF EXISTS DWGamePopularity;

CREATE TABLE DWGameCompatibility (
  app_id INT,
  name VARCHAR(255),
  linux BOOLEAN,
  is_casual BOOLEAN,
  is_action BOOLEAN,
  deck_category VARCHAR(50),
  deck_provenance VARCHAR(50),
  CONSTRAINT pk_DWGameCompatibility_app_id PRIMARY KEY (app_id)
);

CREATE TABLE DWGamePopularity (
  app_id INT,
  name VARCHAR(255),
  positive_ratings INT,
  negative_ratings INT,
  price DECIMAL(10,2),
  release_date DATE,
  month VARCHAR(7),
  avg_players DECIMAL(12,2),
  peak_players INT,
  CONSTRAINT pk_DWGamePopularity_app_id PRIMARY KEY (app_id)
);
