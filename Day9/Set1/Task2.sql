-- Procedure
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_place_order(
    ->     IN p_customer_name VARCHAR(100),
    ->     IN p_product_id INT,
    ->     IN p_quantity INT,
    ->     OUT p_order_id INT
    -> )
    -> BEGIN
    ->     DECLARE v_stock INT;
    ->     DECLARE v_price DECIMAL(10,2);
    ->
    ->     -- Rollback if any error occurs
    ->     DECLARE EXIT HANDLER FOR SQLEXCEPTION
    ->     BEGIN
    ->         ROLLBACK;
    ->         RESIGNAL;
    ->     END;
    ->
    ->     START TRANSACTION;
    ->
    ->     -- Check product stock and price
    ->     SELECT stock_quantity, selling_price
    ->     INTO v_stock, v_price
    ->     FROM products
    ->     WHERE product_id = p_product_id
    ->     FOR UPDATE;
    ->
    ->     -- Check quantity
    ->     IF p_quantity <= 0 THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Invalid quantity';
    ->     END IF;
    ->
    ->     -- Check available stock
    ->     IF v_stock < p_quantity THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Insufficient stock';
    ->     END IF;
    ->
    ->     -- Insert order
    ->     INSERT INTO orders
    ->     (customer_name, order_status, total_amount)
    ->     VALUES
    ->     (p_customer_name, 'PENDING', v_price * p_quantity);
    ->
    ->     -- Get generated order number
    ->     SET p_order_id = LAST_INSERT_ID();
    ->
    ->     -- Insert order items
    ->     INSERT INTO order_items
    ->     (order_id, product_id, quantity, unit_price)
    ->     VALUES
    ->     (p_order_id, p_product_id, p_quantity, v_price);
    ->
    ->     -- Update product stock
    ->     UPDATE products
    ->     SET stock_quantity = stock_quantity - p_quantity
    ->     WHERE product_id = p_product_id;
    ->
    ->     COMMIT;
    ->
    -> END $$
Query OK, 0 rows affected (0.05 sec)

-- execute procedure
mysql> SET @order_no = 0;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> CALL sp_place_order('Sreeja', 2, 2, @order_no);
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> SELECT @order_no AS Order_Number;
+--------------+
| Order_Number |
+--------------+
|            6 |
+--------------+
1 row in set (0.00 sec)

-- inserted order
mysql> SELECT * FROM orders;
+----------+---------------+---------------------+--------------+--------------+
| order_id | customer_name | order_date          | order_status | total_amount |
+----------+---------------+---------------------+--------------+--------------+
|        1 | Arun          | 2026-12-23 10:05:23 | PENDING      |     46000.00 |
|        2 | Priya         | 2026-12-24 10:05:23 | PENDING      |      4800.00 |
|        3 | Rahul         | 2026-12-26 10:05:23 | PROCESSING   |      9500.00 |
|        4 | Divya         | 2026-12-27 10:05:23 | DELIVERED    |       400.00 |
|        5 | Kavin         | 2026-12-22 10:05:23 | PENDING      |       800.00 |
|        6 | Sreeja        | 2026-12-28 10:23:43 | PENDING      |      1000.00 |
+----------+---------------+---------------------+--------------+--------------+
6 rows in set (0.00 sec)

mysql>
mysql> SELECT * FROM order_items;
+---------------+----------+------------+----------+------------+
| order_item_id | order_id | product_id | quantity | unit_price |
+---------------+----------+------------+----------+------------+
|             1 |        1 |          1 |        1 |   45000.00 |
|             2 |        1 |          2 |        2 |     500.00 |
|             3 |        2 |          5 |        1 |    4000.00 |
|             4 |        2 |          3 |        1 |     800.00 |
|             5 |        3 |          6 |        1 |    9500.00 |
|             6 |        4 |          4 |        1 |     400.00 |
|             7 |        5 |          3 |        1 |     800.00 |
|             8 |        6 |          2 |        2 |     500.00 |
+---------------+----------+------------+----------+------------+
8 rows in set (0.00 sec)

-- updated stock
mysql> SELECT product_id, product_name, stock_quantity
    -> FROM products
    -> WHERE product_id = 2;
+------------+--------------+----------------+
| product_id | product_name | stock_quantity |
+------------+--------------+----------------+
|          2 | Mouse        |              6 |
+------------+--------------+----------------+
1 row in set (0.00 sec)

-- rollback when stock is insufficient
mysql> SET @order_no = 0;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> CALL sp_place_order('Arun', 6, 10, @order_no);
ERROR 1644 (45000): Insufficient stock

mysql> SELECT * FROM products
    -> WHERE product_id = 6;
+------------+--------------+-------------+-------------+------------+---------------+----------------+---------------+
| product_id | product_name | category_id | supplier_id | cost_price | selling_price | stock_quantity | reorder_level |
+------------+--------------+-------------+-------------+------------+---------------+----------------+---------------+
|          6 | Monitor      |           1 |           1 |    7000.00 |       9500.00 |              3 |             5 |
+------------+--------------+-------------+-------------+------------+---------------+----------------+---------------+
1 row in set (0.00 sec)



