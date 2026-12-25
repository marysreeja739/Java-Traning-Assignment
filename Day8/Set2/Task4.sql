-- Rewrite the report as a CTE and add a running total of revenue per flight 
-- using SUM() OVER (PARTITION BY ... ORDER BY ...).
mysql> WITH FlightReport AS
    -> (
    ->     SELECT
    ->         flight_id,
    ->         passenger_id,
    ->         fare
    ->     FROM bookings
    -> )
    ->
    -> SELECT
    ->     flight_id,
    ->     passenger_id,
    ->     fare,
    ->
    ->     SUM(fare) OVER (
    ->         PARTITION BY flight_id
    ->         ORDER BY fare DESC
    ->     ) AS total_revenue
    ->
    -> FROM FlightReport;
+-----------+--------------+---------+---------------+
| flight_id | passenger_id | fare    | total_revenue |
+-----------+--------------+---------+---------------+
|       101 |            2 | 6000.00 |      12000.00 |
|       101 |            3 | 6000.00 |      12000.00 |
|       101 |            1 | 5000.00 |      27000.00 |
|       101 |            1 | 5000.00 |      27000.00 |
|       101 |            2 | 5000.00 |      27000.00 |
|       102 |            5 | 5500.00 |      11000.00 |
|       102 |            6 | 5500.00 |      11000.00 |
|       102 |            4 | 4500.00 |      15500.00 |
+-----------+--------------+---------+---------------+
8 rows in set (0.01 sec)
