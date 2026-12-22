-- City-wise Sales Performance Analysis

-- The analysis identified Mumbai as the highest revenue-generating city, contributing ₹2,55,677.50 from delivered orders. Delhi and Hyderabad followed with ₹1,87,894.50 and ₹1,76,767.50, respectively.
-- Pune recorded the lowest revenue at ₹45,120, indicating a potential opportunity to investigate regional sales performance and customer purchasing patterns.
-- Business recommendation: Prioritise strong-performing markets while exploring targeted marketing and customer acquisition strategies in lower-revenue cities.

-- Question 3: Which cities generate the highest revenue

use sql_sales_analysis;
SELECT
    c.city,

    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS total_revenue

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

INNER JOIN order_details od
    ON o.order_id = od.order_id

WHERE o.status = 'Delivered'

GROUP BY c.city

ORDER BY total_revenue DESC;
