-- Produce a ranked report of passengers by fare per flight using RANK and DENSE_RANK 
-- and explain the difference with tied fares.
mysql> SELECT
    ->     flight_id,
    ->     passenger_id,
    ->     fare,
    ->
    ->     RANK() OVER (
    ->         PARTITION BY flight_id
    ->         ORDER BY fare DESC
    ->     ) AS fare_rank,
    ->
    ->     DENSE_RANK() OVER (
    ->         PARTITION BY flight_id
    ->         ORDER BY fare DESC
    ->     ) AS dense_position
    ->
    -> FROM bookings;
+-----------+--------------+---------+-----------+----------------+
| flight_id | passenger_id | fare    | fare_rank | dense_position |
+-----------+--------------+---------+-----------+----------------+
|       101 |            2 | 6000.00 |         1 |              1 |
|       101 |            3 | 6000.00 |         1 |              1 |
|       101 |            1 | 5000.00 |         3 |              2 |
|       101 |            1 | 5000.00 |         3 |              2 |
|       101 |            2 | 5000.00 |         3 |              2 |
|       102 |            5 | 5500.00 |         1 |              1 |
|       102 |            6 | 5500.00 |         1 |              1 |
|       102 |            4 | 4500.00 |         3 |              2 |
+-----------+--------------+---------+-----------+----------------+
8 rows in set (0.02 sec)
