## Architecture Recommendation

I would recommend a **Data Lakehouse** architecture for the food delivery startup. 

Here are the 3 main reasons:

1. **Handling Varied Data Types:** The startup collects structured data (payment transactions), semi-structured data (location logs, text reviews), and unstructured data (restaurant menu images). A traditional Data Warehouse cannot easily store images or raw text logs. A Lakehouse has the flexibility of a Data Lake to cheaply store unstructured data in its raw format.
2. **ACID Transactions on Big Data:** Payment transactions require strict reliability and immediate consistency. A standard Data Lake (like basic AWS S3) struggles with updates and deletes. A Data Lakehouse uses modern table formats (like Apache Iceberg or Delta Lake) that bring ACID transaction guarantees directly to the raw files, making payment processing safe.
3. **Unified Analytics Engine:** By using a Lakehouse, data scientists can train machine learning models on the raw images and text reviews, while business analysts can simultaneously run fast BI reports on the payment data using SQL, all from the same single source of truth without needing to maintain both a separate Data Lake and a Data Warehouse.