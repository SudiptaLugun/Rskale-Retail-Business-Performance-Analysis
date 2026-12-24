-- Query 1: Total Business Sales
SELECT
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions;

--Query 2: Monthly Sales
SELECT
DATE_TRUNC('month', order_date) AS month,
SUM(quantity * unit_price) AS monthly_sales
FROM fact_transactions
GROUP BY month
ORDER BY month;

-- Query 3: Compare sales across product categories
SELECT category,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY category
ORDER BY total_sales DESC;

-- Query 4: Find the 10 products generating the highest sales
SELECT product_name,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Query 5: Compare sales across regions
SELECT region,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY region
ORDER BY total_sales DESC;

-- Query 6: Calculate sales for each city
SELECT city,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY city
ORDER BY total_sales DESC;

-- Query 7: Count transactions by payment method
SELECT payment_method,
COUNT(*) AS total_transactions
FROM fact_transactions
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- Query 8: Compare sales across different channels
SELECT sales_channel,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY sales_channel
ORDER BY total_sales DESC;

-- Query 9: Count orders by their status
SELECT order_status,
COUNT(*) AS total_records
FROM fact_transactions
GROUP BY order_status
ORDER BY total_records DESC;

-- Query 10: Calculate the average customer rating
SELECT
AVG(customer_rating) AS average_rating
FROM fact_transactions;

-- Query 11: Calculate sales for each customer segment
SELECT c.customer_segment,
SUM(t.quantity * t.unit_price) AS total_sales
FROM fact_transactions t
JOIN dim_customers c
ON t.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;

-- Query 12: Rank products based on their sales
SELECT product_name, total_sales,
RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM (
SELECT product_name,
SUM(quantity * unit_price) AS total_sales
FROM fact_transactions
GROUP BY product_name
) AS product_sales;

-- Query 13: Calculate cumulative sales over time
SELECT month, monthly_sales,
SUM(monthly_sales) OVER (ORDER BY month) AS running_sales
FROM (
SELECT
DATE_TRUNC('month', order_date) AS month,
SUM(quantity * unit_price) AS monthly_sales
FROM fact_transactions
GROUP BY month
) AS monthly_data;

-- Query 14: Compare sales across stores
SELECT s.store_name, s.region,
SUM(t.quantity * t.unit_price) AS total_sales
FROM fact_transactions t
JOIN dim_stores s
ON t.store_id = s.store_id
GROUP BY s.store_name, s.region
ORDER BY total_sales DESC;