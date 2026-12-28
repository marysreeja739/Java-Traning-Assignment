-- Cursor Procedure
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_lapse_overdue_policies()
    -> BEGIN
    ->     DECLARE v_done INT DEFAULT 0;
    ->     DECLARE v_policy_id INT;
    ->     DECLARE v_old_status VARCHAR(20);
    ->
    ->     -- Declare cursor
    ->     DECLARE policy_cursor CURSOR FOR
    ->         SELECT p.policy_id, p.policy_status
    ->         FROM policies p
    ->         WHERE p.policy_status = 'ACTIVE'
    ->           AND p.premium_due_date < CURDATE()
    ->           AND NOT EXISTS (
    ->               SELECT 1
    ->               FROM premium_payments pp
    ->               WHERE pp.policy_id = p.policy_id
    ->                 AND pp.payment_status = 'PAID'
    ->                 AND pp.payment_date >= p.premium_due_date
    ->           );
    ->
    ->     -- Handler runs when cursor has no more rows
    ->     DECLARE CONTINUE HANDLER FOR NOT FOUND
    ->         SET v_done = 1;
    ->
    ->     OPEN policy_cursor;
    ->
    ->     read_loop: LOOP
    ->
    ->         FETCH policy_cursor
    ->         INTO v_policy_id, v_old_status;
    ->
    ->         IF v_done = 1 THEN
    ->             LEAVE read_loop;
    ->         END IF;
    ->
    ->         -- Update policy status
    ->         UPDATE policies
    ->         SET policy_status = 'LAPSED'
    ->         WHERE policy_id = v_policy_id;
    ->
    ->         -- Record the status change
    ->         INSERT INTO policy_status_log
    ->             (policy_id, old_status, new_status, remarks)
    ->         VALUES
    ->             (v_policy_id, v_old_status, 'LAPSED',
    ->              'Premium payment overdue');
    ->
    ->     END LOOP;
    ->
    ->     CLOSE policy_cursor;
    ->
    ->     SELECT 'Overdue policies processed successfully' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL sp_lapse_overdue_policies();
+-----------------------------------------+
| Message                                 |
+-----------------------------------------+
| Overdue policies processed successfully |
+-----------------------------------------+
1 row in set (0.03 sec)

Query OK, 0 rows affected (0.04 sec)

mysql> SELECT policy_id, customer_id, premium_due_date, policy_status
    -> FROM policies
    -> WHERE policy_status = 'LAPSED';
+-----------+-------------+------------------+---------------+
| policy_id | customer_id | premium_due_date | policy_status |
+-----------+-------------+------------------+---------------+
|         4 |           4 | 2026-12-23       | LAPSED        |
|         5 |           5 | 2026-12-18       | LAPSED        |
+-----------+-------------+------------------+---------------+
2 rows in set (0.00 sec)

mysql> SELECT *
    -> FROM policy_status_log
    -> WHERE new_status = 'LAPSED';
+--------+-----------+------------+------------+---------------------+-------------------------+
| log_id | policy_id | old_status | new_status | change_date         | remarks                 |
+--------+-----------+------------+------------+---------------------+-------------------------+
|      1 |         4 | ACTIVE     | LAPSED     | 2026-12-28 11:14:38 | Premium payment overdue |
|      2 |         5 | ACTIVE     | LAPSED     | 2026-12-28 11:14:38 | Premium payment overdue |
+--------+-----------+------------+------------+---------------------+-------------------------+
2 rows in set (0.00 sec)


-- Rewrite using a set-based query
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- First, insert status changes into the log table
mysql> INSERT INTO policy_status_log
    ->     (policy_id, old_status, new_status, remarks)
    -> SELECT
    ->     p.policy_id,
    ->     p.policy_status,
    ->     'LAPSED',
    ->     'Premium payment overdue'
    -> FROM policies p
    -> WHERE p.policy_status = 'ACTIVE'
    ->   AND p.premium_due_date < CURDATE()
    ->   AND NOT EXISTS (
    ->       SELECT 1
    ->       FROM premium_payments pp
    ->       WHERE pp.policy_id = p.policy_id
    ->         AND pp.payment_status = 'PAID'
    ->         AND pp.payment_date >= p.premium_due_date
    ->   );
Query OK, 0 rows affected (0.00 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql>
mysql> -- Then update all matching policies
mysql> UPDATE policies p
    -> SET p.policy_status = 'LAPSED'
    -> WHERE p.policy_status = 'ACTIVE'
    ->   AND p.premium_due_date < CURDATE()
    ->   AND NOT EXISTS (
    ->       SELECT 1
    ->       FROM premium_payments pp
    ->       WHERE pp.policy_id = p.policy_id
    ->         AND pp.payment_status = 'PAID'
    ->         AND pp.payment_date >= p.premium_due_date
    ->   );
Query OK, 0 rows affected (0.00 sec)
Rows matched: 0  Changed: 0  Warnings: 0

mysql>
mysql> COMMIT;
Query OK, 0 rows affected (0.00 sec)

mysql> SELECT
    ->     policy_id,
    ->     customer_id,
    ->     premium_due_date,
    ->     policy_status
    -> FROM policies
    -> ORDER BY policy_id;
+-----------+-------------+------------------+---------------+
| policy_id | customer_id | premium_due_date | policy_status |
+-----------+-------------+------------------+---------------+
|         1 |           1 | 2028-01-12       | ACTIVE        |
|         2 |           2 | 2027-01-17       | ACTIVE        |
|         3 |           3 | 2027-02-06       | ACTIVE        |
|         4 |           4 | 2026-12-23       | LAPSED        |
|         5 |           5 | 2026-12-18       | LAPSED        |
|         6 |           1 | 2027-12-28       | ACTIVE        |
+-----------+-------------+------------------+---------------+
6 rows in set (0.00 sec)

mysql> SELECT
    ->     log_id,
    ->     policy_id,
    ->     old_status,
    ->     new_status,
    ->     change_date,
    ->     remarks
    -> FROM policy_status_log
    -> WHERE new_status = 'LAPSED';
+--------+-----------+------------+------------+---------------------+-------------------------+
| log_id | policy_id | old_status | new_status | change_date         | remarks                 |
+--------+-----------+------------+------------+---------------------+-------------------------+
|      1 |         4 | ACTIVE     | LAPSED     | 2026-12-28 11:14:38 | Premium payment overdue |
|      2 |         5 | ACTIVE     | LAPSED     | 2026-12-28 11:14:38 | Premium payment overdue |
+--------+-----------+------------+------------+---------------------+-------------------------+
2 rows in set (0.00 sec)

mysql> SELECT COUNT(*) AS Total_Lapsed_Policies
    -> FROM policies
    -> WHERE policy_status = 'LAPSED';
+-----------------------+
| Total_Lapsed_Policies |
+-----------------------+
|                     2 |
+-----------------------+
1 row in set (0.00 sec)
