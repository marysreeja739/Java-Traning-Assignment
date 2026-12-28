-- Cursor
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_low_balance_cursor()
    -> BEGIN
    -> DECLARE v_done INT DEFAULT 0;
    -> DECLARE v_subscriber_id INT;
    -> DECLARE v_name VARCHAR(100);
    -> DECLARE v_balance DECIMAL(10,2);
    ->
    -> -- Declare cursor
    -> DECLARE subscriber_cursor CURSOR FOR
    ->     SELECT subscriber_id, subscriber_name, balance
    ->     FROM subscribers
    ->     WHERE subscriber_type = 'PREPAID'
    ->       AND balance < 50
    ->       AND account_status = 'ACTIVE';
    ->
    -> -- Handler for no more records
    -> DECLARE CONTINUE HANDLER FOR NOT FOUND
    ->     SET v_done = 1;
    ->
    -> OPEN subscriber_cursor;
    ->
    -> read_loop: LOOP
    ->
    ->     FETCH subscriber_cursor
    ->     INTO v_subscriber_id, v_name, v_balance;
    ->
    ->     IF v_done = 1 THEN
    ->         LEAVE read_loop;
    ->     END IF;
    ->
    ->     -- Insert notification
    ->     INSERT INTO notifications
    ->     (subscriber_id, notification_message)
    ->     VALUES
    ->     (
    ->         v_subscriber_id,
    ->         CONCAT('Low balance alert for ', v_name,
    ->                '. Current balance: ', v_balance)
    ->     );
    ->
    -> END LOOP;
    ->
    -> CLOSE subscriber_cursor;
    ->
    -> SELECT 'Notifications inserted successfully' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL sp_low_balance_cursor();
+-------------------------------------+
| Message                             |
+-------------------------------------+
| Notifications inserted successfully |
+-------------------------------------+
1 row in set (0.03 sec)

Query OK, 0 rows affected (0.03 sec)

mysql> SELECT *
    -> FROM notifications;
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
| notification_id | subscriber_id | notification_message                                      | notification_date   | notification_status |
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
|               1 |             3 | Low balance alert for Rahul Raj. Current balance: 40.00   | 2026-12-28 11:45:59 | PENDING             |
|               2 |             4 | Low balance alert for Divya M. Current balance: 15.00     | 2026-12-28 11:45:59 | PENDING             |
|               3 |             7 | Low balance alert for Vijay Kumar. Current balance: 10.00 | 2026-12-28 11:45:59 | PENDING             |
|               4 |            10 | Low balance alert for Nisha K. Current balance: 45.00     | 2026-12-28 11:45:59 | PENDING             |
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
4 rows in set (0.00 sec)

-- Set-based approach
mysql> INSERT INTO notifications
    ->     (subscriber_id, notification_message)
    ->
    -> SELECT
    ->     subscriber_id,
    ->     CONCAT(
    ->         'Low balance alert for ',
    ->         subscriber_name,
    ->         '. Current balance: ',
    ->         balance
    ->     )
    -> FROM subscribers
    -> WHERE subscriber_type = 'PREPAID'
    ->   AND balance < 50
    ->   AND account_status = 'ACTIVE';
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> SELECT *
    -> FROM notifications;
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
| notification_id | subscriber_id | notification_message                                      | notification_date   | notification_status |
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
|               1 |             3 | Low balance alert for Rahul Raj. Current balance: 40.00   | 2026-12-28 11:45:59 | PENDING             |
|               2 |             4 | Low balance alert for Divya M. Current balance: 15.00     | 2026-12-28 11:45:59 | PENDING             |
|               3 |             7 | Low balance alert for Vijay Kumar. Current balance: 10.00 | 2026-12-28 11:45:59 | PENDING             |
|               4 |            10 | Low balance alert for Nisha K. Current balance: 45.00     | 2026-12-28 11:45:59 | PENDING             |
|               5 |             3 | Low balance alert for Rahul Raj. Current balance: 40.00   | 2026-12-28 11:47:00 | PENDING             |
|               6 |             4 | Low balance alert for Divya M. Current balance: 15.00     | 2026-12-28 11:47:00 | PENDING             |
|               7 |             7 | Low balance alert for Vijay Kumar. Current balance: 10.00 | 2026-12-28 11:47:00 | PENDING             |
|               8 |            10 | Low balance alert for Nisha K. Current balance: 45.00     | 2026-12-28 11:47:00 | PENDING             |
+-----------------+---------------+-----------------------------------------------------------+---------------------+---------------------+
8 rows in set (0.00 sec)

/*
Compare execution time
Execution time in microseconds using NOW(6) and TIMESTAMPDIFF().
*/
-- A. Measure cursor execution time
mysql> DELETE FROM notifications;
Query OK, 8 rows affected (0.01 sec)

mysql> SET @start_time = NOW(6);
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> CALL sp_low_balance_cursor();
+-------------------------------------+
| Message                             |
+-------------------------------------+
| Notifications inserted successfully |
+-------------------------------------+
1 row in set (0.02 sec)

Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> SET @cursor_time =
    ->     TIMESTAMPDIFF(MICROSECOND, @start_time, NOW(6));
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> SELECT @cursor_time AS Cursor_Time_Microseconds;
+--------------------------+
| Cursor_Time_Microseconds |
+--------------------------+
|                    30009 |
+--------------------------+
1 row in set (0.00 sec)

-- B. Measure set-based execution time
mysql> DELETE FROM notifications;
Query OK, 4 rows affected (0.01 sec)

mysql> SET @start_time = NOW(6);
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> INSERT INTO notifications
    ->     (subscriber_id, notification_message)
    -> SELECT
    ->     subscriber_id,
    ->     CONCAT(
    ->         'Low balance alert for ',
    ->         subscriber_name,
    ->         '. Current balance: ',
    ->         balance
    ->     )
    -> FROM subscribers
    -> WHERE subscriber_type = 'PREPAID'
    ->   AND balance < 50
    ->   AND account_status = 'ACTIVE';
Query OK, 4 rows affected (0.00 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql>
mysql> SET @set_time =
    ->     TIMESTAMPDIFF(MICROSECOND, @start_time, NOW(6));
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> SELECT @set_time AS Set_Based_Time_Microseconds;
+-----------------------------+
| Set_Based_Time_Microseconds |
+-----------------------------+
|                       15923 |
+-----------------------------+
1 row in set (0.00 sec)

mysql> SELECT
    ->     @cursor_time AS Cursor_Time_Microseconds,
    ->     @set_time AS Set_Based_Time_Microseconds;
+--------------------------+-----------------------------+
| Cursor_Time_Microseconds | Set_Based_Time_Microseconds |
+--------------------------+-----------------------------+
|                    30009 |                       15923 |
+--------------------------+-----------------------------+
1 row in set (0.00 sec)

/*
+------------------------------------------+----------------------------------------------+
| Cursor approach                          | Set-based approach                           |
+------------------------------------------+----------------------------------------------+
| Processes subscribers one by one.        | Processes all eligible subscribers together. |
| Uses DECLARE CURSOR.                     | Uses INSERT ... SELECT.                      |
| Requires a NOT FOUND handler.            | Does not require a handler.                  |
| Requires more SQL statements.            | Requires fewer SQL statements.               |
| Generally slower for large datasets.     | Generally faster for large datasets.         |
| Useful for individual record processing. | Useful for bulk processing.                  |
+------------------------------------------+----------------------------------------------+
*/

