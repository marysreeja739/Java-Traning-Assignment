-- Use a SAVEPOINT and ROLLBACK TO SAVEPOINT to undo only the fee-posting step and retain the transfer.

mysql> -- Start Transaction
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Debit money from sender
mysql> UPDATE accounts
    -> SET balance = balance - 2000
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Credit money to receiver
mysql> UPDATE accounts
    -> SET balance = balance + 2000
    -> WHERE account_id = 102;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Create Savepoint
mysql> SAVEPOINT transfer_done;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Deduct transfer fee
mysql> UPDATE accounts
    -> SET balance = balance - 100
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Undo only the fee deduction
mysql> ROLLBACK TO SAVEPOINT transfer_done;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Save the transfer
mysql> COMMIT;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Display final balances
mysql> SELECT * FROM accounts;
+------------+----------------+----------+----------+
| account_id | account_holder | balance  | status   |
+------------+----------------+----------+----------+
|        101 | Sreeja         |  6000.00 | ACTIVE   |
|        102 | Mary           |  9000.00 | ACTIVE   |
|        103 | John           |  8000.00 | ACTIVE   |
|        104 | David          |  3000.00 | INACTIVE |
|        105 | Peter          | 12000.00 | ACTIVE   |
+------------+----------------+----------+----------+
5 rows in set (0.00 sec)
