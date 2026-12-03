## External Data Source 2: RageQuit Steam Charts

**Link:** [RageQuit.gg Steam Charts data downloads](https://ragequit.gg/steam-charts/data/)

**Data file:** `data-in/ragequit-steam-2026-10.csv`

RageQuit collects concurrent player counts from the Steam Web API. We use the October 2026 dataset because earlier monthly files do not include average player counts. The file contains the top 1,000 Steam games ranked by peak concurrent players during that month.

| Column | Description |
|---|---|
| `rank` | Monthly ranking based on peak concurrent players |
| `appid` | Steam App ID |
| `name` | Game title |
| `month` | Month covered by the data |
| `avg_players` | Average concurrent players during the month |
| `peak_players` | Highest concurrent player count during the month |
| `source` | Data collector (RageQuit) |

One row has a missing average player count. The highest-ranked game is Counter-Strike 2, with 1,403,865 peak concurrent players.

NextQuest already contains game prices, ratings and release dates, but it does not track how many people currently play each game. In ETL 2 (`graph/GamePopularity.grf`), we join the RageQuit dataset with our Game table using Steam App IDs. The 328 matched games are stored in `DWGamePopularity`. We use this data in Charts 3–5 to study how game characteristics relate to player activity.

Source: [RageQuit.gg (ragequit.gg/steam-charts)](https://ragequit.gg/steam-charts). The data can be used with attribution and a link to the source.

## Chart 5: Release Age vs. Current Player Activity

### Hypothesis

We expect older games that are still popular to have more concurrent players than recently released games, since they have had more time to build a player community.

### Chart

![Chart 5: Median average concurrent players by release period](../visualizations/ETL2_Hypothesis5.png)

We used `visualizations/ETL2_Hypothesis5.xlsx` to group the warehouse data by release year and calculate the mean and median of `avg_players` for each group. We chose the median for the chart because a few very popular games can have a large effect on the mean.

| Release Period | Games | Mean Players | Median Players |
|---|---:|---:|---:|
| 2000–2014 | 30 | 65,533 | 10,994 |
| 2015–2019 | 86 | 15,846 | 4,472 |
| 2020–2022 | 105 | 7,706 | 2,299 |
| 2023–2025 | 107 | 5,488 | 1,661 |

### Results

The chart shows that the median player count decreases across each newer release period. Games released between 2000 and 2014 have a median of 10,994 concurrent players, compared with 1,661 for games released between 2023 and 2025. The oldest group has about 6.6 times the median player count of the newest group. However, 212 of the 328 matched games were released in 2020 or later.

The results support our hypothesis for the games in this dataset. Since RageQuit only includes the top 1,000 games for October 2026, older games that are no longer popular may be excluded. We cannot conclude that older games generally attract more players or that their communities remain stable over time based on one month of data.

### Significance and Recommended Action

Release date alone does not tell users whether a game still has an active community. NextQuest could rank older games with high player activity higher in its recommendations, helping users find games that are still actively played.

---

## Charts 1 and 2: Data Verification (Supplementary Notes)

We checked the existing Chart 1 and Chart 2 results against `data-out/GameCompatibility.xlsx`. The numbers agree with the reports in `visualizations/ETL1_Hypothesis1.docx` and `visualizations/ETL1_Hypothesis2.docx`.

| Chart | Group | Games | Verified | Rate | Conclusion |
|---|---|---:|---:|---:|---|
| 1 | Linux supported | 835 | 210 | 25% | Validated |
| 1 | Linux not supported | 3,473 | 603 | 17% | |
| 2 | Casual | 1,211 | 220 | 18% | Invalidated |
| 2 | Action | 2,007 | 409 | 20% | |

The percentages include games with unknown compatibility ratings. These are verification notes for the existing charts, not replacements for their full write-ups.
