mysql> -- Display initial account balances
mysql>
mysql> SELECT account_id, customer_name, account_type, balance
    -> FROM accounts
    -> ORDER BY account_id;
+------------+---------------+--------------+----------+
| account_id | customer_name | account_type | balance  |
+------------+---------------+--------------+----------+
|        101 | Arun          | Savings      | 12000.00 |
|        102 | Priya         | Savings      | 15000.00 |
|        103 | Kumar         | Current      | 20000.00 |
|        104 | Divya         | Savings      |  8000.00 |
|        105 | Rahul         | Savings      | 12000.00 |
+------------+---------------+--------------+----------+
5 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- Start transaction
mysql>
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql>
mysql> -- Batch update five accounts
mysql>
mysql> UPDATE accounts
    -> SET balance = CASE
    ->     WHEN account_id = 101 THEN 12000.00
    ->     WHEN account_id = 102 THEN 18000.00
    ->     WHEN account_id = 103 THEN 22000.00
    ->     WHEN account_id = 104 THEN -500.00
    ->     WHEN account_id = 105 THEN 15000.00
    -> END
    -> WHERE account_id IN (101, 102, 103, 104, 105);
ERROR 1644 (45000): Savings account balance cannot be negative
mysql>
mysql>
mysql>
mysql> -- Rollback the transaction
mysql>
mysql> ROLLBACK;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql>
mysql> -- Verify final account balances
mysql>
mysql> SELECT account_id, customer_name, account_type, balance
    -> FROM accounts
    -> ORDER BY account_id;
+------------+---------------+--------------+----------+
| account_id | customer_name | account_type | balance  |
+------------+---------------+--------------+----------+
|        101 | Arun          | Savings      | 12000.00 |
|        102 | Priya         | Savings      | 15000.00 |
|        103 | Kumar         | Current      | 20000.00 |
|        104 | Divya         | Savings      |  8000.00 |
|        105 | Rahul         | Savings      | 12000.00 |
+------------+---------------+--------------+----------+
5 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- Display transaction status
mysql>
mysql> SELECT 'Transaction rolled back successfully'
    -> AS Result;
+--------------------------------------+
| Result                               |
+--------------------------------------+
| Transaction rolled back successfully |
+--------------------------------------+
1 row in set (0.00 sec)
