# PM5 – NextQuest Data Warehousing

## Objective

Combine existing NextQuest game data with external datasets to analyze Steam Deck compatibility and player activity, with the goal of improving game recommendations.

## External Data Sources

| Dataset | Purpose |
|---|---|
| [SteamFPS SteamOS Playability Dataset](https://github.com/xpressmike/steamos-playability-dataset) | Analyze Steam Deck compatibility |
| [RageQuit Steam Charts](https://ragequit.gg/steam-charts/data/) | Analyze player activity and game popularity |

## Setup Instructions

1. Pull the latest changes from the GitHub repository.
2. Ensure the existing NextQuest MySQL database is populated.
3. Run `sql/create-warehouse-tables.sql` to create the warehouse tables. Note that rerunning this script deletes existing warehouse data.
4. Import the `NextQuestPM5` project into CloverDX Designer.
5. Configure the database connection using your local MySQL credentials.
6. Ensure the external CSV files are available in `data-in`.

## ETL 1 – Game Compatibility

**Status:** Pending implementation

- Internal source: NextQuest Game, GameGenre and Genre tables.
- External source: `steamfps-games.csv`
- Extraction query: `sql/ETL1-extract-game-compatibility.sql`
- Warehouse table: `DWGameCompatibility`
- Expected output: `GameCompatibility.xlsx`

Use ETL 2 as a reference when building this workflow.

## ETL 2 – Game Popularity

**Status:** Implemented and successfully executed

- Internal source: NextQuest Game table.
- External source: `ragequit-steam-2026-10.csv`
- Extraction query: `sql/ETL2-extract-game-popularity.sql`
- Warehouse table: `DWGamePopularity`
- Graph: `NextQuestPM5/graph/GamePopularity.grf`
- Output: `NextQuestPM5/data-out/GamePopularity.xlsx`

### Workflow Components

- DatabaseReader: Extracts 34,000 games from NextQuest.
- FlatFileReader: Reads 1,000 records from the external CSV.
- ExtHashJoin: Performs an inner join using Steam App IDs, producing 328 matching records.
- DatabaseWriter: Loads the joined records into the warehouse table.
- DatabaseReader: Retrieves the warehouse records.
- SpreadsheetDataWriter: Exports the 328 records to an Excel spreadsheet.

All three execution phases completed successfully.

## Visualization Hypotheses

Google Sheets will be used to create the following five visualizations.

| Chart | Hypothesis | Source |
|---|---|---|
| 1 | Games with native Linux support have higher Steam Deck Verified rates. | ETL 1 |
| 2 | Casual games have higher Steam Deck Verified rates than Action games. | ETL 1 |
| 3 | Games with higher positive review percentages have higher average concurrent player counts. | ETL 2 |
| 4 | Free games have higher average concurrent player counts than paid games. | ETL 2 |
| 5 | Older games have higher average concurrent player counts than recently released games. | ETL 2 |

Each visualization should include:

- Hypothesis
- Chart
- Results
- Whether the results validate or invalidate the hypothesis
- Significance and recommended action

## Remaining Tasks

- [ ] Implement and test ETL 1.
- [ ] Document ETL 1 and capture workflow screenshots.
- [ ] Verify the ETL 2 spreadsheet output.
- [ ] Create all five visualizations and accompanying analyses.
- [ ] Document both external data sources.
- [ ] Compile the final PM5 PDF report.
- [ ] Prepare the CloverDX ZIP submission, excluding large data files and the report.
- [ ] Ensure all team members are prepared to demonstrate the workflows and visualizations.

## Collaboration

Store workflow screenshots in `screenshots`, visualization exports in `visualizations`, and report materials in `report`.

Pull the latest repository changes before beginning work. Avoid modifying another member's workflow without coordinating with them.