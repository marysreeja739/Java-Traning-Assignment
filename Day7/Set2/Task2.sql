-- Using a correlated subquery.
mysql> SELECT
    ->     c.customer_name,
    ->     l.branch_id,
    ->     SUM(l.loan_amount) AS total_loan
    -> FROM customers c
    -> JOIN loans l
    -> ON c.customer_id = l.customer_id
    -> GROUP BY c.customer_id, c.customer_name, l.branch_id
    -> HAVING SUM(l.loan_amount) > (
    ->     SELECT AVG(l2.loan_amount)
    ->     FROM loans l2
    ->     WHERE l2.branch_id = l.branch_id
    -> );
+---------------+-----------+------------+
| customer_name | branch_id | total_loan |
+---------------+-----------+------------+
| Kumar         |         3 |  700000.00 |
| Divya         |         4 | 1150000.00 |
| Ravi          |         1 |  600000.00 |
| Ravi          |         2 |  550000.00 |
| Suresh        |         3 |  650000.00 |
+---------------+-----------+------------+
5 rows in set (0.00 sec)


-- Using an uncorrelated subquery.
SELECT
mysql> SELECT
    ->     c.customer_name,
    ->     SUM(l.loan_amount) AS total_loan
    -> FROM customers c
    -> INNER JOIN loans l
    -> ON c.customer_id = l.customer_id
    -> GROUP BY c.customer_id, c.customer_name
    -> HAVING SUM(l.loan_amount) > (
    ->     SELECT AVG(loan_amount)
    ->     FROM loans
    -> );
+---------------+------------+
| customer_name | total_loan |
+---------------+------------+
| Arun          |  900000.00 |
| Priya         |  650000.00 |
| Kumar         | 1150000.00 |
| Divya         | 1150000.00 |
| Ravi          | 1150000.00 |
| Meena         |  800000.00 |
| Suresh        |  650000.00 |
+---------------+------------+
7 rows in set (0.00 sec)
