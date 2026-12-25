-- Use a correlated subquery to list passengers whose fare is above the average fare of their flight.
mysql> SELECT
    ->     passenger_id,
    ->     flight_id,
    ->     fare
    -> FROM bookings b
    -> WHERE fare > (
    ->     SELECT AVG(fare)
    ->     FROM bookings
    ->     WHERE flight_id = b.flight_id
    -> );
+--------------+-----------+---------+
| passenger_id | flight_id | fare    |
+--------------+-----------+---------+
|            2 |       101 | 6000.00 |
|            3 |       101 | 6000.00 |
|            5 |       102 | 5500.00 |
|            6 |       102 | 5500.00 |
+--------------+-----------+---------+
4 rows in set (0.01 sec)
