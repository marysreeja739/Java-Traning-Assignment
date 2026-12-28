-- Cursor 
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_order_followups()
    -> BEGIN
    ->     DECLARE v_order_id INT;
    ->     DECLARE v_done INT DEFAULT 0;
    ->
    ->     -- Declare cursor
    ->     DECLARE order_cursor CURSOR FOR
    ->         SELECT order_id
    ->         FROM orders
    ->         WHERE order_status = 'PENDING'
    ->         AND order_date < NOW() - INTERVAL 3 DAY
    ->         AND NOT EXISTS (
    ->             SELECT 1
    ->             FROM order_followups f
    ->             WHERE f.order_id = orders.order_id
    ->         );
    ->
    ->     -- Handler when no more records are available
    ->     DECLARE CONTINUE HANDLER FOR NOT FOUND
    ->         SET v_done = 1;
    ->
    ->     -- Open cursor
    ->     OPEN order_cursor;
    ->
    ->     read_loop: LOOP
    ->
    ->         -- Fetch order ID one by one
    ->         FETCH order_cursor INTO v_order_id;
    ->
    ->         -- Stop when no records are available
    ->         IF v_done = 1 THEN
    ->             LEAVE read_loop;
    ->         END IF;
    ->
    ->         -- Insert follow-up record
    ->         INSERT INTO order_followups
    ->         (order_id, remarks)
    ->         VALUES
    ->         (v_order_id, 'Order pending for more than 3 days');
    ->
    ->     END LOOP;
    ->
    ->     -- Close cursor
    ->     CLOSE order_cursor;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL sp_order_followups();
Query OK, 0 rows affected (0.02 sec)

mysql> SELECT * FROM order_followups;
+-------------+----------+---------------------+------------------------------------+
| followup_id | order_id | followup_date       | remarks                            |
+-------------+----------+---------------------+------------------------------------+
|           1 |        1 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
|           2 |        2 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
|           3 |        5 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
+-------------+----------+---------------------+------------------------------------+
3 rows in set (0.00 sec)

-- Rewrite using a set-based statement
mysql> INSERT INTO order_followups
    -> (order_id, remarks)
    -> SELECT
    ->     o.order_id,
    ->     'Order pending for more than 3 days'
    -> FROM orders o
    -> WHERE o.order_status = 'PENDING'
    -> AND o.order_date < NOW() - INTERVAL 3 DAY
    -> AND NOT EXISTS (
    ->     SELECT 1
    ->     FROM order_followups f
    ->     WHERE f.order_id = o.order_id
    -> );
Query OK, 0 rows affected (0.00 sec)
Records: 0  Duplicates: 0  Warnings: 0
mysql> SELECT * FROM order_followups;
+-------------+----------+---------------------+------------------------------------+
| followup_id | order_id | followup_date       | remarks                            |
+-------------+----------+---------------------+------------------------------------+
|           1 |        1 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
|           2 |        2 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
|           3 |        5 | 2026-12-28 10:34:55 | Order pending for more than 3 days |
+-------------+----------+---------------------+------------------------------------+
3 rows in set (0.00 sec)
