-- Show the effect of autocommit and compare READ COMMITTED and REPEATABLE READ with a two-session experiment on InnoDB.
 -- 1.Autocommit
mysql> -- Check autocommit
mysql> SELECT @@autocommit;
+--------------+
| @@autocommit |
+--------------+
|            1 |
+--------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Update account balance
mysql> UPDATE accounts
    -> SET balance = balance - 500
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Display updated balance
mysql> SELECT * FROM accounts;
+------------+----------------+----------+----------+
| account_id | account_holder | balance  | status   |
+------------+----------------+----------+----------+
|        101 | Sreeja         |  5500.00 | ACTIVE   |
|        102 | Mary           |  9000.00 | ACTIVE   |
|        103 | John           |  8000.00 | ACTIVE   |
|        104 | David          |  3000.00 | INACTIVE |
|        105 | Peter          | 12000.00 | ACTIVE   |
+------------+----------------+----------+----------+
5 rows in set (0.00 sec)

-- 2.Disable autocommit
mysql> SET autocommit = 0;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> UPDATE accounts
    -> SET balance = balance - 500
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Undo the changes
mysql> ROLLBACK;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> SELECT * FROM accounts;
+------------+----------------+----------+----------+
| account_id | account_holder | balance  | status   |
+------------+----------------+----------+----------+
|        101 | Sreeja         |  5500.00 | ACTIVE   |
|        102 | Mary           |  9000.00 | ACTIVE   |
|        103 | John           |  8000.00 | ACTIVE   |
|        104 | David          |  3000.00 | INACTIVE |
|        105 | Peter          | 12000.00 | ACTIVE   |
+------------+----------------+----------+----------+
5 rows in set (0.00 sec)

mysql>
mysql> SET autocommit = 1;
Query OK, 0 rows affected (0.00 sec)

-- 3. Read committed
mysql> SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

-- session 1
mysql>
mysql> SELECT balance FROM accounts WHERE account_id = 101;
+---------+
| balance |
+---------+
| 5500.00 |
+---------+
1 row in set (0.00 sec)

-- Session 2
mysql> UPDATE accounts
    -> SET balance = 9000
    -> WHERE account_id = 101;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> COMMIT;
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT balance FROM accounts WHERE account_id = 101;
+---------+
| balance |
+---------+
| 9000.00 |
+---------+
1 row in set (0.00 sec)

mysql>
mysql> COMMIT;
Query OK, 0 rows affected (0.00 sec)

/*
AUTOCOMMIT automatically saves changes.
READ COMMITTED displays the latest committed data, whereas REPEATABLE READ maintains
a consistent snapshot during a transaction. 
ACID properties ensure safe and reliable bank transactions.
*/
