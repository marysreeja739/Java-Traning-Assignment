mysql> USE LogisticsDB;
Database changed
mysql>
mysql> -- 1. Display all shipments with customer names
mysql> SELECT
    ->     s.shipment_id,
    ->     c.customer_name,
    ->     s.shipping_cost
    -> FROM shipments s
    -> INNER JOIN customers c
    -> ON s.customer_id = c.customer_id;
+-------------+---------------+---------------+
| shipment_id | customer_name | shipping_cost |
+-------------+---------------+---------------+
|         101 | Arun          |        500.00 |
|         104 | Arun          |        450.00 |
|         111 | Arun          |        550.00 |
|         102 | Priya         |        300.00 |
|         107 | Priya         |        350.00 |
|         112 | Priya         |        650.00 |
|         103 | Kumar         |        700.00 |
|         108 | Kumar         |        800.00 |
|         105 | Divya         |        250.00 |
|         109 | Divya         |        400.00 |
|         106 | Ravi          |        600.00 |
|         110 | Ravi          |        900.00 |
+-------------+---------------+---------------+
12 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 2. Display shipment details with carrier names
mysql> SELECT
    ->     s.shipment_id,
    ->     c.carrier_name,
    ->     s.shipping_cost
    -> FROM shipments s
    -> INNER JOIN carriers c
    -> ON s.carrier_id = c.carrier_id;
+-------------+----------------------+---------------+
| shipment_id | carrier_name         | shipping_cost |
+-------------+----------------------+---------------+
|         101 | BlueDart             |        500.00 |
|         103 | BlueDart             |        700.00 |
|         107 | BlueDart             |        350.00 |
|         111 | BlueDart             |        550.00 |
|         102 | DTDC                 |        300.00 |
|         105 | DTDC                 |        250.00 |
|         110 | DTDC                 |        900.00 |
|         104 | Delhivery            |        450.00 |
|         106 | Delhivery            |        600.00 |
|         109 | Delhivery            |        400.00 |
|         108 | Professional Courier |        800.00 |
|         112 | Professional Courier |        650.00 |
+-------------+----------------------+---------------+
12 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 3. Find shipments delayed by more than two days with carrier names
mysql> SELECT
    ->     s.shipment_id,
    ->     c.carrier_name,
    ->     s.expected_date,
    ->     s.delivery_date,
    ->     DATEDIFF(s.delivery_date, s.expected_date) AS delay_days
    -> FROM shipments s
    -> INNER JOIN carriers c
    -> ON s.carrier_id = c.carrier_id
    -> WHERE DATEDIFF(s.delivery_date, s.expected_date) > 2;
+-------------+----------------------+---------------+---------------+------------+
| shipment_id | carrier_name         | expected_date | delivery_date | delay_days |
+-------------+----------------------+---------------+---------------+------------+
|         103 | BlueDart             | 2026-12-05    | 2026-12-08    |          3 |
|         110 | DTDC                 | 2026-12-12    | 2026-12-15    |          3 |
|         108 | Professional Courier | 2026-12-10    | 2026-12-13    |          3 |
|         112 | Professional Courier | 2026-12-14    | 2026-12-17    |          3 |
+-------------+----------------------+---------------+---------------+------------+
4 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 4. Display all hubs and their outbound shipments
mysql> SELECT
    ->     h.hub_name,
    ->     s.shipment_id
    -> FROM hubs h
    -> LEFT JOIN shipments s
    -> ON h.hub_id = s.source_hub_id;
+----------------+-------------+
| hub_name       | shipment_id |
+----------------+-------------+
| Chennai Hub    |         101 |
| Chennai Hub    |         104 |
| Chennai Hub    |         111 |
| Madurai Hub    |         102 |
| Madurai Hub    |         107 |
| Madurai Hub    |         112 |
| Coimbatore Hub |         103 |
| Coimbatore Hub |         108 |
| Salem Hub      |         105 |
| Salem Hub      |         109 |
| Trichy Hub     |         106 |
| Trichy Hub     |         110 |
| Erode Hub      |        NULL |
+----------------+-------------+
13 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 5. Find hubs with no outbound shipments
mysql> SELECT
    ->     h.hub_id,
    ->     h.hub_name
    -> FROM hubs h
    -> LEFT JOIN shipments s
    -> ON h.hub_id = s.source_hub_id
    -> WHERE s.shipment_id IS NULL;
+--------+-----------+
| hub_id | hub_name  |
+--------+-----------+
|      6 | Erode Hub |
+--------+-----------+
1 row in set (0.00 sec)

mysql>
mysql>
mysql> -- 6. Display shipment details with destination hub names
mysql> SELECT
    ->     s.shipment_id,
    ->     h.hub_name AS destination_hub
    -> FROM shipments s
    -> INNER JOIN hubs h
    -> ON s.destination_hub_id = h.hub_id;
+-------------+-----------------+
| shipment_id | destination_hub |
+-------------+-----------------+
|         103 | Chennai Hub     |
|         106 | Chennai Hub     |
|         101 | Madurai Hub     |
|         105 | Madurai Hub     |
|         108 | Madurai Hub     |
|         102 | Coimbatore Hub  |
|         109 | Coimbatore Hub  |
|         111 | Coimbatore Hub  |
|         104 | Salem Hub       |
|         110 | Salem Hub       |
|         112 | Salem Hub       |
|         107 | Trichy Hub      |
+-------------+-----------------+
12 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 7. Display all hubs and their incoming shipments
mysql> SELECT
    ->     h.hub_name,
    ->     s.shipment_id
    -> FROM shipments s
    -> RIGHT JOIN hubs h
    -> ON s.destination_hub_id = h.hub_id;
+----------------+-------------+
| hub_name       | shipment_id |
+----------------+-------------+
| Chennai Hub    |         103 |
| Chennai Hub    |         106 |
| Madurai Hub    |         101 |
| Madurai Hub    |         105 |
| Madurai Hub    |         108 |
| Coimbatore Hub |         102 |
| Coimbatore Hub |         109 |
| Coimbatore Hub |         111 |
| Salem Hub      |         104 |
| Salem Hub      |         110 |
| Salem Hub      |         112 |
| Trichy Hub     |         107 |
| Erode Hub      |        NULL |
+----------------+-------------+
13 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 8. Display employees with their supervisor names
mysql> SELECT
    ->     e.employee_name AS employee,
    ->     m.employee_name AS supervisor
    -> FROM employees e
    -> LEFT JOIN employees m
    -> ON e.supervisor_id = m.employee_id;
+----------+------------+
| employee | supervisor |
+----------+------------+
| Ramesh   | NULL       |
| Suresh   | Ramesh     |
| Anitha   | Ramesh     |
| Vijay    | Suresh     |
| Meena    | Suresh     |
| Karthik  | Anitha     |
+----------+------------+
6 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 9. Display shipment details with delivery event descriptions
mysql> SELECT
    ->     s.shipment_id,
    ->     d.event_description,
    ->     d.event_date
    -> FROM shipments s
    -> INNER JOIN delivery_events d
    -> ON s.shipment_id = d.shipment_id;
+-------------+---------------------+------------+
| shipment_id | event_description   | event_date |
+-------------+---------------------+------------+
|         101 | Shipment Dispatched | 2026-12-01 |
|         101 | Shipment Delivered  | 2026-12-04 |
|         104 | Shipment Dispatched | 2026-12-04 |
|         104 | Shipment Delivered  | 2026-12-07 |
|         111 | Shipment Delivered  | 2026-12-12 |
|         102 | Shipment Dispatched | 2026-12-02 |
|         102 | Shipment Delivered  | 2026-12-04 |
|         107 | Shipment Delivered  | 2026-12-08 |
|         112 | Shipment Delayed    | 2026-12-16 |
|         112 | Shipment Delivered  | 2026-12-17 |
|         103 | Shipment Dispatched | 2026-12-03 |
|         103 | Shipment Delayed    | 2026-12-06 |
|         103 | Shipment Delivered  | 2026-12-08 |
|         108 | Shipment Delayed    | 2026-12-11 |
|         108 | Shipment Delivered  | 2026-12-13 |
|         105 | Shipment Delivered  | 2026-12-06 |
|         109 | Shipment Delivered  | 2026-12-10 |
|         106 | Shipment Delayed    | 2026-12-09 |
|         106 | Shipment Delivered  | 2026-12-10 |
|         110 | Shipment Delayed    | 2026-12-14 |
|         110 | Shipment Delivered  | 2026-12-15 |
+-------------+---------------------+------------+
21 rows in set (0.00 sec)

mysql>
mysql>
mysql> -- 10. Display all customers and their shipment details,
mysql> -- including customers without shipments
mysql> SELECT
    ->     c.customer_name,
    ->     s.shipment_id,
    ->     s.shipping_cost
    -> FROM customers c
    -> LEFT JOIN shipments s
    -> ON c.customer_id = s.customer_id;
+---------------+-------------+---------------+
| customer_name | shipment_id | shipping_cost |
+---------------+-------------+---------------+
| Arun          |         101 |        500.00 |
| Arun          |         104 |        450.00 |
| Arun          |         111 |        550.00 |
| Priya         |         102 |        300.00 |
| Priya         |         107 |        350.00 |
| Priya         |         112 |        650.00 |
| Kumar         |         103 |        700.00 |
| Kumar         |         108 |        800.00 |
| Divya         |         105 |        250.00 |
| Divya         |         109 |        400.00 |
| Ravi          |         106 |        600.00 |
| Ravi          |         110 |        900.00 |
+---------------+-------------+---------------+
12 rows in set (0.00 sec)
