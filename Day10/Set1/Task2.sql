mysql> DELIMITER $$
mysql>
mysql> CREATE TRIGGER trg_before_price_update
    -> BEFORE UPDATE ON product_price
    -> FOR EACH ROW
    -> BEGIN
    ->     IF NEW.selling_price < NEW.cost_price THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Selling price cannot be below cost price';
    ->     END IF;
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> UPDATE product_price
    -> SET selling_price = 50000
    -> WHERE product_id = 101;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE product_price
    -> SET selling_price = 30000
    -> WHERE product_id = 101;
ERROR 1644 (45000): Selling price cannot be below cost price
mysql> SELECT * FROM product_price
    -> WHERE product_id = 101;
+------------+--------------+------------+---------------+
| product_id | product_name | cost_price | selling_price |
+------------+--------------+------------+---------------+
|        101 | Laptop       |   40000.00 |      50000.00 |
+------------+--------------+------------+---------------+
1 row in set (0.00 sec)
