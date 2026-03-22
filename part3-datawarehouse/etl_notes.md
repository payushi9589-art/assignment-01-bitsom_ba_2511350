## ETL Decisions

### Decision 1 — Standardizing Date Formats
Problem: The raw 'retail_transactions.csv' dataset had inconsistent date formats (e.g., '29/08/2023', '12-12-2023', '2023-02-05'). 
Resolution: I parsed all variations into a standard 'YYYY-MM-DD' SQL DATE format during the transformation phase. I also generated an integer 'date_id' (e.g., 20230829) to use as the primary key for the 'dim_date' table, ensuring efficient indexing.

### Decision 2 — Unifying Category Casing
Problem: The 'category' column had inconsistent casing (e.g., "electronics" vs "Electronics"). If left untouched, the database would treat these as two separate categories during 'GROUP BY' analytics.
Resolution: I applied a transformation function (Title Case) to ensure all categories were standardized (e.g., forcing everything to "Electronics"). 

### Decision 3 — Calculating Total Amount
Problem: The raw transaction file only contained 'units_sold' and 'unit_price', but typical business queries (like Revenue) require the total transaction value. 
Resolution: I pre-calculated a new measure, 'total_amount' (units_sold * unit_price), and inserted it directly into the 'fact_sales' table. Pre-computing this during ETL saves processing time during reporting since analytical queries won't need to do the math every time.