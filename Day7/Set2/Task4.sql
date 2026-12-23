-- Find branches whose highest loan is greater than the average of all branch maximums

mysql> SELECT
    ->     b.branch_name,
    ->     MAX(l.loan_amount) AS highest_loan
    -> FROM branches b
    -> JOIN loans l
    -> ON b.branch_id = l.branch_id
    -> GROUP BY b.branch_id, b.branch_name
    -> HAVING MAX(l.loan_amount) > (
    ->     SELECT AVG(branch_max)
    ->     FROM (
    ->         SELECT MAX(loan_amount) AS branch_max
    ->         FROM loans
    ->         GROUP BY branch_id
    ->     ) AS branch_data
    -> );
+---------------+--------------+
| branch_name   | highest_loan |
+---------------+--------------+
| Salem Branch  |    900000.00 |
| Trichy Branch |    800000.00 |
+---------------+--------------+
2 rows in set (0.01 sec)
