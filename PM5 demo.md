# Milestone 5 demo

Show 2 jobs that match our games to outside data, then show 5 charts. The first job adds Steam Deck ratings. The second job adds how many people are playing. For each chart, say if the idea holds.

## Before class

1. Start MySQL. It must be on `localhost` port `3306`, database `NextQuest`. The game tables are already loaded.
2. In MySQL Workbench, open `PM5/sql/create-warehouse-tables.sql` and run it. This makes 2 empty tables, `DWGameCompatibility` and `DWGamePopularity`. Run it again before a second demo. The jobs add rows, and a second run fails if the old rows are still there.
3. Open CloverDX Designer. If `NextQuestPM5` is not in the workspace, use File, Import, Existing Projects into Workspace, and choose the `PM5/NextQuestPM5` folder.
4. Check that these 2 files are in `PM5/NextQuestPM5/data-in`: `steamfps-games.csv` and `ragequit-steam-2026-10.csv`.
5. Open `PM5/report/PM5-NextQuest.pdf`. You will read the charts from it.

Both jobs log in as MySQL user `root` with the password `password`. If the run says `Access denied for user 'root'@'localhost'`, this computer uses a different password. Change the `NextQuest` connection on this computer, then run the job again. Do not commit that password.

## Steam Deck job

1. Open `graph/GameCompatibility.grf`.
2. Press Run.
3. On the top row, point to each box. The first DatabaseReader reads 34,000 games from NextQuest. The FlatFileReader reads 15,965 rows from `steamfps-games.csv`. The join keeps 4,308 games that are in NextQuest and in the SteamFPS file. The DatabaseWriter saves those games in `DWGameCompatibility`.
4. On the bottom row, the second DatabaseReader reads those 4,308 games back. The SpreadsheetDataWriter writes them to `data-out/GameCompatibility.xlsx`.
5. The run ends with `FINISHED_OK`.

Open the PDF to Chart 1 and Chart 2.

| Chart | Say this |
|---|---|
| 1 | Games with Linux support were Steam Deck Verified 25% of the time. The others were 17%. The idea holds. |
| 2 | Casual games were 18%. Action games were 20%. We expected Casual to be higher. The idea does not hold. |

## Player count job

1. Open `graph/GamePopularity.grf`.
2. Press Run.
3. On the top row, the DatabaseReader reads 34,000 games. The FlatFileReader reads 1,000 rows from `ragequit-steam-2026-10.csv`. The join keeps 328 games that are in NextQuest and in the RageQuit file. The DatabaseWriter saves them in `DWGamePopularity`.
4. On the bottom row, the second DatabaseReader reads those 328 games back. The SpreadsheetDataWriter writes them to `data-out/GamePopularity.xlsx`. The spreadsheet box may show a warning and a green check. The file still has 328 rows.
5. The run ends with `FINISHED_OK`.

Open the PDF to Chart 3, Chart 4, and Chart 5. Each chart uses the median, the middle game, because a few games have far more players than the rest.

| Chart | Say this |
|---|---|
| 3 | A higher share of positive reviews does not mean more players. Games at 95% and above have a median of 4,086. Games under 70% have 3,284, which is higher than the middle groups. The idea does not hold. |
| 4 | Free games have a median of 3,492 players. Paid games have 2,464. The idea holds for this list. |
| 5 | Older games have more players. Games from 2000 to 2014 have a median of 10,994. Games from 2023 to 2025 have 1,661. The idea holds for this list. |

If asked: the jobs match on the Steam app id, not the game title. The player counts are the top 1,000 Steam games for October 2026, so Charts 3, 4, and 5 are about games that are already popular.
