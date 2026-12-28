-- 1. Create vw_order_summary
mysql> CREATE VIEW vw_order_summary AS
    -> SELECT
    ->     o.order_id,
    ->     o.customer_name,
    ->     o.order_date,
    ->     o.order_status,
    ->     p.product_name,
    ->     oi.quantity,
    ->     oi.unit_price,
    ->     (oi.quantity * oi.unit_price) AS item_total
    -> FROM orders o
    -> JOIN order_items oi
    ->     ON o.order_id = oi.order_id
    -> JOIN products p
    ->     ON oi.product_id = p.product_id;
Query OK, 0 rows affected (0.03 sec)

mysql> SELECT * FROM vw_order_summary;
+----------+---------------+---------------------+--------------+--------------+----------+------------+------------+
| order_id | customer_name | order_date          | order_status | product_name | quantity | unit_price | item_total |
+----------+---------------+---------------------+--------------+--------------+----------+------------+------------+
|        1 | Arun          | 2026-12-23 10:05:23 | PENDING      | Laptop       |        1 |   45000.00 |   45000.00 |
|        1 | Arun          | 2026-12-23 10:05:23 | PENDING      | Mouse        |        2 |     500.00 |    1000.00 |
|        2 | Priya         | 2026-12-24 10:05:23 | PENDING      | Office Chair |        1 |    4000.00 |    4000.00 |
|        2 | Priya         | 2026-12-24 10:05:23 | PENDING      | Keyboard     |        1 |     800.00 |     800.00 |
|        3 | Rahul         | 2026-12-26 10:05:23 | PROCESSING   | Monitor      |        1 |    9500.00 |    9500.00 |
|        4 | Divya         | 2026-12-27 10:05:23 | DELIVERED    | T-Shirt      |        1 |     400.00 |     400.00 |
|        5 | Kavin         | 2026-12-22 10:05:23 | PENDING      | Keyboard     |        1 |     800.00 |     800.00 |
+----------+---------------+---------------------+--------------+--------------+----------+------------+------------+
7 rows in set (0.00 sec)


-- 2. Create vw_low_stock
mysql> CREATE VIEW vw_low_stock AS
    -> SELECT
    ->     product_id,
    ->     product_name,
    ->     stock_quantity,
    ->     reorder_level
    -> FROM products
    -> WHERE stock_quantity <= reorder_level;
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM vw_low_stock;
+------------+--------------+----------------+---------------+
| product_id | product_name | stock_quantity | reorder_level |
+------------+--------------+----------------+---------------+
|          2 | Mouse        |              8 |            10 |
|          4 | T-Shirt      |              5 |            10 |
|          6 | Monitor      |              3 |             5 |
+------------+--------------+----------------+---------------+
3 rows in set (0.00 sec)
