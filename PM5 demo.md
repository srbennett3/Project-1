# Milestone 5 demo

Show 2 jobs that match our games to outside data, then show 5 charts. The first job adds Steam Deck ratings. The second job adds how many people are playing. For each chart, say if the idea holds.

> **Say:** We have 2 jobs that match our games to outside data, then 5 charts. The first job adds Steam Deck ratings. The second adds how many people are playing. For each chart I will say whether the idea holds.

## Before class

1. Start MySQL. It must be on `localhost` port `3306`, database `NextQuest`. The game tables are already loaded.
2. In MySQL Workbench, open `PM5/sql/create-warehouse-tables.sql` and run it. This makes 2 empty tables, `DWGameCompatibility` and `DWGamePopularity`. Before another demo, follow Reset for a new demo below.
3. Open CloverDX Designer. If `NextQuestPM5` is not in the workspace, use File, Import, Existing Projects into Workspace, and choose the `PM5/NextQuestPM5` folder.
4. Check that these 2 files are in `PM5/NextQuestPM5/data-in`: `steamfps-games.csv` and `ragequit-steam-2026-10.csv`.
5. Open `PM5/report/PM5-NextQuest.pdf`. You will read the charts from it.

Both jobs log in as MySQL user `root` with the password `password`. If the run says `Access denied for user 'root'@'localhost'`, this computer uses a different password. Change the `NextQuest` connection on this computer, then run the job again. Do not commit that password.

## Reset for a new demo

Do this before every demo after the first. Each job inserts rows, and the next run fails if those rows are still there.

1. Leave MySQL running. You do not need to restart it, and you do not need to reload the game tables.
2. In MySQL Workbench, open `PM5/sql/create-warehouse-tables.sql` and run the whole script. It drops `DWGameCompatibility` and `DWGamePopularity`, then creates both tables empty.
3. In CloverDX Designer, run `graph/GameCompatibility.grf`, then `graph/GamePopularity.grf`. Each run replaces its spreadsheet in `data-out`. You do not need to close Designer or import the project again.

If you stopped a run before it finished, do step 2 before you run that graph again. Rows already saved stay in the table, and the next run fails on the primary key.

## Steam Deck job

1. Open `graph/GameCompatibility.grf`.

> **Say:** This first workflow adds Steam Deck ratings to our games. The boxes on the graph are the steps. The text at the bottom is only the log.

2. Press Run.

> **Say:** I will run it now.

3. On the top row, point to each box. The first DatabaseReader reads 34,000 games from NextQuest. The FlatFileReader reads 15,965 rows from `steamfps-games.csv`. The join keeps 4,308 games that are in NextQuest and in the SteamFPS file. The DatabaseWriter saves those games in `DWGameCompatibility`.

> **Say:** These upper boxes extract the data and load the warehouse. The DatabaseReader pulls 34,000 games from NextQuest. The FlatFileReader reads 15,965 rows from the SteamFPS file. The join keeps the 4,308 games that are in both, matched on the Steam app id. The DatabaseWriter saves those games in DWGameCompatibility.

4. On the bottom row, the second DatabaseReader reads those 4,308 games back. The SpreadsheetDataWriter writes them to `data-out/GameCompatibility.xlsx`.

> **Say:** Scroll down. These lower boxes read the warehouse back out. The second DatabaseReader reads those 4,308 games. The SpreadsheetDataWriter writes them to GameCompatibility.xlsx. That file feeds Chart 1 and Chart 2.

5. The run ends with `FINISHED_OK`.

> **Say:** The status is FINISHED_OK, so this workflow finished cleanly.

Open the PDF to Chart 1 and Chart 2.

> **Say:** Chart 1 checks Linux support against Steam Deck Verified. Chart 2 checks Casual games against Action games.
>
> | Chart | Say this |
> |---|---|
> | 1 | Our hypothesis was that games with Linux support would be Steam Deck Verified more often. They were Verified 25% of the time. The others were 17%. The idea holds. |
> | 2 | Our hypothesis was that Casual games would be Steam Deck Verified more often than Action games. Casual games were 18%. Action games were 20%. The idea does not hold. |

## Player count job

1. Open `graph/GamePopularity.grf`.

> **Say:** This second workflow adds how many people are playing each game.

2. Press Run.

> **Say:** I will run this one the same way.

3. On the top row, the DatabaseReader reads 34,000 games. The FlatFileReader reads 1,000 rows from `ragequit-steam-2026-10.csv`. The join keeps 328 games that are in NextQuest and in the RageQuit file. The DatabaseWriter saves them in `DWGamePopularity`.

> **Say:** Same extract and load. The DatabaseReader reads 34,000 games from NextQuest. The FlatFileReader reads 1,000 rows from the RageQuit file. The join keeps the 328 games that are in both. The DatabaseWriter saves them in DWGamePopularity.

4. On the bottom row, the second DatabaseReader reads those 328 games back. The SpreadsheetDataWriter writes them to `data-out/GamePopularity.xlsx`. The spreadsheet box may show a warning and a green check. The file still has 328 rows.

> **Say:** The second DatabaseReader reads those 328 games back. The SpreadsheetDataWriter writes GamePopularity.xlsx. This box may show a warning and a green check together. The file still has 328 rows.

5. The run ends with `FINISHED_OK`.

> **Say:** This run also ends at FINISHED_OK.

Open the PDF to Chart 3, Chart 4, and Chart 5. Each chart uses the median, the middle game, because a few games have far more players than the rest.

> **Say:** These 3 charts use that spreadsheet. Each one uses the median, the middle game, because a few games have far more players than the rest.
>
> | Chart | Say this |
> |---|---|
> | 3 | Our hypothesis was that a higher share of positive reviews would mean more players. Games at 95% and above have a median of 4,086. Games under 70% have 3,284, which is higher than the middle groups. The idea does not hold. |
> | 4 | Our hypothesis was that free games would have more players than paid games. Free games have a median of 3,492 players. Paid games have 2,464. The idea holds for this list. |
> | 5 | Our hypothesis was that older games would have more players than recently released games. Games from 2000 to 2014 have a median of 10,994. Games from 2023 to 2025 have 1,661. The idea holds for this list. |

> **Say, if asked:** The jobs match on the Steam app id, not the game title. The player counts are the top 1,000 Steam games for October 2026, so Charts 3, 4, and 5 are about games that are already popular.
