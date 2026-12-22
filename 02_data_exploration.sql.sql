-- exploring data

use sql_sales_analysis;
SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS order_count FROM orders;
SELECT COUNT(*) AS order_detail_count FROM order_details;

-- Check order statuses and date range.
SELECT status, COUNT(*) AS number_of_orders
FROM orders
GROUP BY status
ORDER BY number_of_orders DESC;

SELECT MIN(order_date) AS first_order_date,
       MAX(order_date) AS last_order_date
FROM orders;

select count(*) from customers;
select count(*) from order_details;
select count(*) from orders;
select count(*) from products;

