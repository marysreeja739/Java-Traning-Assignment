mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER trg_before_balance_update
    -> BEFORE UPDATE ON accounts
    -> FOR EACH ROW
    -> BEGIN
    ->     IF NEW.account_type = 'Savings'
    ->        AND NEW.balance < 0 THEN
    ->
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT =
    ->         'Savings account balance cannot be negative';
    ->
    ->     END IF;
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> -- TEST 1: VALID BALANCE UPDATE
mysql>
mysql> UPDATE accounts
    -> SET balance = 12000.00
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Verify updated balance
mysql> SELECT * FROM accounts
    -> WHERE account_id = 101;
+------------+---------------+--------------+----------+---------------------+
| account_id | customer_name | account_type | balance  | last_txn_date       |
+------------+---------------+--------------+----------+---------------------+
|        101 | Arun          | Savings      | 12000.00 | 2026-12-20 10:00:00 |
+------------+---------------+--------------+----------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql> -- TEST 2: INVALID BALANCE UPDATE
mysql>
mysql> UPDATE accounts
    -> SET balance = -500.00
    -> WHERE account_id = 102;
ERROR 1644 (45000): Savings account balance cannot be negative
mysql>
mysql>
mysql> -- Verify original balance remains unchanged
mysql> SELECT * FROM accounts
    -> WHERE account_id = 102;
+------------+---------------+--------------+----------+---------------------+
| account_id | customer_name | account_type | balance  | last_txn_date       |
+------------+---------------+--------------+----------+---------------------+
|        102 | Priya         | Savings      | 15000.00 | 2026-12-21 11:00:00 |
+------------+---------------+--------------+----------+---------------------+
1 row in set (0.00 sec)
