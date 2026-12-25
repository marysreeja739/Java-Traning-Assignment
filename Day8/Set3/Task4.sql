-- Show month-on-month sales change using LEAD and LAG
mysql> WITH MonthlySales AS
    -> (
    ->     SELECT
    ->         oi.product_id,
    ->         p.product_name,
    ->         DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ->         SUM(oi.quantity * oi.price) AS total_sales
    ->     FROM orders o
    ->     JOIN order_items oi
    ->     ON o.order_id = oi.order_id
    ->     JOIN products p
    ->     ON oi.product_id = p.product_id
    ->     GROUP BY
    ->         oi.product_id,
    ->         p.product_name,
    ->         DATE_FORMAT(o.order_date, '%Y-%m')
    -> )
    -> SELECT
    ->     product_name,
    ->     sales_month,
    ->     total_sales,
    ->     LAG(total_sales) OVER (
    ->         PARTITION BY product_id
    ->         ORDER BY sales_month
    ->     ) AS previous_month_sales,
    ->     LEAD(total_sales) OVER (
    ->         PARTITION BY product_id
    ->         ORDER BY sales_month
    ->     ) AS next_month_sales
    -> FROM MonthlySales
    -> ORDER BY product_name, sales_month;
+--------------+-------------+-------------+----------------------+------------------+
| product_name | sales_month | total_sales | previous_month_sales | next_month_sales |
+--------------+-------------+-------------+----------------------+------------------+
| Headphones   | 2026-10     |     2000.00 |                 NULL |          2000.00 |
| Headphones   | 2026-12     |     2000.00 |              2000.00 |             NULL |
| Java Book    | 2026-12     |    40000.00 |                 NULL |             NULL |
| Jeans        | 2026-11     |    30000.00 |                 NULL |             NULL |
| Laptop       | 2026-10     |   100000.00 |                 NULL |        100000.00 |
| Laptop       | 2026-12     |   100000.00 |            100000.00 |             NULL |
| Mobile       | 2026-10     |    90000.00 |                 NULL |             NULL |
| Python Book  | 2026-12     |    30000.00 |                 NULL |             NULL |
| SQL Book     | 2026-12     |    12000.00 |                 NULL |             NULL |
| T-Shirt      | 2026-11     |   125000.00 |                 NULL |             NULL |
+--------------+-------------+-------------+----------------------+------------------+
10 rows in set (0.02 sec)
