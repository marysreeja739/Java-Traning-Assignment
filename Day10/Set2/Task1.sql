mysql> USE BankGuardDB;
Database changed
mysql>
mysql> DELIMITER //
mysql> -- 1. AFTER INSERT TRIGGER
mysql>
mysql> CREATE TRIGGER trg_after_transaction_insert
    -> AFTER INSERT ON account_transaction
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO transaction_audit
    ->     (transaction_id, account_id, operation_type,
    ->      old_amount, new_amount, changed_by, changed_at)
    ->     VALUES
    ->     (NEW.transaction_id, NEW.account_id, 'INSERT',
    ->      NULL, NEW.amount, USER(), NOW());
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> -- 2. AFTER UPDATE TRIGGER
mysql>
mysql> CREATE TRIGGER trg_after_transaction_update
    -> AFTER UPDATE ON account_transaction
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO transaction_audit
    ->     (transaction_id, account_id, operation_type,
    ->      old_amount, new_amount, changed_by, changed_at)
    ->     VALUES
    ->     (NEW.transaction_id, NEW.account_id, 'UPDATE',
    ->      OLD.amount, NEW.amount, USER(), NOW());
    -> END //
Query OK, 0 rows affected (0.01 sec)
mysql> -- 3. AFTER DELETE TRIGGER
mysql>
mysql> CREATE TRIGGER trg_after_transaction_delete
    -> AFTER DELETE ON account_transaction
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO transaction_audit
    ->     (transaction_id, account_id, operation_type,
    ->      old_amount, new_amount, changed_by, changed_at)
    ->     VALUES
    ->     (OLD.transaction_id, OLD.account_id, 'DELETE',
    ->      OLD.amount, NULL, USER(), NOW());
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql>
mysql> -- TEST 1: INSERT
mysql>
mysql> INSERT INTO account_transaction
    -> VALUES (6, 101, 'DEPOSIT', 500.00, NOW());
Query OK, 1 row affected (0.01 sec)

mysql>
mysql> SELECT * FROM transaction_audit;
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
| audit_id | transaction_id | account_id | operation_type | old_amount | new_amount | changed_by     | changed_at          |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
|        1 |              6 |        101 | INSERT         |       NULL |     500.00 | root@localhost | 2027-01-02 11:09:14 |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql>
mysql> -- TEST 2: UPDATE
mysql>
mysql> UPDATE account_transaction
    -> SET amount = 1500.00
    -> WHERE transaction_id = 1;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> SELECT * FROM transaction_audit;
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
| audit_id | transaction_id | account_id | operation_type | old_amount | new_amount | changed_by     | changed_at          |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
|        1 |              6 |        101 | INSERT         |       NULL |     500.00 | root@localhost | 2027-01-02 11:09:14 |
|        2 |              1 |        101 | UPDATE         |    2000.00 |    1500.00 | root@localhost | 2027-01-02 11:09:14 |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
2 rows in set (0.00 sec)

mysql>
mysql> -- TEST 3: DELETE
mysql>
mysql> DELETE FROM account_transaction
    -> WHERE transaction_id = 5;
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> SELECT * FROM transaction_audit;
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
| audit_id | transaction_id | account_id | operation_type | old_amount | new_amount | changed_by     | changed_at          |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
|        1 |              6 |        101 | INSERT         |       NULL |     500.00 | root@localhost | 2027-01-02 11:09:14 |
|        2 |              1 |        101 | UPDATE         |    2000.00 |    1500.00 | root@localhost | 2027-01-02 11:09:14 |
|        3 |              5 |        105 | DELETE         |    3000.00 |       NULL | root@localhost | 2027-01-02 11:09:14 |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
3 rows in set (0.00 sec)

mysql>
mysql> -- FINAL VERIFICATION
mysql>
mysql> SELECT * FROM account_transaction;
+----------------+------------+------------------+---------+---------------------+
| transaction_id | account_id | transaction_type | amount  | transaction_date    |
+----------------+------------+------------------+---------+---------------------+
|              1 |        101 | DEPOSIT          | 1500.00 | 2026-12-20 10:00:00 |
|              2 |        102 | WITHDRAWAL       | 1000.00 | 2026-12-21 11:00:00 |
|              3 |        103 | DEPOSIT          | 5000.00 | 2026-12-22 12:00:00 |
|              4 |        104 | WITHDRAWAL       | 2000.00 | 2026-12-23 13:00:00 |
|              6 |        101 | DEPOSIT          |  500.00 | 2027-01-02 11:09:14 |
+----------------+------------+------------------+---------+---------------------+
5 rows in set (0.00 sec)

mysql>
mysql> SELECT * FROM transaction_audit
    -> ORDER BY audit_id;
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
| audit_id | transaction_id | account_id | operation_type | old_amount | new_amount | changed_by     | changed_at          |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
|        1 |              6 |        101 | INSERT         |       NULL |     500.00 | root@localhost | 2027-01-02 11:09:14 |
|        2 |              1 |        101 | UPDATE         |    2000.00 |    1500.00 | root@localhost | 2027-01-02 11:09:14 |
|        3 |              5 |        105 | DELETE         |    3000.00 |       NULL | root@localhost | 2027-01-02 11:09:14 |
+----------+----------------+------------+----------------+------------+------------+----------------+---------------------+
3 rows in set (0.00 sec)
