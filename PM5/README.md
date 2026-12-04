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

**Status:** Implemented and successfully executed

- Internal source: NextQuest Game, GameGenre and Genre tables.
- External source: `steamfps-games.csv`
- Extraction query: `sql/ETL1-extract-game-compatibility.sql`
- Warehouse table: `DWGameCompatibility`
- Graph: `NextQuestPM5/graph/GameCompatibility.grf`
- Output: `NextQuestPM5/data-out/GameCompatibility.xlsx`

### Workflow Components

- DatabaseReader: Runs the extraction query and returns 34,000 games.
- FlatFileReader: Reads 15,965 rows from `steamfps-games.csv`.
- ExtHashJoin: Performs an inner join on Steam App ID, producing 4,308 matching records.
- DatabaseWriter: Loads the joined records into `DWGameCompatibility`.
- DatabaseReader: Retrieves the warehouse records.
- SpreadsheetDataWriter: Exports the 4,308 records to `GameCompatibility.xlsx`.

Both phases finished with status FINISHED_OK.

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

The five charts are in `visualizations`. Each write-up is in `report/PM5-NextQuest.pdf`.

| Chart | Hypothesis | Source | Result | Files |
|---|---|---|---|---|
| 1 | Games with native Linux support have higher Steam Deck Verified rates. | ETL 1 | Holds. Linux-supported games were Verified 25% of the time, compared with 17% for the others. | `visualizations/ETL1_Hypothesis1.docx` |
| 2 | Casual games have higher Steam Deck Verified rates than Action games. | ETL 1 | Does not hold. Casual games were Verified 18% of the time. Action games were 20%. | `visualizations/ETL1_Hypothesis2.docx` |
| 3 | Games with higher positive review percentages have higher average concurrent player counts. | ETL 2 | Does not hold. A higher positive percentage is not a higher median player count. | `visualizations/ETL2_Hypothesis3.xlsx`, `ETL2_Hypothesis3.png` |
| 4 | Free games have higher average concurrent player counts than paid games. | ETL 2 | Holds for this dataset. Free games have a higher median player count than paid games. | `visualizations/ETL2_Hypothesis4.xlsx`, `ETL2_Hypothesis4.png` |
| 5 | Older games have higher average concurrent player counts than recently released games. | ETL 2 | Holds for this dataset. Older release periods have a higher median player count. | `visualizations/ETL2_Hypothesis5.xlsx`, `ETL2_Hypothesis5.png` |

Each chart in the PDF includes the hypothesis, the chart, the results, whether the results support the hypothesis, and a recommended action.

## Report

The submission report is `report/PM5-NextQuest.pdf`. The shared demo steps are in `PM5 demo.md` at the repository root.

## Remaining Tasks

- [x] Implement and test ETL 1.
- [x] Document ETL 1 and capture workflow screenshots.
- [x] Verify the ETL 2 spreadsheet output.
- [x] Create all five visualizations and accompanying analyses.
- [x] Document both external data sources.
- [x] Compile the final PM5 PDF report.
- [ ] Prepare the CloverDX ZIP of `NextQuestPM5`. Exclude `data-in/steamfps-games.csv` and exclude the PDF. Do not use a .rar file.
- [ ] Have each team member run through `PM5 demo.md` before the presentation.

## Collaboration

Store workflow screenshots in `screenshots`, visualization exports in `visualizations`, and report materials in `report`.

Pull the latest repository changes before beginning work. Avoid modifying another member's workflow without coordinating with them.