USE sql_sales_analysis;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_details
FROM order_details;

SELECT * FROM customers LIMIT 10;

SELECT * FROM products LIMIT 10;

SELECT * FROM orders LIMIT 10;

SELECT * FROM order_details LIMIT 10;

-- Analyse order status

SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- Check the order date range
SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM orders;

-- Calculate total revenue
USE sql_sales_analysis;

SELECT
    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS total_revenue

FROM orders o

INNER JOIN order_details od
    ON o.order_id = od.order_id

WHERE o.status = 'Delivered';

-- Calculate revenue by product category

SELECT
    p.category,

    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS category_revenue

FROM orders o

INNER JOIN order_details od
    ON o.order_id = od.order_id

INNER JOIN products p
    ON od.product_id = p.product_id

WHERE o.status = 'Delivered'

GROUP BY p.category

ORDER BY category_revenue DESC;

-- Calculate average order value
SELECT
    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) / COUNT(DISTINCT o.order_id) AS average_order_value

FROM orders o

INNER JOIN order_details od
    ON o.order_id = od.order_id

WHERE o.status = 'Delivered';
