mysql> USE BankLoanDB;
Database changed
mysql>
mysql> -- 1. Display all loans with customer names
mysql> -- INNER JOIN
mysql>
mysql> SELECT
    ->     l.loan_id,
    ->     c.customer_name,
    ->     l.loan_amount
    -> FROM loans l
    -> INNER JOIN customers c
    -> ON l.customer_id = c.customer_id;
+---------+---------------+-------------+
| loan_id | customer_name | loan_amount |
+---------+---------------+-------------+
|     101 | Arun          |   500000.00 |
|     104 | Arun          |   400000.00 |
|     102 | Priya         |   300000.00 |
|     107 | Priya         |   350000.00 |
|     103 | Kumar         |   700000.00 |
|     109 | Kumar         |   450000.00 |
|     105 | Divya         |   250000.00 |
|     110 | Divya         |   900000.00 |
|     106 | Ravi          |   600000.00 |
|     111 | Ravi          |   550000.00 |
|     108 | Meena         |   800000.00 |
|     112 | Suresh        |   650000.00 |
+---------+---------------+-------------+
12 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 2. Display loan details with branch names
mysql> -- INNER JOIN
mysql>
mysql> SELECT
    ->     l.loan_id,
    ->     b.branch_name,
    ->     l.loan_amount
    -> FROM loans l
    -> INNER JOIN branches b
    -> ON l.branch_id = b.branch_id;
+---------+---------------------+-------------+
| loan_id | branch_name         | loan_amount |
+---------+---------------------+-------------+
|     101 | Chennai Main Branch |   500000.00 |
|     106 | Chennai Main Branch |   600000.00 |
|     109 | Chennai Main Branch |   450000.00 |
|     102 | Madurai Branch      |   300000.00 |
|     104 | Madurai Branch      |   400000.00 |
|     111 | Madurai Branch      |   550000.00 |
|     103 | Coimbatore Branch   |   700000.00 |
|     107 | Coimbatore Branch   |   350000.00 |
|     112 | Coimbatore Branch   |   650000.00 |
|     105 | Salem Branch        |   250000.00 |
|     110 | Salem Branch        |   900000.00 |
|     108 | Trichy Branch       |   800000.00 |
+---------+---------------------+-------------+
12 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 3. Find loans overdue by more than three instalments
mysql> -- INNER JOIN
mysql>
mysql> SELECT
    ->     l.loan_id,
    ->     c.customer_name,
    ->     COUNT(r.repayment_id) AS paid_instalments
    -> FROM loans l
    -> INNER JOIN customers c
    -> ON l.customer_id = c.customer_id
    -> LEFT JOIN repayments r
    -> ON l.loan_id = r.loan_id
    -> AND r.payment_status = 'Paid'
    -> GROUP BY l.loan_id, c.customer_name
    -> HAVING COUNT(r.repayment_id) = 0;
Empty set (0.00 sec)

mysql>
mysql>
mysql> -- 4. Find customers who have loans in more than one branch
mysql> -- INNER JOIN
mysql>
mysql> SELECT
    ->     c.customer_name,
    ->     COUNT(DISTINCT l.branch_id) AS branch_count
    -> FROM customers c
    -> INNER JOIN loans l
    -> ON c.customer_id = l.customer_id
    -> GROUP BY c.customer_id, c.customer_name
    -> HAVING COUNT(DISTINCT l.branch_id) > 1;
+---------------+--------------+
| customer_name | branch_count |
+---------------+--------------+
| Arun          |            2 |
| Priya         |            2 |
| Kumar         |            2 |
| Ravi          |            2 |
+---------------+--------------+
4 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 5. Display all branches and their loan details
mysql> -- LEFT JOIN
mysql>
mysql> SELECT
    ->     b.branch_name,
    ->     l.loan_id,
    ->     l.loan_amount
    -> FROM branches b
    -> LEFT JOIN loans l
    -> ON b.branch_id = l.branch_id;
+---------------------+---------+-------------+
| branch_name         | loan_id | loan_amount |
+---------------------+---------+-------------+
| Chennai Main Branch |     101 |   500000.00 |
| Chennai Main Branch |     106 |   600000.00 |
| Chennai Main Branch |     109 |   450000.00 |
| Madurai Branch      |     102 |   300000.00 |
| Madurai Branch      |     104 |   400000.00 |
| Madurai Branch      |     111 |   550000.00 |
| Coimbatore Branch   |     103 |   700000.00 |
| Coimbatore Branch   |     107 |   350000.00 |
| Coimbatore Branch   |     112 |   650000.00 |
| Salem Branch        |     105 |   250000.00 |
| Salem Branch        |     110 |   900000.00 |
| Trichy Branch       |     108 |   800000.00 |
| Erode Branch        |    NULL |        NULL |
+---------------------+---------+-------------+
13 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 6. Find branches with no loans
mysql> -- LEFT JOIN
mysql>
mysql> SELECT
    ->     b.branch_id,
    ->     b.branch_name
    -> FROM branches b
    -> LEFT JOIN loans l
    -> ON b.branch_id = l.branch_id
    -> WHERE l.loan_id IS NULL;
+-----------+--------------+
| branch_id | branch_name  |
+-----------+--------------+
|         6 | Erode Branch |
+-----------+--------------+
1 row in set (0.00 sec)

mysql>
mysql>
mysql> -- 7. Display all loans with their repayment details
mysql> -- RIGHT JOIN
mysql>
mysql> SELECT
    ->     l.loan_id,
    ->     r.repayment_id,
    ->     r.repayment_amount,
    ->     r.repayment_date
    -> FROM repayments r
    -> RIGHT JOIN loans l
    -> ON r.loan_id = l.loan_id;
+---------+--------------+------------------+----------------+
| loan_id | repayment_id | repayment_amount | repayment_date |
+---------+--------------+------------------+----------------+
|     101 |            1 |         10000.00 | 2026-08-01     |
|     101 |            2 |         10000.00 | 2026-09-01     |
|     101 |            3 |         10000.00 | 2026-10-01     |
|     101 |            4 |         10000.00 | 2026-11-01     |
|     104 |           10 |          9000.00 | 2026-07-15     |
|     104 |           11 |          9000.00 | 2026-08-15     |
|     102 |            5 |          8000.00 | 2026-08-05     |
|     102 |            6 |          8000.00 | 2026-09-05     |
|     107 |           15 |          8500.00 | 2026-09-01     |
|     103 |            7 |         12000.00 | 2026-07-10     |
|     103 |            8 |         12000.00 | 2026-08-10     |
|     103 |            9 |         12000.00 | 2026-09-10     |
|     109 |           17 |          9500.00 | 2026-08-10     |
|     105 |           12 |          7000.00 | 2026-08-20     |
|     110 |           18 |         16000.00 | 2026-07-15     |
|     106 |           13 |         11000.00 | 2026-07-25     |
|     106 |           14 |         11000.00 | 2026-08-25     |
|     111 |           19 |         10000.00 | 2026-08-20     |
|     108 |           16 |         15000.00 | 2026-07-05     |
|     112 |           20 |         12000.00 | 2026-09-10     |
+---------+--------------+------------------+----------------+
20 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 8. Find guarantors who are also borrowers
mysql> -- SELF JOIN
mysql>
mysql> SELECT DISTINCT
    ->     g.guarantor_customer_id,
    ->     c.customer_name AS guarantor_name
    -> FROM guarantors g
    -> INNER JOIN loans l
    -> ON g.guarantor_customer_id = l.customer_id
    -> INNER JOIN customers c
    -> ON g.guarantor_customer_id = c.customer_id;
+-----------------------+----------------+
| guarantor_customer_id | guarantor_name |
+-----------------------+----------------+
|                     1 | Arun           |
|                     2 | Priya          |
|                     3 | Kumar          |
|                     4 | Divya          |
|                     5 | Ravi           |
|                     6 | Meena          |
+-----------------------+----------------+
6 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 9. Display customer names, loan amounts and repayment amounts
mysql> -- INNER JOIN
mysql>
mysql> SELECT
    ->     c.customer_name,
    ->     l.loan_id,
    ->     l.loan_amount,
    ->     r.repayment_amount
    -> FROM customers c
    -> INNER JOIN loans l
    -> ON c.customer_id = l.customer_id
    -> INNER JOIN repayments r
    -> ON l.loan_id = r.loan_id;
+---------------+---------+-------------+------------------+
| customer_name | loan_id | loan_amount | repayment_amount |
+---------------+---------+-------------+------------------+
| Arun          |     101 |   500000.00 |         10000.00 |
| Arun          |     101 |   500000.00 |         10000.00 |
| Arun          |     101 |   500000.00 |         10000.00 |
| Arun          |     101 |   500000.00 |         10000.00 |
| Arun          |     104 |   400000.00 |          9000.00 |
| Arun          |     104 |   400000.00 |          9000.00 |
| Priya         |     102 |   300000.00 |          8000.00 |
| Priya         |     102 |   300000.00 |          8000.00 |
| Priya         |     107 |   350000.00 |          8500.00 |
| Kumar         |     103 |   700000.00 |         12000.00 |
| Kumar         |     103 |   700000.00 |         12000.00 |
| Kumar         |     103 |   700000.00 |         12000.00 |
| Kumar         |     109 |   450000.00 |          9500.00 |
| Divya         |     105 |   250000.00 |          7000.00 |
| Divya         |     110 |   900000.00 |         16000.00 |
| Ravi          |     106 |   600000.00 |         11000.00 |
| Ravi          |     106 |   600000.00 |         11000.00 |
| Ravi          |     111 |   550000.00 |         10000.00 |
| Meena         |     108 |   800000.00 |         15000.00 |
| Suresh        |     112 |   650000.00 |         12000.00 |
+---------------+---------+-------------+------------------+
20 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 10. Display all customers and their loan details,
mysql> -- including customers without loans
mysql> -- LEFT JOIN
mysql>
mysql> SELECT
    ->     c.customer_name,
    ->     l.loan_id,
    ->     l.loan_amount
    -> FROM customers c
    -> LEFT JOIN loans l
    -> ON c.customer_id = l.customer_id;
+---------------+---------+-------------+
| customer_name | loan_id | loan_amount |
+---------------+---------+-------------+
| Arun          |     101 |   500000.00 |
| Arun          |     104 |   400000.00 |
| Priya         |     102 |   300000.00 |
| Priya         |     107 |   350000.00 |
| Kumar         |     103 |   700000.00 |
| Kumar         |     109 |   450000.00 |
| Divya         |     105 |   250000.00 |
| Divya         |     110 |   900000.00 |
| Ravi          |     106 |   600000.00 |
| Ravi          |     111 |   550000.00 |
| Meena         |     108 |   800000.00 |
| Suresh        |     112 |   650000.00 |
+---------------+---------+-------------+
12 rows in set (0.00 sec)
