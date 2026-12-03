## Chart 3: Positive Review Percentage vs. Current Player Activity

### Hypothesis

We expect games with a higher positive review percentage to have more concurrent players, since more of the reviews recommend the game.

### Chart

![Chart 3: Median average concurrent players by positive review percentage](../visualizations/ETL2_Hypothesis3.png)

We used `visualizations/ETL2_Hypothesis3.xlsx` to divide `positive_ratings` by the sum of `positive_ratings` and `negative_ratings`, then group the games into 4 bands and calculate the mean and median of `avg_players` for each group. We chose the median for the chart because a few very popular games can have a large effect on the mean. 41 of the 328 matched games have no positive or negative ratings, so the chart uses the other 287.

| Positive Review Percentage | Games | Mean Players | Median Players |
|---|---:|---:|---:|
| Under 70% | 25 | 29,227 | 3,284 |
| 70–84% | 74 | 17,134 | 2,516 |
| 85–94% | 125 | 14,657 | 2,293 |
| 95% and above | 63 | 10,268 | 4,086 |

### Results

The median is 4,086 for games at 95% and above, and 3,284 for games under 70%. Both are higher than 2,516 for 70–84% and 2,293 for 85–94%. The mean falls from 29,227 in the lowest band to 10,268 in the highest band.

The results do not support our hypothesis for the games in this dataset. RageQuit's October 2026 file is the top 1,000 games, so games with few players may be missing.

### Significance and Recommended Action

A higher positive percentage is not a larger player count. NextQuest could show the rating next to the current player count and rank by the player count.

## Chart 4: Free vs. Paid Games and Current Player Activity

### Hypothesis

We expect free games to have more concurrent players than paid games, since a price of zero lets more people join.

### Chart

![Chart 4: Median average concurrent players for free and paid games](../visualizations/ETL2_Hypothesis4.png)

We used `visualizations/ETL2_Hypothesis4.xlsx` to group the warehouse data by price and calculate the mean and median of `avg_players` for each group. A game is free when `price` is 0 and paid when `price` is greater than 0. We chose the median for the chart because a few very popular games can have a large effect on the mean. All 328 matched games have a price and an average player count.

| Price Group | Games | Mean Players | Median Players |
|---|---:|---:|---:|
| Free | 63 | 42,480 | 3,492 |
| Paid | 265 | 7,731 | 2,464 |

### Results

The chart shows that free games have a higher median player count than paid games. Free games have a median of 3,492 concurrent players, compared with 2,464 for paid games. The free group has about 1.4 times the median player count of the paid group. The mean gap is larger, 42,480 compared with 7,731, because a few free games have very high player counts.

The results support our hypothesis for the games in this dataset. RageQuit's October 2026 file is the top 1,000 games, so free games that are no longer popular may be missing.

### Significance and Recommended Action

Price and player count are separate. NextQuest could offer a free-game filter and rank the matching games by current player activity.
