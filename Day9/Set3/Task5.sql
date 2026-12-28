-- Error Handling using DECLARE HANDLER and SIGNAL
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_validate_recharge(
    -> IN p_subscriber_id INT,
    -> IN p_amount DECIMAL(10,2)
    -> )
    -> BEGIN
    -> DECLARE v_count INT DEFAULT 0;
    ->
    -> -- Error handler
    -> DECLARE EXIT HANDLER FOR SQLEXCEPTION
    -> BEGIN
    ->     ROLLBACK;
    ->     SELECT 'Error occurred: Recharge failed' AS Message;
    -> END;
    ->
    -> START TRANSACTION;
    ->
    -> -- Check subscriber
    -> SELECT COUNT(*) INTO v_count
    -> FROM subscribers
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> IF v_count = 0 THEN
    ->     SIGNAL SQLSTATE '45000'
    ->     SET MESSAGE_TEXT = 'Subscriber does not exist';
    -> END IF;
    ->
    -> -- Check recharge amount
    -> IF p_amount <= 0 THEN
    ->     SIGNAL SQLSTATE '45000'
    ->     SET MESSAGE_TEXT = 'Recharge amount must be greater than zero';
    -> END IF;
    ->
    -> -- Check subscriber type
    -> IF NOT EXISTS (
    ->     SELECT 1
    ->     FROM subscribers
    ->     WHERE subscriber_id = p_subscriber_id
    ->       AND subscriber_type = 'PREPAID'
    -> ) THEN
    ->     SIGNAL SQLSTATE '45000'
    ->     SET MESSAGE_TEXT = 'Only prepaid subscribers are allowed';
    -> END IF;
    ->
    -> COMMIT;
    ->
    -> SELECT 'Recharge validation successful' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL sp_validate_recharge(1, 199);
+--------------------------------+
| Message                        |
+--------------------------------+
| Recharge validation successful |
+--------------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> CALL sp_validate_recharge(1, -100);
+---------------------------------+
| Message                         |
+---------------------------------+
| Error occurred: Recharge failed |
+---------------------------------+
1 row in set (0.00 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> CALL sp_validate_recharge(100, 199);
+---------------------------------+
| Message                         |
+---------------------------------+
| Error occurred: Recharge failed |
+---------------------------------+
1 row in set (0.00 sec)

Query OK, 0 rows affected (0.01 sec)
