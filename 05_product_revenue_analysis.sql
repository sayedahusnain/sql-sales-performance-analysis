-- Top 10 Best-Selling Products by Revenue

-- The analysis identified Cookware Set as the highest revenue-generating product, contributing ₹1,53,300 from 56 units sold. Air Fryer ranked second with ₹1,02,375 in revenue despite having only 16 units sold.
-- Home & Kitchen products demonstrated strong revenue performance, while products across Fashion and Electronics also contributed significantly.
-- Business recommendation: Maintain sufficient inventory for high-performing products, investigate the pricing and demand patterns of high-revenue products, and explore promotional strategies for products generating comparatively lower revenue.

-- Question 2: Top 10 Best-Selling Products by Revenue

use sql_sales_analysis;
SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(
        od.quantity *
        od.unit_price *
        (1 - od.discount_percent / 100)
    ) AS total_revenue,

    SUM(od.quantity) AS total_quantity_sold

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

ORDER BY total_revenue DESC

LIMIT 10;
