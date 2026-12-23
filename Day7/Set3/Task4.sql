-- 1. Find products whose price is greater than the average product price.
mysql> SELECT product_name, price
    -> FROM products
    -> WHERE price > (
    ->     SELECT AVG(price)
    ->     FROM products
    -> );
+--------------+----------+
| product_name | price    |
+--------------+----------+
| Laptop       | 50000.00 |
| Mobile       | 20000.00 |
+--------------+----------+
2 rows in set (0.00 sec)

-- 2. Find customers who purchased products that have been returned.
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id IN (
    ->     SELECT customer_id
    ->     FROM sales
    ->     WHERE sale_id IN (
    ->         SELECT sale_id
    ->         FROM sale_items
    ->         WHERE sale_item_id IN (
    ->             SELECT sale_item_id
    ->             FROM returns
    ->         )
    ->     )
    -> );
+---------------+
| customer_name |
+---------------+
| Anu           |
| Bala          |
| Charan        |
| Deepa         |
| Elango        |
| Farah         |
| Gokul         |
+---------------+
7 rows in set (0.00 sec)
