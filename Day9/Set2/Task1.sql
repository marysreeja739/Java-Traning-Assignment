-- Create vw_policy_due
mysql> USE InsuranceDay9DB;
Database changed
mysql> CREATE VIEW vw_policy_due AS
    -> SELECT
    ->     p.policy_id,
    ->     c.customer_name,
    ->     c.phone,
    ->     c.email,
    ->     p.policy_type,
    ->     p.renewal_date,
    ->     p.premium_due_date,
    ->     p.premium_amount,
    ->     p.policy_status
    -> FROM policies p
    -> JOIN customers c
    ->     ON p.customer_id = c.customer_id
    -> WHERE p.renewal_date BETWEEN CURDATE()
    -> AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM vw_policy_due;
+-----------+---------------+------------+-----------------+-------------+--------------+------------------+----------------+---------------+
| policy_id | customer_name | phone      | email           | policy_type | renewal_date | premium_due_date | premium_amount | policy_status |
+-----------+---------------+------------+-----------------+-------------+--------------+------------------+----------------+---------------+
|         1 | Arun          | 9876543210 | arun@gmail.com  | Health      | 2027-01-12   | 2027-01-12       |       12000.00 | ACTIVE        |
|         2 | Priya         | 9876543211 | priya@gmail.com | Life        | 2027-01-17   | 2027-01-17       |       18000.00 | ACTIVE        |
+-----------+---------------+------------+-----------------+-------------+--------------+------------------+----------------+---------------+
2 rows in set (0.00 sec)

\*
  The view does not display:
- national_id
- date_of_birth
- Customer address
This protects sensitive customer information from users who only need renewal details.
*/
