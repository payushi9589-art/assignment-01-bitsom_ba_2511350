## Anomaly Analysis
1. **Insert Anomaly:** In the file, we cannot add a new sales rep without first having an order, because the system requires an 'order_id' for every row.
2. **Update Anomaly:** If customer Priya Sharma (C002) updates her email, you must find and update every single order row she ever placed. The missing one creates bad data.
3. **Delete Anomaly:** If you delete order "ORD1002", you might accidentally delete the only record of the "Headphones" product, losing it from the system entirely.

## Normalization Justification
Having everything in one table is not simpler. It seems a recipe corruption. If a sales person handles 50 orders, their name, email, and address are duplicated 50 times and is a waste. If they move offices, an engineer must update 50 rows instead of just one. Normalization means seggregating the table is essential to protect data accuracy.