-- =============================================
-- UK RETAIL ANALYTICS PROJECT
-- BUSINESS ANALYSIS
-- =============================================

-- =============================================
-- TOTAL REVENUE
-- =============================================

SELECT
    SUM(sales_amount) AS total_revenue
FROM order_items;

-- =============================================
-- TOTAL PROFIT
-- =============================================

SELECT
    ROUND(SUM(profit),2) AS total_profit
FROM order_items;


-- =============================================
-- TOTAL ORDERS
-- =============================================

SELECT
    COUNT(*) AS total_orders
FROM orders;


-- =============================================
-- TOTAL CUSTOMERS
-- =============================================

SELECT
    COUNT(*) AS total_customers
FROM customers;


-- =============================================
-- TOTAL PRODUCTS
-- =============================================

SELECT
    COUNT(*) AS total_products
FROM products;


-- =============================================
-- TOTAL STORES
-- =============================================

SELECT
    COUNT(*) AS total_stores
FROM stores;


-- =============================================
-- TOTAL SALES REPRESENTATIVES
-- =============================================

SELECT
    COUNT(*) AS total_sales_reps
FROM sales_reps;


-- =============================================
-- AVERAGE ORDER VALUE
-- =============================================

SELECT
    ROUND(AVG(order_total),2) AS average_order_value
FROM
(
    SELECT
        order_id,
        SUM(sales_amount) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_summary;


-- =============================================
-- AVERAGE PROFIT PER ORDER
-- =============================================

SELECT
    ROUND(AVG(order_profit),2) AS average_profit_per_order
FROM
(
    SELECT
        order_id,
        SUM(profit) AS order_profit
    FROM order_items
    GROUP BY order_id
) AS order_summary;


-- =============================================
-- OVERALL PROFIT MARGIN
-- =============================================

SELECT
    ROUND(
        SUM(profit) /
        SUM(sales_amount) * 100,
        2
    ) AS profit_margin_percentage
FROM order_items;

-- =============================================
-- Sales Performance Analysis
-- =============================================

-- Revenue by Year

SELECT
    YEAR(order_date) AS year,
    ROUND(SUM(sales_amount),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY YEAR(order_date)
ORDER BY year;


-- Revenue by Month

SELECT
    date_format(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales_amount),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY date_format(order_date, '%Y-%m')
ORDER BY month;

-- Top 10 stores by revenue

SELECT
   s.store_name,
   s.store_id,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN stores s
ON o.store_id = s.store_id
GROUP BY s.store_name, s.store_id
ORDER BY revenue DESC
LIMIT 10;

-- Revenue by region

SELECT
   s.region,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN stores s
ON o.store_id = s.store_id
GROUP BY s.region
ORDER BY revenue DESC;

-- Number of orders by store

SELECT
   s.store_name,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN stores s
ON o.store_id = s.store_id
GROUP BY s.store_name
ORDER BY total_orders DESC;

-- =============================================
-- Product Performance Analysis
-- =============================================

-- Top selling products

SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY units_sold DESC
LIMIT 10;

-- Highest revenue products

SELECT
    p.product_name,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- Highest profit products

SELECT
    p.product_name,
    ROUND(SUM(oi.profit),2) AS profit
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY profit DESC
LIMIT 10;

-- Revenue by category

SELECT
    p.category,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Revenue by brand

SELECT
    p.brand,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.brand
ORDER BY revenue DESC;

-- =============================================
-- Customer Analysis
-- =============================================

-- Top customers by revenue

SELECT
    CONCAT(c.first_name, ' ',  c.last_name) AS customer_name,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 10;

-- Top customers by orders

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_orders DESC
LIMIT 10;

-- Average order value by customer

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.sales_amount),2) AS total_revenue,
    ROUND(SUM(oi.sales_amount) / COUNT(DISTINCT o.order_id),2) AS avg_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY avg_order_value DESC
LIMIT 10;

-- Revenue by gender

SELECT
    c.gender,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.gender;

-- Revenue by age group

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 25 THEN '18-24'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 25 AND 34 THEN '25-34'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 35 AND 44 THEN '35-44'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 45 AND 54 THEN '45-54'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 55 AND 64 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY age_group
ORDER BY revenue DESC;

-- =============================================
-- Sales reps performance Analysis
-- =============================================

--  Top Sales Representatives by Revenue

SELECT 
    s.full_name AS sales_rep,
    s.sales_rep_id,
    ROUND(SUM(oi.sales_amount),2) AS total_revenue
FROM sales_reps s
JOIN orders o
    ON s.sales_rep_id = o.sales_rep_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY s.full_name, s.sales_rep_id
ORDER BY total_revenue DESC;


-- Sales Representatives by Number of Orders

SELECT
    s.full_name AS sales_rep,
    s.sales_rep_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM sales_reps s
JOIN orders o
    ON s.sales_rep_id = o.sales_rep_id
GROUP BY s.full_name, s.sales_rep_id
ORDER BY total_orders DESC;


-- Average Revenue per Order by Sales Representative

SELECT
    s.full_name AS sales_rep,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.sales_amount),2) AS total_revenue,
    ROUND(SUM(oi.sales_amount) / COUNT(DISTINCT o.order_id),2) AS avg_revenue_per_order
FROM sales_reps s
JOIN orders o
    ON s.sales_rep_id = o.sales_rep_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY s.sales_rep_id, s.full_name
ORDER BY avg_revenue_per_order DESC
LIMIT 10;

-- =============================================
-- Returns Analysis
-- =============================================

-- Returns by reason

SELECT
    reason,
    COUNT(*) AS total_returns
FROM returns
GROUP BY reason
ORDER BY total_returns DESC;

-- Returns by product category

SELECT
    p.category,
    COUNT(r.return_id) AS total_returns
FROM returns r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_returns DESC;


-- Financial impact of returns

SELECT
    p.category,
    ROUND(SUM(oi.sales_amount),2) AS returned_revenue
FROM returns r
JOIN order_items oi
    ON r.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY returned_revenue DESC;

-- Top performing stores using cte

WITH store_revenue AS (
    SELECT
        s.store_name,
        s.store_id,
        ROUND(SUM(oi.sales_amount),2) AS total_revenue
    FROM stores s
    JOIN orders o
        ON s.store_id = o.store_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY s.store_name, s.store_id
)

SELECT
    store_name,
    total_revenue,
    RANK() OVER (ORDER BY total_revenue DESC) AS store_rank
FROM store_revenue
LIMIT 10;

-- Products Performing Above Average Revenue

SELECT
    p.product_name,
    ROUND(SUM(oi.sales_amount),2) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_name
HAVING revenue > (
    SELECT AVG(product_revenue)
    FROM (
        SELECT
            SUM(sales_amount) AS product_revenue
        FROM order_items
        GROUP BY product_id
    ) AS avg_products
)
ORDER BY revenue DESC;

-- Customer Revenue Ranking

WITH customer_sales AS (
    SELECT
        CONCAT(c.first_name,' ',c.last_name) AS customer_name,
        ROUND(SUM(oi.sales_amount),2) AS revenue
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id
)

SELECT
    customer_name,
    revenue,
    RANK() OVER(ORDER BY revenue DESC) AS customer_rank
FROM customer_sales
LIMIT 10;

-- Sales Representative Performance Ranking

WITH sales_rep_performance AS (
    SELECT
        s.full_name AS sales_rep,
        ROUND(SUM(oi.sales_amount),2) AS revenue
    FROM sales_reps s
    JOIN orders o
        ON s.sales_rep_id = o.sales_rep_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY s.sales_rep_id
)

SELECT
    sales_rep,
    revenue,
    DENSE_RANK() OVER(
        ORDER BY revenue DESC
    ) AS performance_rank
FROM sales_rep_performance;

-- Monthly Revenue Growth Analysis

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date,'%Y-%m') AS month,
        SUM(oi.sales_amount) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY month
)

SELECT
    month,
    ROUND(revenue,2) AS revenue,
    ROUND(
        revenue - LAG(revenue) OVER(
            ORDER BY month
        ),2
    ) AS revenue_change
FROM monthly_sales;