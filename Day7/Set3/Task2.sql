-- 1. Using NOT IN (NULL problem)
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id NOT IN (
    ->     SELECT s.customer_id
    ->     FROM sales s
    ->     JOIN sale_items si ON s.sale_id = si.sale_id
    ->     JOIN returns r ON si.sale_item_id = r.sale_item_id
    ->     JOIN refunds rf ON r.return_id = rf.return_id
    ->     WHERE rf.processed_by_employee_id IS NULL
    -> );
+---------------+
| customer_name |
+---------------+
| Bala          |
| Charan        |
| Deepa         |
| Elango        |
| Farah         |
| Gokul         |
+---------------+
6 rows in set (0.01 sec)

-- 2. Using NOT EXISTS
mysql> SELECT c.customer_name
    -> FROM customers c
    -> WHERE NOT EXISTS (
    ->     SELECT 1
    ->     FROM sales s
    ->     JOIN sale_items si ON s.sale_id = si.sale_id
    ->     JOIN returns r ON si.sale_item_id = r.sale_item_id
    ->     JOIN refunds rf ON r.return_id = rf.return_id
    ->     WHERE s.customer_id = c.customer_id
    ->     AND rf.processed_by_employee_id IS NULL
    -> );
+---------------+
| customer_name |
+---------------+
| Bala          |
| Charan        |
| Deepa         |
| Elango        |
| Farah         |
| Gokul         |
+---------------+
6 rows in set (0.00 sec)

/*
- NOT IN compares a customer ID against all values returned by the subquery. A NULL can make the comparison UNKNOWN.
- NOT EXISTS checks whether a matching record exists for each customer.
- If no matching record exists, that customer is displayed.
- SELECT 1 simply checks for the existence of a row.
*/
