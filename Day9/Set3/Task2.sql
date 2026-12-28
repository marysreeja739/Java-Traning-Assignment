-- stored Procedure sp_recharge
mysql> DELIMITER $$
mysql> CREATE PROCEDURE sps_recharge(
    -> IN p_subscriber_id INT,
    -> IN p_plan_id INT,
    -> IN p_amount DECIMAL(10,2),
    -> OUT p_new_balance DECIMAL(10,2)
    -> )
    -> main_block: BEGIN
    ->
    -> DECLARE v_balance DECIMAL(10,2);
    -> DECLARE v_plan_amount DECIMAL(10,2);
    -> DECLARE v_validity INT;
    -> DECLARE v_subscriber_type VARCHAR(20);
    -> DECLARE v_plan_type VARCHAR(20);
    -> DECLARE v_status VARCHAR(20);
    -> DECLARE v_count INT DEFAULT 0;
    ->
    -> SET p_new_balance = 0;
    ->
    -> START TRANSACTION;
    ->
    -> -- Check subscriber
    -> SELECT COUNT(*) INTO v_count
    -> FROM subscribers
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> IF v_count = 0 THEN
    ->     SELECT 'Subscriber not found' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> -- Get subscriber details
    -> SELECT balance, subscriber_type, account_status
    -> INTO v_balance, v_subscriber_type, v_status
    -> FROM subscribers
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> IF v_subscriber_type != 'PREPAID' THEN
    ->     SELECT 'Only prepaid subscribers can recharge' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> IF v_status != 'ACTIVE' THEN
    ->     SELECT 'Account is not active' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> -- Check recharge amount
    -> IF p_amount <= 0 THEN
    ->     SELECT 'Recharge amount must be greater than zero' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> -- Check plan
    -> SELECT COUNT(*) INTO v_count
    -> FROM plans
    -> WHERE plan_id = p_plan_id;
    ->
    -> IF v_count = 0 THEN
    ->     SELECT 'Plan not found' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> -- Get plan details
    -> SELECT recharge_amount, validity_days, plan_type
    -> INTO v_plan_amount, v_validity, v_plan_type
    -> FROM plans
    -> WHERE plan_id = p_plan_id;
    ->
    -> IF v_plan_type != 'PREPAID' THEN
    ->     SELECT 'Please select a prepaid plan' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> IF p_amount != v_plan_amount THEN
    ->     SELECT 'Recharge amount does not match plan amount' AS Message;
    ->     ROLLBACK;
    ->     LEAVE main_block;
    -> END IF;
    ->
    -> -- Update balance and plan
    -> UPDATE subscribers
    -> SET balance = balance + p_amount,
    ->     plan_id = p_plan_id
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> -- Update validity
    -> UPDATE subscribers
    -> SET validity_end_date =
    ->     DATE_ADD(validity_end_date, INTERVAL v_validity DAY)
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> -- Get new balance
    -> SELECT balance INTO p_new_balance
    -> FROM subscribers
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> -- Insert recharge history
    -> INSERT INTO recharge_history
    -> (subscriber_id, plan_id, recharge_amount, balance_after_recharge)
    -> VALUES
    -> (p_subscriber_id, p_plan_id, p_amount, p_new_balance);
    ->
    -> COMMIT;
    ->
    -> SELECT 'Recharge successful' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> SET @new_balance = 0;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> CALL sps_recharge(1, 1, 199, @new_balance);
+---------------------+
| Message             |
+---------------------+
| Recharge successful |
+---------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> SELECT @new_balance AS New_Balance;
+-------------+
| New_Balance |
+-------------+
|      423.00 |
+-------------+
1 row in set (0.00 sec)
