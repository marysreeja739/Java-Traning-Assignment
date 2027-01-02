mysql> USE RetailPriceDB;
Database changed
mysql>
mysql> DELIMITER $$
mysql>
mysql> CREATE TRIGGER trg_after_price_update
    -> AFTER UPDATE ON product_price
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO price_audit
    ->     (product_id, old_price, new_price, changed_by, changed_at)
    ->     VALUES
    ->     (
    ->         OLD.product_id,
    ->         OLD.selling_price,
    ->         NEW.selling_price,
    ->         USER(),
    ->         NOW()
    ->     );
    -> END $$
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> DELIMITER ;

mysql> UPDATE product_price
    -> SET selling_price = 48000
    -> WHERE product_id = 101;
Query OK, 1 row affected (0.02 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM product_price
    -> WHERE product_id = 101;
+------------+--------------+------------+---------------+
| product_id | product_name | cost_price | selling_price |
+------------+--------------+------------+---------------+
|        101 | Laptop       |   40000.00 |      48000.00 |
+------------+--------------+------------+---------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM price_audit;
+----------+------------+-----------+-----------+----------------+---------------------+
| audit_id | product_id | old_price | new_price | changed_by     | changed_at          |
+----------+------------+-----------+-----------+----------------+---------------------+
|        1 |        101 |  45000.00 |  48000.00 | root@localhost | 2027-01-02 10:45:16 |
+----------+------------+-----------+-----------+----------------+---------------------+
1 row in set (0.00 sec)

