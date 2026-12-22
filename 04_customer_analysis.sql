-- Key Findings: Top 10 Customers by Revenue

-- The customer revenue analysis identified Aisha Patel as the highest revenue-generating customer, with total spending of ₹94,575.
-- The analysis ranked the top 10 customers based on their total spending across delivered orders.
-- Business Insight: High-value customers represent an important segment for customer retention and targeted marketing strategies.
-- Recommendation: Introduce personalised offers and loyalty initiatives to encourage repeat purchases among high-value customers.


-- Question 1: Top 10 Customers by Revenue.

use sql_sales_analysis;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS total_spending

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

INNER JOIN order_details od
    ON o.order_id = od.order_id

WHERE o.status = 'Delivered'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_spending DESC

LIMIT 10;
