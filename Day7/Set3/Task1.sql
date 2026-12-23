mysql> USE RetailReturnsDB;
Database changed
mysql>
mysql> -- 1. Products with return rate above 10%
mysql> SELECT
    ->     p.product_name,
    ->     SUM(si.quantity) AS total_sold,
    ->     COALESCE(SUM(r.return_quantity), 0) AS total_returned,
    ->     ROUND(
    ->         COALESCE(SUM(r.return_quantity), 0) * 100 / SUM(si.quantity),
    ->         2
    ->     ) AS return_rate
    -> FROM products p
    -> JOIN sale_items si
    -> ON p.product_id = si.product_id
    -> LEFT JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> GROUP BY p.product_id, p.product_name
    -> HAVING return_rate > 10;
+--------------+------------+----------------+-------------+
| product_name | total_sold | total_returned | return_rate |
+--------------+------------+----------------+-------------+
| Laptop       |         30 |              5 |       16.67 |
| Mobile       |         45 |              9 |       20.00 |
| Headphones   |         40 |              7 |       17.50 |
+--------------+------------+----------------+-------------+
3 rows in set (0.03 sec)

mysql>
mysql>
mysql> -- 2. Customers who have returned products
mysql> SELECT DISTINCT
    ->     c.customer_name
    -> FROM customers c
    -> JOIN sales s
    -> ON c.customer_id = s.customer_id
    -> JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id;
+---------------+
| customer_name |
+---------------+
| Anu           |
| Bala          |
| Charan        |
| Deepa         |
| Elango        |
| Farah         |
| Gokul         |
+---------------+
7 rows in set (0.01 sec)

mysql>
mysql>
mysql> -- 3. Customers who have returns but no refunds
mysql> SELECT DISTINCT
    ->     c.customer_name
    -> FROM customers c
    -> JOIN sales s
    -> ON c.customer_id = s.customer_id
    -> JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> LEFT JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> WHERE rf.refund_id IS NULL;
+---------------+
| customer_name |
+---------------+
| Charan        |
| Deepa         |
| Farah         |
| Bala          |
+---------------+
4 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 4. Store with the highest refund value
mysql> SELECT
    ->     st.store_name,
    ->     SUM(rf.refund_amount) AS total_refund
    -> FROM stores st
    -> JOIN sales s
    -> ON st.store_id = s.store_id
    -> JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> GROUP BY st.store_id, st.store_name
    -> ORDER BY total_refund DESC
    -> LIMIT 1;
+---------------+--------------+
| store_name    | total_refund |
+---------------+--------------+
| Chennai Store |    250000.00 |
+---------------+--------------+
1 row in set (0.00 sec)

mysql>
mysql>
mysql> -- 5. Employees and their managers
mysql> SELECT
    ->     e.employee_name AS employee,
    ->     m.employee_name AS manager
    -> FROM employees e
    -> LEFT JOIN employees m
    -> ON e.manager_id = m.employee_id;
+----------+---------+
| employee | manager |
+----------+---------+
| Arun     | NULL    |
| Priya    | Arun    |
| Kumar    | Arun    |
| Divya    | NULL    |
| Ravi     | Divya   |
| Meena    | NULL    |
| Suresh   | Meena   |
+----------+---------+
7 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 6. Total number of returns for each product
mysql> SELECT
    ->     p.product_name,
    ->     COUNT(r.return_id) AS total_returns
    -> FROM products p
    -> LEFT JOIN sale_items si
    -> ON p.product_id = si.product_id
    -> LEFT JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> GROUP BY p.product_id, p.product_name;
+--------------+---------------+
| product_name | total_returns |
+--------------+---------------+
| Laptop       |             4 |
| Mobile       |             3 |
| Headphones   |             2 |
| Shoes        |             1 |
| Watch        |             1 |
| Bag          |             0 |
+--------------+---------------+
6 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 7. Total refund amount for each customer
mysql> SELECT
    ->     c.customer_name,
    ->     COALESCE(SUM(rf.refund_amount), 0) AS total_refund
    -> FROM customers c
    -> LEFT JOIN sales s
    -> ON c.customer_id = s.customer_id
    -> LEFT JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> LEFT JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> LEFT JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> GROUP BY c.customer_id, c.customer_name;
+---------------+--------------+
| customer_name | total_refund |
+---------------+--------------+
| Anu           |    250000.00 |
| Bala          |      4000.00 |
| Charan        |     15000.00 |
| Deepa         |         0.00 |
| Elango        |     10000.00 |
| Farah         |         0.00 |
| Gokul         |      9000.00 |
+---------------+--------------+
7 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 8. Total number of returns for each store
mysql> SELECT
    ->     st.store_name,
    ->     COUNT(r.return_id) AS total_returns
    -> FROM stores st
    -> LEFT JOIN sales s
    -> ON st.store_id = s.store_id
    -> LEFT JOIN sale_items si
    -> ON s.sale_id = si.sale_id
    -> LEFT JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> GROUP BY st.store_id, st.store_name;
+-----------------+---------------+
| store_name      | total_returns |
+-----------------+---------------+
| Chennai Store   |             3 |
| Madurai Store   |             2 |
| Bangalore Store |             3 |
| Mumbai Store    |             2 |
| Pune Store      |             1 |
+-----------------+---------------+
5 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 9. Products with total refund greater than 20000
mysql> SELECT
    ->     p.product_name,
    ->     SUM(rf.refund_amount) AS total_refund
    -> FROM products p
    -> JOIN sale_items si
    -> ON p.product_id = si.product_id
    -> JOIN returns r
    -> ON si.sale_item_id = r.sale_item_id
    -> JOIN refunds rf
    -> ON r.return_id = rf.return_id
    -> GROUP BY p.product_id, p.product_name
    -> HAVING SUM(rf.refund_amount) > 20000;
+--------------+--------------+
| product_name | total_refund |
+--------------+--------------+
| Laptop       |    150000.00 |
| Mobile       |    100000.00 |
+--------------+--------------+
2 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 10. Employees who processed refunds and their total refund value
mysql> SELECT
    ->     e.employee_name,
    ->     SUM(rf.refund_amount) AS total_refund
    -> FROM employees e
    -> JOIN refunds rf
    -> ON e.employee_id = rf.processed_by_employee_id
    -> GROUP BY e.employee_id, e.employee_name;
+---------------+--------------+
| employee_name | total_refund |
+---------------+--------------+
| Priya         |    115000.00 |
| Kumar         |    100000.00 |
| Ravi          |     13000.00 |
| Suresh        |     10000.00 |
+---------------+--------------+
4 rows in set (0.00 sec)
