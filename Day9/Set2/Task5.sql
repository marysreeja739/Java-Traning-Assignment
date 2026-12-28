-- INOUT Parameter to Pass a Running Count
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_process_lapsed_policies(
    -> INOUT p_count INT
    -> )
    -> BEGIN
    -> DECLARE v_done INT DEFAULT 0;
    -> DECLARE v_policy_id INT;
    -> DECLARE v_old_status VARCHAR(20);
    ->
    -> -- Cursor to find overdue active policies
    -> DECLARE policy_cursor CURSOR FOR
    ->     SELECT p.policy_id, p.policy_status
    ->     FROM policies p
    ->     WHERE p.policy_status = 'ACTIVE'
    ->       AND p.premium_due_date < CURDATE()
    ->       AND NOT EXISTS (
    ->           SELECT 1
    ->           FROM premium_payments pp
    ->           WHERE pp.policy_id = p.policy_id
    ->             AND pp.payment_status = 'PAID'
    ->             AND pp.payment_date >= p.premium_due_date
    ->       );
    ->
    -> -- Handler for cursor completion
    -> DECLARE CONTINUE HANDLER FOR NOT FOUND
    ->     SET v_done = 1;
    ->
    -> OPEN policy_cursor;
    ->
    -> read_loop: LOOP
    ->
    ->     FETCH policy_cursor
    ->     INTO v_policy_id, v_old_status;
    ->
    ->     IF v_done = 1 THEN
    ->         LEAVE read_loop;
    ->     END IF;
    ->
    ->     -- Update policy status
    ->     UPDATE policies
    ->     SET policy_status = 'LAPSED'
    ->     WHERE policy_id = v_policy_id;
    ->
    ->     -- Insert status change into log
    ->     INSERT INTO policy_status_log
    ->         (policy_id, old_status, new_status, remarks)
    ->     VALUES
    ->         (v_policy_id, v_old_status, 'LAPSED',
    ->          'Premium payment overdue');
    ->
    ->     -- Increase running count
    ->     SET p_count = p_count + 1;
    ->
    -> END LOOP;
    ->
    -> CLOSE policy_cursor;
    ->
    -> SELECT 'Policy processing completed' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> SET @total_count = 0;
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> CALL sp_process_lapsed_policies(@total_count);
+-----------------------------+
| Message                     |
+-----------------------------+
| Policy processing completed |
+-----------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> SELECT @total_count AS Total_Processed_Policies;
+--------------------------+
| Total_Processed_Policies |
+--------------------------+
|                        0 |
+--------------------------+
1 row in set (0.00 sec)

mysql> SET @total_count = 5;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> CALL sp_process_lapsed_policies(@total_count);
+-----------------------------+
| Message                     |
+-----------------------------+
| Policy processing completed |
+-----------------------------+
1 row in set (0.00 sec)

Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> SELECT @total_count AS Updated_Total_Count;
+---------------------+
| Updated_Total_Count |
+---------------------+
|                   5 |
+---------------------+
1 row in set (0.00 sec)

mysql> SELECT policy_id, old_status, new_status, remarks
    -> FROM policy_status_log
    -> WHERE new_status = 'LAPSED';
+-----------+------------+------------+-------------------------+
| policy_id | old_status | new_status | remarks                 |
+-----------+------------+------------+-------------------------+
|         4 | ACTIVE     | LAPSED     | Premium payment overdue |
|         5 | ACTIVE     | LAPSED     | Premium payment overdue |
+-----------+------------+------------+-------------------------+
2 rows in set (0.00 sec)
