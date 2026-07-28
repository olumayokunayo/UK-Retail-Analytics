-- =============================================
-- UK RETAIL ANALYTICS PROJECT
-- BUSINESS ANALYSIS
-- =============================================

-- =============================================
-- TOTAL REVENUE
-- =============================================

SELECT
    ROUND(SUM(sales_amount),2) AS total_revenue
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