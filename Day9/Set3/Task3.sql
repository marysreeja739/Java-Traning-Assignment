-- Function fn_validity_days_left
mysql> DELIMITER $$
mysql>
mysql> CREATE FUNCTION fn_validity_days_left(p_subscriber_id INT)
    -> RETURNS INT
    -> DETERMINISTIC
    -> BEGIN
    -> DECLARE v_validity_date DATE;
    -> DECLARE v_days_left INT;
    ->
    -> -- Get subscriber validity date
    -> SELECT validity_end_date
    -> INTO v_validity_date
    -> FROM subscribers
    -> WHERE subscriber_id = p_subscriber_id;
    ->
    -> -- Calculate remaining days
    -> SET v_days_left = DATEDIFF(v_validity_date, CURDATE());
    ->
    -> RETURN v_days_left;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT fn_validity_days_left(1) AS Days_Left;
+-----------+
| Days_Left |
+-----------+
|        64 |
+-----------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     subscriber_id,
    ->     subscriber_name,
    ->     validity_end_date,
    ->     fn_validity_days_left(subscriber_id) AS Days_Left
    -> FROM subscribers
    -> WHERE subscriber_type = 'PREPAID';
+---------------+-----------------+-------------------+-----------+
| subscriber_id | subscriber_name | validity_end_date | Days_Left |
+---------------+-----------------+-------------------+-----------+
|             1 | Arun Kumar      | 2027-03-02        |        64 |
|             2 | Priya Sharma    | 2027-02-10        |        44 |
|             3 | Rahul Raj       | 2026-12-30        |         2 |
|             4 | Divya M         | 2027-01-15        |        18 |
|             5 | Kavin S         | 2027-02-15        |        49 |
|             7 | Vijay Kumar     | 2026-12-29        |         1 |
|             9 | Suresh B        | 2027-01-20        |        23 |
|            10 | Nisha K         | 2027-01-10        |        13 |
+---------------+-----------------+-------------------+-----------+
8 rows in set (0.01 sec)
