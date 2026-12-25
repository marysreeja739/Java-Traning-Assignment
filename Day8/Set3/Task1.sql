-- 1.Successful stock reservation
mysql> USE RetailInventoryDB;
Database changed
mysql>
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Reduce laptop stock
mysql> UPDATE products
    -> SET stock = stock - 2
    -> WHERE product_id = 101
    -> AND stock >= 2;
Query OK, 1 row affected (0.02 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Reduce headphones stock
mysql> UPDATE products
    -> SET stock = stock - 1
    -> WHERE product_id = 103
    -> AND stock >= 1;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Insert order
mysql> INSERT INTO orders
    -> VALUES (7, 'Sreeja', '2026-12-25', 102000);
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- Insert order items
mysql> INSERT INTO order_items
    -> VALUES
    -> (9, 7, 101, 2, 50000),
    -> (10, 7, 103, 1, 2000);
Query OK, 2 rows affected (0.00 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql>
mysql> COMMIT;
Query OK, 0 rows affected (0.01 sec)

--Check the update
mysql> SELECT product_id, product_name, stock
    -> FROM products
    -> WHERE product_id IN (101, 103);
+------------+--------------+-------+
| product_id | product_name | stock |
+------------+--------------+-------+
|        101 | Laptop       |    18 |
|        103 | Headphones   |     7 |
+------------+--------------+-------+
2 rows in set (0.01 sec)

-- Check the order
mysql> SELECT * FROM orders WHERE order_id = 7;
+----------+---------------+------------+--------------+
| order_id | customer_name | order_date | total_amount |
+----------+---------------+------------+--------------+
|        7 | Sreeja        | 2026-12-25 |    102000.00 |
+----------+---------------+------------+--------------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT * FROM order_items WHERE order_id = 7;
+---------------+----------+------------+----------+----------+
| order_item_id | order_id | product_id | quantity | price    |
+---------------+----------+------------+----------+----------+
|             9 |        7 |        101 |        2 | 50000.00 |
|            10 |        7 |        103 |        1 |  2000.00 |
+---------------+----------+------------+----------+----------+
2 rows in set (0.01 sec)

-- 2.Rollback when stock is insufficient
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Try to reduce laptop stock
mysql> UPDATE products
    -> SET stock = stock - 100
    -> WHERE product_id = 101
    -> AND stock >= 100;
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql>
mysql> -- Insert order
mysql> INSERT INTO orders
    -> VALUES (8, 'Mary', '2026-12-25', 5000000);
Query OK, 1 row affected (0.06 sec)

mysql>
mysql> -- Insert order item
mysql> INSERT INTO order_items
    -> VALUES (11, 8, 101, 100, 50000);
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- Undo all changes
mysql> ROLLBACK;
Query OK, 0 rows affected (0.00 sec)

mysql> SELECT * FROM products WHERE product_id = 101;
+------------+--------------+-------------+-------+
| product_id | product_name | category_id | stock |
+------------+--------------+-------------+-------+
|        101 | Laptop       |           1 |    18 |
+------------+--------------+-------------+-------+
1 row in set (0.00 sec)

mysql>
mysql> SELECT * FROM orders WHERE order_id = 8;
Empty set (0.00 sec)

mysql>
mysql> SELECT * FROM order_items WHERE order_id = 8;
Empty set (0.00 sec)
