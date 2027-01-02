mysql> -- Remove the trigger if it already exists
mysql> DROP TRIGGER IF EXISTS trg_update_last_txn_date;
Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> -- Trigger to update the latest transaction date
mysql> CREATE TRIGGER trg_update_last_txn_date
    -> AFTER INSERT ON account_transaction
    -> FOR EACH ROW
    -> BEGIN
    ->     UPDATE accounts
    ->     SET last_txn_date =
    ->         CASE
    ->             WHEN last_txn_date IS NULL
    ->                  OR NEW.transaction_date > last_txn_date
    ->             THEN NEW.transaction_date
    ->             ELSE last_txn_date
    ->         END
    ->     WHERE account_id = NEW.account_id;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> -- Check the account before inserting a transaction
mysql> SELECT account_id, customer_name, last_txn_date
    -> FROM accounts
    -> WHERE account_id = 101;
+------------+---------------+---------------------+
| account_id | customer_name | last_txn_date       |
+------------+---------------+---------------------+
|        101 | Arun          | 2026-12-20 10:00:00 |
+------------+---------------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Insert a new transaction
mysql> INSERT INTO account_transaction
    -> (transaction_id, account_id, transaction_type, amount, transaction_date)
    -> VALUES
    -> (6, 101, 'DEPOSIT', 2000.00, '2027-01-02 10:30:00');
ERROR 1062 (23000): Duplicate entry '6' for key 'account_transaction.PRIMARY'
mysql>
mysql> -- Check the transaction inserted
mysql> SELECT *
    -> FROM account_transaction
    -> WHERE transaction_id = 6;
+----------------+------------+------------------+--------+---------------------+
| transaction_id | account_id | transaction_type | amount | transaction_date    |
+----------------+------------+------------------+--------+---------------------+
|              6 |        101 | DEPOSIT          | 500.00 | 2027-01-02 11:09:14 |
+----------------+------------+------------------+--------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Check whether last_txn_date was updated automatically
mysql> SELECT account_id, customer_name, last_txn_date
    -> FROM accounts
    -> WHERE account_id = 101;
+------------+---------------+---------------------+
| account_id | customer_name | last_txn_date       |
+------------+---------------+---------------------+
|        101 | Arun          | 2026-12-20 10:00:00 |
+------------+---------------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Insert an older transaction to test date protection
mysql> INSERT INTO account_transaction
    -> (transaction_id, account_id, transaction_type, amount, transaction_date)
    -> VALUES
    -> (7, 101, 'DEPOSIT', 500.00, '2026-12-15 09:00:00');
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- The latest date should remain 2027-01-02 10:30:00
mysql> SELECT account_id, customer_name, last_txn_date
    -> FROM accounts
    -> WHERE account_id = 101;
+------------+---------------+---------------------+
| account_id | customer_name | last_txn_date       |
+------------+---------------+---------------------+
|        101 | Arun          | 2026-12-20 10:00:00 |
+------------+---------------+---------------------+
1 row in set (0.00 sec)
