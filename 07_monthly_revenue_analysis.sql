-- Monthly Revenue Trend Analysis

-- The monthly sales analysis examined revenue generated from delivered orders throughout 2025. May recorded the highest revenue of ₹1,45,909, while August recorded the lowest revenue of ₹61,497.
-- Revenue fluctuated throughout the year, with notable improvements in October and December. The analysis helps identify stronger and weaker sales periods and supports future sales planning.
-- Business recommendation: Management should investigate the factors influencing monthly sales fluctuations and use these findings to improve seasonal marketing, inventory planning and revenue forecasting.

-- Question 4: Monthly Revenue Trend

use sql_sales_analysis;
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,

    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS monthly_revenue

FROM orders o

INNER JOIN order_details od
    ON o.order_id = od.order_id

WHERE o.status = 'Delivered'

GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')

ORDER BY sales_month;
