-- Create Dimension Tables
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    month INT,
    year INT
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    store_city VARCHAR(50)
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- Create Fact Table
CREATE TABLE fact_sales (
    transaction_id VARCHAR(20) PRIMARY KEY,
    date_id INT,
    store_id INT,
    product_id INT,
    customer_id VARCHAR(20),
    units_sold INT,
    total_amount DECIMAL(15,2),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- CLEANED INSERT STATEMENTS
INSERT INTO dim_date VALUES 
(20230829, '2023-08-29', 8, 2023),
(20231212, '2023-12-12', 12, 2023),
(20230205, '2023-02-05', 2, 2023);

INSERT INTO dim_store VALUES 
(1, 'Chennai Anna', 'Chennai'),
(2, 'Delhi South', 'Delhi'),
(3, 'Bangalore MG', 'Bangalore');

INSERT INTO dim_product VALUES 
(101, 'Speaker', 'Electronics'),
(102, 'Tablet', 'Electronics'),
(103, 'Phone', 'Electronics');

INSERT INTO fact_sales VALUES 
('TXN5000', 20230829, 1, 101, 'CUST045', 3, 147788.34),
('TXN5001', 20231212, 1, 102, 'CUST021', 11, 255487.32),
('TXN5002', 20230205, 1, 103, 'CUST019', 20, 974067.80),
('TXN5003', 20230205, 2, 102, 'CUST007', 14, 325165.68),
('TXN5004', 20230829, 3, 101, 'CUST004', 10, 492627.80),
('TXN5005', 20231212, 3, 103, 'CUST027', 12, 584440.68),
('TXN5006', 20230205, 2, 101, 'CUST025', 6, 295576.68),
('TXN5007', 20230829, 1, 102, 'CUST011', 8, 185808.96),
('TXN5008', 20231212, 2, 103, 'CUST015', 5, 243516.95),
('TXN5009', 20230205, 3, 101, 'CUST008', 4, 197051.12);