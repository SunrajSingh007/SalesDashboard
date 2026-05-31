-- Create the database
DROP DATABASE IF EXISTS sales_db;
CREATE DATABASE sales_db;
USE sales_db;

-- Table 1: Products
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100),
    category     VARCHAR(50),
    price        DECIMAL(10,2)
);

-- Table 2: Regions
CREATE TABLE regions (
    region_id   INT PRIMARY KEY,
    region_name VARCHAR(50)
);

-- Table 3: Sales (main table)
CREATE TABLE sales (
    sale_id    INT PRIMARY KEY,
    product_id INT,
    region_id  INT,
    quantity   INT,
    sale_date  DATE,
    revenue    DECIMAL(10,2),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (region_id)  REFERENCES regions(region_id)
);




-- Products
INSERT INTO products VALUES
(1, 'Laptop',     'Electronics', 55000),
(2, 'Phone',      'Electronics', 25000),
(3, 'Desk Chair', 'Furniture',   8000),
(4, 'Notebook',   'Stationery',  200),
(5, 'Headphones', 'Electronics', 3500);

-- Regions
INSERT INTO regions VALUES
(1, 'North'), (2, 'South'),
(3, 'East'),  (4, 'West');

-- Sales (20 rows of data)
INSERT INTO sales VALUES
(1,1,1,3,'2024-01-10',165000), (2,2,2,5,'2024-01-15',125000),
(3,3,3,8,'2024-02-05',64000),  (4,4,4,50,'2024-02-20',10000),
(5,5,1,10,'2024-03-01',35000), (6,1,2,2,'2024-03-15',110000),
(7,2,3,4,'2024-04-10',100000), (8,3,4,6,'2024-04-22',48000),
(9,1,1,4,'2024-05-05',220000), (10,5,2,15,'2024-05-18',52500),
(11,2,4,7,'2024-06-03',175000), (12,4,1,100,'2024-06-20',20000),
(13,1,3,5,'2024-07-08',275000), (14,3,2,10,'2024-07-25',80000),
(15,5,3,20,'2024-08-12',70000), (16,2,1,6,'2024-08-30',150000),
(17,1,4,3,'2024-09-14',165000), (18,4,3,200,'2024-09-28',40000),
(19,2,2,8,'2024-10-10',200000), (20,5,1,25,'2024-10-22',87500);




-- Query 1: Total revenue per category (GROUP BY + JOIN)
SELECT
    p.category,
    SUM(s.revenue) AS total_revenue,
    COUNT(s.sale_id) AS total_orders
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Query 2: Monthly revenue trend
SELECT
    MONTH(sale_date) AS month,
    MONTHNAME(sale_date) AS month_name,
    SUM(revenue) AS monthly_revenue
FROM sales
GROUP BY MONTH(sale_date), MONTHNAME(sale_date)
ORDER BY month;

-- Query 3: Best performing region
SELECT
    r.region_name,
    SUM(s.revenue) AS total_revenue,
    AVG(s.revenue) AS avg_order_value
FROM sales s
JOIN regions r ON s.region_id = r.region_id
GROUP BY r.region_name
ORDER BY total_revenue DESC;

-- Query 4: Top 3 products by revenue
SELECT
    p.product_name,
    p.category,
    SUM(s.quantity) AS units_sold,
    SUM(s.revenue)  AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 3;