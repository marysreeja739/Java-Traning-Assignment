mysql> USE LogisticsDB;
Database changed
mysql>
mysql> -- 1. Customers who have shipped at least once
mysql>
mysql> -- Using EXISTS subquery
mysql> SELECT customer_name
    -> FROM customers c
    -> WHERE EXISTS (
    ->     SELECT shipment_id
    ->     FROM shipments s
    ->     WHERE s.customer_id = c.customer_id
    -> );
+---------------+
| customer_name |
+---------------+
| Arun          |
| Priya         |
| Kumar         |
| Divya         |
| Ravi          |
+---------------+
5 rows in set (0.00 sec)

mysql>
mysql> -- Using INNER JOIN
mysql> SELECT DISTINCT
    ->     c.customer_name
    -> FROM customers c
    -> INNER JOIN shipments s
    -> ON c.customer_id = s.customer_id;
+---------------+
| customer_name |
+---------------+
| Arun          |
| Priya         |
| Kumar         |
| Divya         |
| Ravi          |
+---------------+
5 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 2. Customers who shipped to Chennai Hub
mysql>
mysql> -- Using IN subquery
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id IN (
    ->     SELECT customer_id
    ->     FROM shipments
    ->     WHERE destination_hub_id IN (
    ->         SELECT hub_id
    ->         FROM hubs
    ->         WHERE hub_name = 'Chennai Hub'
    ->     )
    -> );
+---------------+
| customer_name |
+---------------+
| Kumar         |
| Ravi          |
+---------------+
2 rows in set (0.00 sec)

mysql>
mysql> -- Using INNER JOIN
mysql> SELECT DISTINCT
    ->     c.customer_name
    -> FROM customers c
    -> INNER JOIN shipments s
    -> ON c.customer_id = s.customer_id
    -> INNER JOIN hubs h
    -> ON s.destination_hub_id = h.hub_id
    -> WHERE h.hub_name = 'Chennai Hub';
+---------------+
| customer_name |
+---------------+
| Kumar         |
| Ravi          |
+---------------+
2 rows in set (0.00 sec)

/*
1. Which form is more readable?
- EXISTS subquery: More readable when checking whether a customer has shipped at least once.
- JOIN: More readable when retrieving details from multiple tables, such as customer names, shipment details and hub names.
2. Which form is faster?
- Both JOIN and subquery can perform efficiently.
- For our small sample dataset (5 customers and 12 shipments), the performance difference is negligible.
- MySQL can optimize both queries, so we cannot claim one is faster without measuring execution time.
*/
