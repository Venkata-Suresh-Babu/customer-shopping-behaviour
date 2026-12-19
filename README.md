# Customer shopping behaviour

Do subscribers spend more per purchase? Across 3,900 records, the two groups differ by less than forty cents.

[SQL queries](customer_shopping.sql) · [Analysis notebook](EDA%20of%20Customer%20shopping%20behaviour.ipynb) · [Purchase data](customer_shopping_behavior.csv)

| Subscription | Purchases | Total spend | Mean purchase |
| --- | ---: | ---: | ---: |
| Yes | 1,053 | $62,645 | $59.49 |
| No | 2,847 | $170,436 | $59.87 |

The larger group accounts for most of the revenue. Average purchase size is similar, so this comparison alone gives little reason to attribute higher spending to a subscription.

## Working with the queries

Review the notebook for data preparation. In SQL Server, load the prepared records into `customer_shopping` and match the column names used in the script, including `purchase_amount` for the original USD amount. Query 5 compares subscriptions. The surrounding queries cover discounts, shipping, product ratings and previous purchases.
