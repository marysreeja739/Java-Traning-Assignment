mysql> USE BankDB;
Database changed
mysql>
mysql> -- Start Transaction
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Check sender account
mysql> SELECT * FROM accounts
    -> WHERE account_id = 101
    -> AND status = 'ACTIVE'
    -> AND balance >= 2000;
+------------+----------------+----------+--------+
| account_id | account_holder | balance  | status |
+------------+----------------+----------+--------+
|        101 | Sreeja         | 10000.00 | ACTIVE |
+------------+----------------+----------+--------+
1 row in set (0.00 sec)

mysql>
mysql> -- Check receiver account
mysql> SELECT * FROM accounts
    -> WHERE account_id = 102
    -> AND status = 'ACTIVE';
+------------+----------------+---------+--------+
| account_id | account_holder | balance | status |
+------------+----------------+---------+--------+
|        102 | Mary           | 5000.00 | ACTIVE |
+------------+----------------+---------+--------+
1 row in set (0.00 sec)

mysql>
mysql> -- Debit money from sender
mysql> UPDATE accounts
    -> SET balance = balance - 2000
    -> WHERE account_id = 101
    -> AND status = 'ACTIVE'
    -> AND balance >= 2000;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Credit money to receiver
mysql> UPDATE accounts
    -> SET balance = balance + 2000
    -> WHERE account_id = 102
    -> AND status = 'ACTIVE';
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Save the transaction
mysql> COMMIT;
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> -- Display final balances
mysql> SELECT * FROM accounts;
+------------+----------------+----------+----------+
| account_id | account_holder | balance  | status   |
+------------+----------------+----------+----------+
|        101 | Sreeja         |  8000.00 | ACTIVE   |
|        102 | Mary           |  7000.00 | ACTIVE   |
|        103 | John           |  8000.00 | ACTIVE   |
|        104 | David          |  3000.00 | INACTIVE |
|        105 | Peter          | 12000.00 | ACTIVE   |
+------------+----------------+----------+----------+
5 rows in set (0.00 sec)
