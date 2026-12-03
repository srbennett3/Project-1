## External Data Source 1: SteamFPS SteamOS Playability Dataset

**Link:** [SteamFPS SteamOS Playability Dataset (GitHub)](https://github.com/xpressmike/steamos-playability-dataset)

**Data file:** `data-in/steamfps-games.csv`

The SteamFPS dataset contains 15,965 games and 33 columns. It provides information about how games run on SteamOS devices such as the Steam Deck and Steam Machine. The main fields relevant to our analysis are:

| Column | Description |
|---|---|
| `appid` | Steam App ID, used to match games in NextQuest |
| `deck_category` | Compatibility rating: verified, playable, unsupported or unknown |
| `deck_provenance` | Source of the rating: derived, community or estimated |

The dataset also includes game titles, release years, genres, ProtonDB ratings, controller support and hardware recommendations.

Our existing Game table records Windows, Mac and Linux support but does not include Steam Deck compatibility. We use the Steam App ID to match games from the two sources. This allows us to compare Steam Deck compatibility by Linux support and genre in Charts 1 and 2. We could also use this information to add a Steam Deck filter to NextQuest's recommendations.

## ETL 1: Game Compatibility

**Workflow:** `graph/GameCompatibility.grf`

The purpose of this workflow is to combine our existing game data with SteamFPS compatibility ratings and store the results in `DWGameCompatibility`. The workflow runs in two phases: loading the warehouse and exporting the results to Excel.

### Phase 0: Extract, transform and load

| Component | Description | Records |
|---|---|---|
| DatabaseReader | Runs `sql/ETL1-extract-game-compatibility.sql` to join Game, GameGenre and Genre using left joins. Groups the results by game and creates the `is_casual` and `is_action` flags using `MAX(CASE WHEN ... THEN 1 ELSE 0 END)`. | 34,000 output |
| FlatFileReader | Reads `${DATAIN_DIR}/steamfps-games.csv` using UTF-8 encoding and the CSV header. | 15,965 output |
| ExtHashJoin | Performs an inner join on `$app_id=$appid`, with NextQuest as the driver and SteamFPS as the slave (duplicates disabled). Keeps `app_id`, `name`, `linux`, `is_casual` and `is_action` from NextQuest, and `deck_category` and `deck_provenance` from SteamFPS. | 4,308 output |
| DatabaseWriter | Inserts the matched records into `DWGameCompatibility`, which uses `app_id` as its primary key. | 4,308 input |

### Phase 1: Export to Excel

| Component | Description | Records |
|---|---|---|
| DatabaseReader | Reads the warehouse using `SELECT * FROM DWGameCompatibility;`. | 4,308 output |
| SpreadsheetDataWriter | Clears Sheet1 and writes the results to `${DATAOUT_DIR}/GameCompatibility.xlsx` for Charts 1 and 2. | 4,308 input |

Both phases finished with status `FINISHED_OK` and no errors.

### Workflow screenshots

![ETL 1 workflow](../screenshots/ETL1-graph.png)

![ETL 1 execution results](../screenshots/ETL1-run-success.png)

![ETL 1 spreadsheet output](../screenshots/ETL1-output.png)

### Results and data quality

The exported spreadsheet contains 4,308 games and seven columns, with no duplicate App IDs or empty cells. The compatibility ratings and their sources match the original SteamFPS file. We found 210 title differences between the two sources; the differences we checked involved trademark symbols. Matching by App ID avoids this problem.

| Steam Deck category | Games |
|---|---:|
| Verified | 813 |
| Playable | 1,466 |
| Unsupported | 513 |
| Unknown | 1,516 |
| Total | 4,308 |

About 13% of our original 34,000 games matched the SteamFPS dataset. Of the matched games, 35% have an unknown compatibility rating, and 4,214 ratings are derived rather than community-reported. Charts 1 and 2 use all matched games when calculating Verified percentages. These percentages may underestimate compatibility if some of the unknown games would qualify as Verified. The results may not represent the full NextQuest database.
