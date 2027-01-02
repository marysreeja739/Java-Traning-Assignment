mysql> -- TEST 1: SINGLE-ROW VALID UPDATE
mysql>
mysql> UPDATE product_price
    -> SET selling_price = 48000
    -> WHERE product_id = 101;
Query OK, 1 row affected (0.02 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Check updated product
mysql> SELECT * FROM product_price
    -> WHERE product_id = 101;
+------------+--------------+------------+---------------+
| product_id | product_name | cost_price | selling_price |
+------------+--------------+------------+---------------+
|        101 | Laptop       |   40000.00 |      48000.00 |
+------------+--------------+------------+---------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Check audit record
mysql> SELECT * FROM price_audit;
+----------+------------+-----------+-----------+----------------+---------------------+
| audit_id | product_id | old_price | new_price | changed_by     | changed_at          |
+----------+------------+-----------+-----------+----------------+---------------------+
|        1 |        101 |  45000.00 |  48000.00 | root@localhost | 2027-01-02 10:45:16 |
|        2 |        101 |  48000.00 |  50000.00 | root@localhost | 2027-01-02 10:46:46 |
|        3 |        101 |  50000.00 |  48000.00 | root@localhost | 2027-01-02 10:50:35 |
+----------+------------+-----------+-----------+----------------+---------------------+
3 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- TEST 2: SINGLE-ROW INVALID UPDATE
mysql>
mysql> UPDATE product_price
    -> SET selling_price = 30000
    -> WHERE product_id = 101;
ERROR 1644 (45000): Selling price cannot be below cost price
mysql>
mysql> -- TEST 3: MULTI-ROW VALID UPDATE
mysql>
mysql> UPDATE product_price
    -> SET selling_price = selling_price + 100
    -> WHERE product_id IN (102, 103, 104);
Query OK, 3 rows affected (0.01 sec)
Rows matched: 3  Changed: 3  Warnings: 0

mysql>
mysql> -- Check updated products
mysql> SELECT * FROM product_price
    -> WHERE product_id IN (102, 103, 104);
+------------+--------------+------------+---------------+
| product_id | product_name | cost_price | selling_price |
+------------+--------------+------------+---------------+
|        102 | Keyboard     |     500.00 |        850.00 |
|        103 | Mouse        |     250.00 |        500.00 |
|        104 | Monitor      |    8000.00 |       9600.00 |
+------------+--------------+------------+---------------+
3 rows in set (0.00 sec)

mysql>
mysql> -- Check audit records
mysql> SELECT * FROM price_audit;
+----------+------------+-----------+-----------+----------------+---------------------+
| audit_id | product_id | old_price | new_price | changed_by     | changed_at          |
+----------+------------+-----------+-----------+----------------+---------------------+
|        1 |        101 |  45000.00 |  48000.00 | root@localhost | 2027-01-02 10:45:16 |
|        2 |        101 |  48000.00 |  50000.00 | root@localhost | 2027-01-02 10:46:46 |
|        3 |        101 |  50000.00 |  48000.00 | root@localhost | 2027-01-02 10:50:35 |
|        4 |        102 |    750.00 |    850.00 | root@localhost | 2027-01-02 10:50:35 |
|        5 |        103 |    400.00 |    500.00 | root@localhost | 2027-01-02 10:50:35 |
|        6 |        104 |   9500.00 |   9600.00 | root@localhost | 2027-01-02 10:50:35 |
+----------+------------+-----------+-----------+----------------+---------------------+
6 rows in set (0.00 sec)
mysql> -- TEST 4: MULTI-ROW UPDATE WITH INVALID PRICE
mysql>
mysql> UPDATE product_price
    -> SET selling_price = 200
    -> WHERE product_id IN (102, 103);
ERROR 1644 (45000): Selling price cannot be below cost price
mysql>
mysql> -- Check whether prices remain unchanged
mysql> SELECT * FROM product_price
    -> WHERE product_id IN (102, 103);
+------------+--------------+------------+---------------+
| product_id | product_name | cost_price | selling_price |
+------------+--------------+------------+---------------+
|        102 | Keyboard     |     500.00 |        850.00 |
|        103 | Mouse        |     250.00 |        500.00 |
+------------+--------------+------------+---------------+
2 rows in set (0.00 sec)

mysql>
mysql> -- Check audit records
mysql> SELECT * FROM price_audit;
+----------+------------+-----------+-----------+----------------+---------------------+
| audit_id | product_id | old_price | new_price | changed_by     | changed_at          |
+----------+------------+-----------+-----------+----------------+---------------------+
|        1 |        101 |  45000.00 |  48000.00 | root@localhost | 2027-01-02 10:45:16 |
|        2 |        101 |  48000.00 |  50000.00 | root@localhost | 2027-01-02 10:46:46 |
|        3 |        101 |  50000.00 |  48000.00 | root@localhost | 2027-01-02 10:50:35 |
|        4 |        102 |    750.00 |    850.00 | root@localhost | 2027-01-02 10:50:35 |
|        5 |        103 |    400.00 |    500.00 | root@localhost | 2027-01-02 10:50:35 |
|        6 |        104 |   9500.00 |   9600.00 | root@localhost | 2027-01-02 10:50:35 |
+----------+------------+-----------+-----------+----------------+---------------------+
6 rows in set (0.00 sec)

mysql>
mysql> -- FINAL AUDIT RECORDS
mysql>
mysql> SELECT * FROM price_audit
    -> ORDER BY audit_id;
+----------+------------+-----------+-----------+----------------+---------------------+
| audit_id | product_id | old_price | new_price | changed_by     | changed_at          |
+----------+------------+-----------+-----------+----------------+---------------------+
|        1 |        101 |  45000.00 |  48000.00 | root@localhost | 2027-01-02 10:45:16 |
|        2 |        101 |  48000.00 |  50000.00 | root@localhost | 2027-01-02 10:46:46 |
|        3 |        101 |  50000.00 |  48000.00 | root@localhost | 2027-01-02 10:50:35 |
|        4 |        102 |    750.00 |    850.00 | root@localhost | 2027-01-02 10:50:35 |
|        5 |        103 |    400.00 |    500.00 | root@localhost | 2027-01-02 10:50:35 |
|        6 |        104 |   9500.00 |   9600.00 | root@localhost | 2027-01-02 10:50:35 |
+----------+------------+-----------+-----------+----------------+---------------------+
6 rows in set (0.00 sec)

/*
A MySQL trigger is a stored SQL program that executes automatically when an INSERT, UPDATE or DELETE operation occurs. 
BEFORE UPDATE validates data before updating, while AFTER UPDATE performs actions after a successful update. 
OLD refers to the original values, and NEW refers to the updated values. */
MySQL triggers are row-level, meaning they execute once for each affected row.
