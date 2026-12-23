mysql> USE LogisticsDB;
Database changed
mysql>
mysql> -- 1. Find customers who shipped to every hub using IN
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id IN (
    ->     SELECT customer_id
    ->     FROM shipments
    ->     GROUP BY customer_id
    ->     HAVING COUNT(DISTINCT destination_hub_id) = (
    ->         SELECT COUNT(*)
    ->         FROM hubs
    ->     )
    -> );
Empty set (0.04 sec)

mysql>
mysql>
mysql> -- 2. Find customers who have shipped at least once using EXISTS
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
mysql>
mysql> -- 3. Find carriers whose average delay is greater than ANY shipment delay
mysql> SELECT carrier_name
    -> FROM carriers
    -> WHERE carrier_id IN (
    ->     SELECT carrier_id
    ->     FROM shipments
    ->     GROUP BY carrier_id
    ->     HAVING AVG(
    ->         DATEDIFF(delivery_date, expected_date)
    ->     ) > ANY (
    ->         SELECT DATEDIFF(delivery_date, expected_date)
    ->         FROM shipments
    ->     )
    -> );
+----------------------+
| carrier_name         |
+----------------------+
| BlueDart             |
| DTDC                 |
| Delhivery            |
| Professional Courier |
+----------------------+
4 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 4. Find carriers whose average delay is greater than ALL shipment delays
mysql> SELECT carrier_name
    -> FROM carriers
    -> WHERE carrier_id IN (
    ->     SELECT carrier_id
    ->     FROM shipments
    ->     GROUP BY carrier_id
    ->     HAVING AVG(
    ->         DATEDIFF(delivery_date, expected_date)
    ->     ) > ALL (
    ->         SELECT DATEDIFF(delivery_date, expected_date)
    ->         FROM shipments
    ->     )
    -> );
Empty set (0.00 sec)

mysql>
mysql>
mysql> -- 5. Find customers who shipped to Chennai Hub using IN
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
