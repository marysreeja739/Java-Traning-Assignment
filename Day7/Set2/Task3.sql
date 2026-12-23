mysql> -- 1. Customers who have a loan and at least one repayment
mysql> -- using EXISTS
mysql>
mysql> SELECT customer_name
    -> FROM customers c
    -> WHERE EXISTS (
    ->     SELECT loan_id
    ->     FROM loans l
    ->     WHERE l.customer_id = c.customer_id
    -> );
+---------------+
| customer_name |
+---------------+
| Arun          |
| Priya         |
| Kumar         |
| Divya         |
| Ravi          |
| Meena         |
| Suresh        |
+---------------+
7 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 2. Customers who have a loan but no repayment
mysql> -- in the last 60 days using EXISTS and NOT EXISTS
mysql>
mysql> SELECT customer_name
    -> FROM customers c
    -> WHERE EXISTS (
    ->     SELECT loan_id
    ->     FROM loans l
    ->     WHERE l.customer_id = c.customer_id
    -> )
    -> AND NOT EXISTS (
    ->     SELECT repayment_id
    ->     FROM repayments r
    ->     JOIN loans l ON r.loan_id = l.loan_id
    ->     WHERE l.customer_id = c.customer_id
    ->     AND r.repayment_date >= CURDATE() - INTERVAL 60 DAY
    ->     AND r.payment_status = 'Paid'
    -> );
+---------------+
| customer_name |
+---------------+
| Priya         |
| Kumar         |
| Divya         |
| Ravi          |
| Meena         |
| Suresh        |
+---------------+
6 rows in set (0.00 sec)
