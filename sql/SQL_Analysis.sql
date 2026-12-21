-- Project: Data Analysis & Business Insights Dashboard
-- Database: retail_analysis
-- Table: retail_sales

-- 1. Overall Sales Performance
SELECT
    SUM(line_amount) AS total_sales_amount,
    COUNT(*) AS total_sales_records,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT country) AS unique_countries
FROM retail_sales
WHERE transaction_type = 'Sale';


-- 2. Monthly Sales Analysis
SELECT
    month,
    COUNT(*) AS sales_records,
    ROUND(SUM(line_amount), 2) AS sales_amount
FROM retail_sales
WHERE transaction_type = 'Sale'
GROUP BY month
ORDER BY month;

-- 3. Top 10 International Countries by Sales Amount
SELECT country, COUNT(*) AS sales_records, ROUND(SUM(line_amount), 2) AS sales_amount
FROM retail_sales
WHERE transaction_type = 'Sale' AND country <> 'United Kingdom'
GROUP BY country
ORDER BY SUM(line_amount) DESC
LIMIT 10;

-- 4. Top 10 Customers by Sales Amount
SELECT customer_id, COUNT(*) AS sales_records, ROUND(SUM(line_amount), 2) AS sales_amount
FROM retail_sales
WHERE transaction_type = 'Sale' AND customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY SUM(line_amount) DESC
LIMIT 10;

-- 5. Transaction Type Analysis
-- Raw dataset cancellation count: 9,288
-- Cleaned dataset cancellation count: 9,251
SELECT transaction_type, COUNT(*) AS record_count, ROUND(SUM(line_amount), 2) AS total_line_amount 
FROM retail_sales 
GROUP BY transaction_type 
ORDER BY record_count DESC;

-- 6. Monthly Transaction Type Analysis
SELECT month, transaction_type, COUNT(*) AS record_count, ROUND(SUM(line_amount), 2) AS total_line_amount 
FROM retail_sales 
GROUP BY month, transaction_type 
ORDER BY month, transaction_type;

-- 7. Country-wise Sales Analysis
SELECT country, COUNT(*) AS sales_records, ROUND(SUM(line_amount), 2) AS sales_amount 
FROM retail_sales 
WHERE transaction_type = 'Sale' 
GROUP BY country 
ORDER BY SUM(line_amount) DESC;

-- 8. Top 10 Products by Sales Amount
-- Final product analysis.
-- StockCode is used as the product identifier.
-- Multiple descriptions for the same StockCode are combined.
-- The highest-sales description is selected as the representative description.
-- Non-merchandise codes DOT, POST and M are excluded.
WITH product_sales AS (SELECT stock_code, description, SUM(line_amount) AS description_sales FROM retail_sales WHERE transaction_type = 'Sale' AND stock_code NOT IN ('DOT', 'POST', 'M') AND stock_code IS NOT NULL AND description IS NOT NULL AND TRIM(description) <> '' GROUP BY stock_code, description), product_totals AS (SELECT stock_code, SUM(description_sales) AS sales_amount FROM product_sales GROUP BY stock_code), ranked_descriptions AS (SELECT stock_code, description, ROW_NUMBER() OVER (PARTITION BY stock_code ORDER BY description_sales DESC, description) AS rn FROM product_sales) SELECT t.stock_code, d.description AS product_description, ROUND(t.sales_amount, 2) AS sales_amount FROM product_totals t JOIN ranked_descriptions d ON t.stock_code = d.stock_code AND d.rn = 1 ORDER BY t.sales_amount DESC LIMIT 10;

-- 9. Day-of-Week Sales Analysis
SELECT TRIM(TO_CHAR(invoice_date, 'Day')) AS day_of_week, EXTRACT(ISODOW FROM invoice_date) AS day_number, COUNT(*) AS sales_records, ROUND(SUM(line_amount), 2) AS sales_amount 
FROM retail_sales 
WHERE transaction_type = 'Sale' 
GROUP BY day_of_week, day_number 
ORDER BY day_number;

-- 10. Order Value Analysis
SELECT COUNT(*) AS total_orders, ROUND(AVG(order_value), 2) AS average_order_value, ROUND(MIN(order_value), 2) AS minimum_order_value, ROUND(MAX(order_value), 2) AS maximum_order_value, ROUND(SUM(order_value), 2) AS total_sales_amount FROM (SELECT invoice_no, SUM(line_amount) AS order_value FROM retail_sales WHERE transaction_type = 'Sale' GROUP BY invoice_no) AS order_totals;

-- 11. Average Order Value Excluding Zero-Value Orders
SELECT COUNT(*) AS revenue_generating_orders, ROUND(AVG(order_value), 2) AS average_order_value, ROUND(MIN(order_value), 2) AS minimum_order_value, ROUND(MAX(order_value), 2) AS maximum_order_value FROM (SELECT invoice_no, SUM(line_amount) AS order_value FROM retail_sales WHERE transaction_type = 'Sale' GROUP BY invoice_no) AS order_totals WHERE order_value > 0;

-- 12. Customer Purchasing Behaviour
WITH customer_orders AS (SELECT customer_id, COUNT(DISTINCT invoice_no) AS order_count FROM retail_sales WHERE transaction_type = 'Sale' AND customer_id IS NOT NULL GROUP BY customer_id) SELECT COUNT(*) AS total_customers, COUNT(*) FILTER (WHERE order_count = 1) AS one_time_customers, COUNT(*) FILTER (WHERE order_count > 1) AS repeat_customers, ROUND(100.0 * COUNT(*) FILTER (WHERE order_count > 1) / COUNT(*), 2) AS repeat_customer_percentage, ROUND(AVG(order_count), 2) AS average_orders_per_customer FROM customer_orders;

-- 13. Top 10 Customers - Revenue Contribution
WITH customer_sales AS (SELECT customer_id, SUM(line_amount) AS sales_amount FROM retail_sales WHERE transaction_type = 'Sale' AND customer_id IS NOT NULL GROUP BY customer_id), customer_totals AS (SELECT customer_id, sales_amount, SUM(sales_amount) OVER () AS total_customer_sales FROM customer_sales), ranked_customers AS (SELECT customer_id, sales_amount, total_customer_sales, ROW_NUMBER() OVER (ORDER BY sales_amount DESC) AS customer_rank FROM customer_totals) SELECT customer_rank, customer_id, ROUND(sales_amount, 2) AS sales_amount, ROUND(100.0 * sales_amount / total_customer_sales, 2) AS percentage_of_customer_sales FROM ranked_customers WHERE customer_rank <= 10 ORDER BY customer_rank;

-- 14. Monthly Customer Trends
SELECT month, COUNT(DISTINCT customer_id) AS unique_customers, COUNT(DISTINCT invoice_no) AS total_orders, ROUND(SUM(line_amount), 2) AS sales_amount FROM retail_sales WHERE transaction_type = 'Sale' AND customer_id IS NOT NULL GROUP BY month ORDER BY month;

-- 15. Sales Performance by Market Segment
SELECT CASE WHEN country = 'United Kingdom' THEN 'United Kingdom' WHEN country IN (SELECT country FROM retail_sales WHERE transaction_type = 'Sale' AND country <> 'United Kingdom' GROUP BY country ORDER BY SUM(line_amount) DESC LIMIT 10) THEN 'Top 10 International Countries' ELSE 'Other International Countries' END AS market_segment, COUNT(*) AS sales_records, COUNT(DISTINCT invoice_no) AS total_orders, ROUND(SUM(line_amount), 2) AS sales_amount FROM retail_sales WHERE transaction_type = 'Sale' GROUP BY market_segment ORDER BY sales_amount DESC;
