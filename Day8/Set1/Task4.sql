-- Rewrite the monthly statement with a CTE and use ROW_NUMBER and LAG to show every transaction with the previous balance.

mysql>
mysql> WITH MonthlyStatement AS
    -> (
    ->     SELECT *
    ->     FROM transactions
    ->     WHERE account_id = 101
    ->     AND MONTH(transaction_date) = 12
    -> )
    -> SELECT
    ->     transaction_id,
    ->     transaction_date,
    ->     amount,
    ->     transaction_type,
    ->     ROW_NUMBER() OVER (
    ->         ORDER BY transaction_date
    ->     ) AS row_num,
    ->     LAG(amount) OVER (
    ->         ORDER BY transaction_date
    ->     ) AS previous_amount
    ->
    -> FROM MonthlyStatement;
+----------------+------------------+---------+------------------+---------+-----------------+
| transaction_id | transaction_date | amount  | transaction_type | row_num | previous_amount |
+----------------+------------------+---------+------------------+---------+-----------------+
|              1 | 2026-12-01       | 1000.00 | CREDIT           |       1 |            NULL |
|              2 | 2026-12-05       |  500.00 | DEBIT            |       2 |         1000.00 |
|              3 | 2026-12-10       | 2000.00 | CREDIT           |       3 |          500.00 |
|              4 | 2026-12-15       |  300.00 | DEBIT            |       4 |         2000.00 |
|              5 | 2026-12-20       | 1000.00 | CREDIT           |       5 |          300.00 |
+----------------+------------------+---------+------------------+---------+-----------------+
5 rows in set (0.01 sec)
