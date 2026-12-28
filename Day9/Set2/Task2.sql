mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_renew_policy(
    ->     IN p_policy_id INT
    -> )
    -> BEGIN
    ->     DECLARE v_old_premium DECIMAL(10,2);
    ->     DECLARE v_new_premium DECIMAL(10,2);
    ->     DECLARE v_status VARCHAR(20);
    ->     DECLARE v_count INT DEFAULT 0;
    ->
    ->     -- Rollback if any error occurs
    ->     DECLARE EXIT HANDLER FOR SQLEXCEPTION
    ->     BEGIN
    ->         ROLLBACK;
    ->         RESIGNAL;
    ->     END;
    ->
    ->     START TRANSACTION;
    ->
    ->     -- Check whether policy exists
    ->     SELECT COUNT(*)
    ->     INTO v_count
    ->     FROM policies
    ->     WHERE policy_id = p_policy_id;
    ->
    ->     IF v_count = 0 THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Policy does not exist';
    ->     END IF;
    ->
    ->     -- Get policy details
    ->     SELECT premium_amount, policy_status
    ->     INTO v_old_premium, v_status
    ->     FROM policies
    ->     WHERE policy_id = p_policy_id
    ->     FOR UPDATE;
    ->
    ->     -- Check whether policy is active
    ->     IF v_status != 'ACTIVE' THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Policy is not active';
    ->     END IF;
    ->
    ->     -- Check pending claims
    ->     SELECT COUNT(*)
    ->     INTO v_count
    ->     FROM claims
    ->     WHERE policy_id = p_policy_id
    ->     AND claim_status = 'PENDING';
    ->
    ->     IF v_count > 0 THEN
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Policy has pending claims';
    ->     END IF;
    ->
    ->     -- Calculate new premium with 10% increase
    ->     SET v_new_premium = v_old_premium + (v_old_premium * 10 / 100);
    ->
    ->     -- Update policy details
    ->     UPDATE policies
    ->     SET premium_amount = v_new_premium,
    ->         renewal_date = DATE_ADD(renewal_date, INTERVAL 1 YEAR),
    ->         premium_due_date = DATE_ADD(premium_due_date, INTERVAL 1 YEAR)
    ->     WHERE policy_id = p_policy_id;
    ->
    ->     -- Insert audit record
    ->     INSERT INTO renewal_audit
    ->     (policy_id, old_premium, new_premium, renewal_date, remarks)
    ->     VALUES
    ->     (p_policy_id, v_old_premium, v_new_premium,
    ->      CURDATE(), 'Policy renewed successfully');
    ->
    ->     -- Save changes
    ->     COMMIT;
    ->
    ->     SELECT 'Policy renewed successfully' AS Message;
    ->
    -> END $$
Query OK, 0 rows affected (0.02 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL sp_renew_policy(1);
+-----------------------------+
| Message                     |
+-----------------------------+
| Policy renewed successfully |
+-----------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.02 sec)

-- Verify updated premium
mysql> SELECT
    ->     policy_id,
    ->     premium_amount,
    ->     renewal_date,
    ->     premium_due_date,
    ->     policy_status
    -> FROM policies
    -> WHERE policy_id = 1;
+-----------+----------------+--------------+------------------+---------------+
| policy_id | premium_amount | renewal_date | premium_due_date | policy_status |
+-----------+----------------+--------------+------------------+---------------+
|         1 |       13200.00 | 2028-01-12   | 2028-01-12       | ACTIVE        |
+-----------+----------------+--------------+------------------+---------------+
1 row in set (0.00 sec)

-- Verify audit record
mysql> SELECT * FROM renewal_audit;
+----------+-----------+-------------+-------------+--------------+-----------------------------+
| audit_id | policy_id | old_premium | new_premium | renewal_date | remarks                     |
+----------+-----------+-------------+-------------+--------------+-----------------------------+
|        1 |         1 |    12000.00 |    13200.00 | 2026-12-28   | Policy renewed successfully |
+----------+-----------+-------------+-------------+--------------+-----------------------------+
1 row in set (0.00 sec)

-- Test validation – Pending claim
mysql> CALL sp_renew_policy(2);
ERROR 1644 (45000): Policy has pending claims
