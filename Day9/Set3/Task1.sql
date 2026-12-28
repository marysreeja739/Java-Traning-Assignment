-- 1. View vw_prepaid_subscribers
mysql> USE TelecomDay9DB;
Database changed
mysql> CREATE VIEW vw_prepaid_subscribers AS
    -> SELECT
    -> subscriber_id,
    -> subscriber_name,
    -> subscriber_type,
    -> balance,
    -> plan_id,
    -> activation_date,
    -> validity_end_date,
    -> account_status
    -> FROM subscribers
    -> WHERE subscriber_type = 'PREPAID';
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM vw_prepaid_subscribers;
+---------------+-----------------+-----------------+---------+---------+-----------------+-------------------+----------------+
| subscriber_id | subscriber_name | subscriber_type | balance | plan_id | activation_date | validity_end_date | account_status |
+---------------+-----------------+-----------------+---------+---------+-----------------+-------------------+----------------+
|             1 | Arun Kumar      | PREPAID         |   25.00 |       1 | 2026-10-01      | 2027-01-05        | ACTIVE         |
|             2 | Priya Sharma    | PREPAID         |  120.00 |       2 | 2026-09-15      | 2027-02-10        | ACTIVE         |
|             3 | Rahul Raj       | PREPAID         |   40.00 |       1 | 2026-11-01      | 2026-12-30        | ACTIVE         |
|             4 | Divya M         | PREPAID         |   15.00 |       3 | 2026-08-10      | 2027-01-15        | ACTIVE         |
|             5 | Kavin S         | PREPAID         |   75.00 |       2 | 2026-10-20      | 2027-02-15        | ACTIVE         |
|             7 | Vijay Kumar     | PREPAID         |   10.00 |       1 | 2026-11-10      | 2026-12-29        | ACTIVE         |
|             9 | Suresh B        | PREPAID         |  200.00 |       3 | 2026-09-01      | 2027-01-20        | ACTIVE         |
|            10 | Nisha K         | PREPAID         |   45.00 |       1 | 2026-11-15      | 2027-01-10        | ACTIVE         |
+---------------+-----------------+-----------------+---------+---------+-----------------+-------------------+----------------+
8 rows in set (0.01 sec)

-- 2.View vw_recharge_summary
mysql> CREATE VIEW vw_recharge_summary AS
    -> SELECT
    ->     rh.recharge_id,
    ->     s.subscriber_name,
    ->     s.phone_number,
    ->     p.plan_name,
    ->     rh.recharge_amount,
    ->     rh.recharge_date,
    ->     rh.balance_after_recharge
    -> FROM recharge_history rh
    -> JOIN subscribers s
    ->     ON rh.subscriber_id = s.subscriber_id
    -> JOIN plans p
    ->     ON rh.plan_id = p.plan_id;
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM vw_recharge_summary;
+-------------+-----------------+--------------+-----------------+-----------------+---------------------+------------------------+
| recharge_id | subscriber_name | phone_number | plan_name       | recharge_amount | recharge_date       | balance_after_recharge |
+-------------+-----------------+--------------+-----------------+-----------------+---------------------+------------------------+
|           1 | Arun Kumar      | 9876500001   | Basic 28 Days   |          199.00 | 2026-12-28 11:31:07 |                 224.00 |
|           2 | Priya Sharma    | 9876500002   | Smart 56 Days   |          399.00 | 2026-12-28 11:31:07 |                 519.00 |
|           3 | Rahul Raj       | 9876500003   | Basic 28 Days   |          199.00 | 2026-12-28 11:31:07 |                 239.00 |
|           4 | Divya M         | 9876500004   | Premium 84 Days |          599.00 | 2026-12-28 11:31:07 |                 614.00 |
|           5 | Kavin S         | 9876500005   | Smart 56 Days   |          399.00 | 2026-12-28 11:31:07 |                 474.00 |
|           6 | Vijay Kumar     | 9876500007   | Basic 28 Days   |          199.00 | 2026-12-28 11:31:07 |                 209.00 |
|           7 | Suresh B        | 9876500009   | Premium 84 Days |          599.00 | 2026-12-28 11:31:07 |                 799.00 |
|           8 | Nisha K         | 9876500010   | Basic 28 Days   |          199.00 | 2026-12-28 11:31:07 |                 244.00 |
+-------------+-----------------+--------------+-----------------+-----------------+---------------------+------------------------+
8 rows in set (0.00 sec)

-- Both views
mysql> SHOW FULL TABLES
    -> WHERE Table_type = 'VIEW';
+-------------------------+------------+
| Tables_in_telecomday9db | Table_type |
+-------------------------+------------+
| vw_prepaid_subscribers  | VIEW       |
| vw_recharge_summary     | VIEW       |
+-------------------------+------------+
2 rows in set (0.01 sec)
