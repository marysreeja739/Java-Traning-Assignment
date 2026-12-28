-- Stored Function fn_premium_with_no_claim_discount
mysql> DELIMITER $$
mysql>
mysql> CREATE FUNCTION fn_premium_with_no_claim_discount(
    ->     p_policy_id INT
    -> )
    -> RETURNS DECIMAL(10,2)
    -> DETERMINISTIC
    -> BEGIN
    ->     DECLARE v_premium DECIMAL(10,2);
    ->     DECLARE v_claim_count INT;
    ->
    ->     -- Get the original premium
    ->     SELECT premium_amount
    ->     INTO v_premium
    ->     FROM policies
    ->     WHERE policy_id = p_policy_id;
    ->
    ->     -- Count claims for the policy
    ->     SELECT COUNT(*)
    ->     INTO v_claim_count
    ->     FROM claims
    ->     WHERE policy_id = p_policy_id;
    ->
    ->     -- Apply 10% discount if there are no claims
    ->     IF v_claim_count = 0 THEN
    ->         RETURN v_premium - (v_premium * 10 / 100);
    ->     ELSE
    ->         RETURN v_premium;
    ->     END IF;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT
    ->     policy_id,
    ->     premium_amount AS Original_Premium,
    ->     fn_premium_with_no_claim_discount(policy_id)
    ->         AS Premium_After_Discount
    -> FROM policies;
+-----------+------------------+------------------------+
| policy_id | Original_Premium | Premium_After_Discount |
+-----------+------------------+------------------------+
|         1 |         13200.00 |               13200.00 |
|         2 |         18000.00 |               18000.00 |
|         3 |          8000.00 |                8000.00 |
|         4 |         10000.00 |               10000.00 |
|         5 |          9000.00 |                9000.00 |
+-----------+------------------+------------------------+
5 rows in set (0.00 sec)

-- a policy having no claims
mysql> INSERT INTO policies
    -> (customer_id, policy_type, start_date, renewal_date,
    ->  premium_due_date, premium_amount, no_claim_years, policy_status)
    -> VALUES
    -> (1, 'Travel', CURDATE(), CURDATE() + INTERVAL 1 YEAR,
    ->  CURDATE() + INTERVAL 1 YEAR, 15000, 1, 'ACTIVE');
Query OK, 1 row affected (0.00 sec)

mysql> SELECT fn_premium_with_no_claim_discount(6)
    -> AS Discounted_Premium;
+--------------------+
| Discounted_Premium |
+--------------------+
|           13500.00 |mysql> SELECT
    ->     p.policy_id,
    ->     c.customer_name,
    ->     p.policy_type,
    ->     p.premium_amount AS Original_Premium,
    ->     fn_premium_with_no_claim_discount(p.policy_id)
    ->         AS Final_Premium
    -> FROM policies p
    -> JOIN customers c
    ->     ON p.customer_id = c.customer_id;
+-----------+---------------+-------------+------------------+---------------+
| policy_id | customer_name | policy_type | Original_Premium | Final_Premium |
+-----------+---------------+-------------+------------------+---------------+
|         1 | Arun          | Health      |         13200.00 |      13200.00 |
|         6 | Arun          | Travel      |         15000.00 |      13500.00 |
|         2 | Priya         | Life        |         18000.00 |      18000.00 |
|         3 | Rahul         | Vehicle     |          8000.00 |       8000.00 |
|         4 | Divya         | Health      |         10000.00 |      10000.00 |
|         5 | Kavin         | Vehicle     |          9000.00 |       9000.00 |
+-----------+---------------+-------------+------------------+---------------+
6 rows in set (0.00 sec)
  
+--------------------+
1 row in set (0.00 sec)

-- Create a premium report

