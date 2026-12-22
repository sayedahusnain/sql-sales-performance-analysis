-- Product Profitability Analysis

-- The analysis identified Cookware Set as the highest gross-profit-generating product, contributing ₹63,700, followed by Wrist Watch at ₹45,360 and Running Shoes at ₹38,075.
-- The analysis calculated product-level gross profit by considering discounted selling prices and unit costs for delivered orders.
-- Business recommendation: The company should prioritise profitable products, monitor product-level costs and evaluate pricing strategies to improve overall profitability.

-- Question 5: Which products generate the highest profit?

use sql_sales_analysis;
SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(
        od.quantity *
        (
            od.unit_price *
            (1 - od.discount_percent / 100)
            - p.unit_cost
        )
    ) AS total_profit

FROM products p

INNER JOIN order_details od
    ON p.product_id = od.product_id

INNER JOIN orders o
    ON od.order_id = o.order_id

WHERE o.status = 'Delivered'

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_profit DESC

LIMIT 10;
