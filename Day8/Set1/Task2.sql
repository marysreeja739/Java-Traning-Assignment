mysql> -- Start Transaction
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Debit money from sender
mysql> UPDATE accounts
    -> SET balance = balance - 1000
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Check balance after debit
mysql> SELECT * FROM accounts
    -> WHERE account_id = 101;
+------------+----------------+---------+--------+
| account_id | account_holder | balance | status |
+------------+----------------+---------+--------+
|        101 | Sreeja         | 7000.00 | ACTIVE |
+------------+----------------+---------+--------+
1 row in set (0.00 sec)

mysql>
mysql> -- Deliberately execute an incorrect query
mysql> UPDATE wrong_accounts
    -> SET balance = balance + 1000
    -> WHERE account_id = 102;
ERROR 1146 (42S02): Table 'bankdb.wrong_accounts' doesn't exist
mysql>
mysql> -- Undo all changes
mysql> ROLLBACK;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Display balance after rollback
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
