mysql> USE AirlineDB;
Database changed
mysql>
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Check and lock the seat
mysql> SELECT * FROM seats
    -> WHERE seat_id = 4
    -> AND seat_status = 'AVAILABLE'
    -> FOR UPDATE;
+---------+-----------+-------------+-------------+
| seat_id | flight_id | seat_number | seat_status |
+---------+-----------+-------------+-------------+
|       4 |       101 | A4          | AVAILABLE   |
+---------+-----------+-------------+-------------+
1 row in set (0.00 sec)

mysql>
mysql> -- Insert booking details
mysql> INSERT INTO bookings
    -> VALUES (7, 1, 101, 4, 5000, '2026-12-25');
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- Update seat status
mysql> UPDATE seats
    -> SET seat_status = 'BOOKED'
    -> WHERE seat_id = 4;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Save the booking
mysql> COMMIT;
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> -- Display booking details
mysql> SELECT * FROM bookings;
+------------+--------------+-----------+---------+---------+--------------+
| booking_id | passenger_id | flight_id | seat_id | fare    | booking_date |
+------------+--------------+-----------+---------+---------+--------------+
|          1 |            1 |       101 |       1 | 5000.00 | 2026-12-01   |
|          2 |            2 |       101 |       2 | 6000.00 | 2026-12-02   |
|          3 |            3 |       101 |       3 | 6000.00 | 2026-12-03   |
|          4 |            4 |       102 |       6 | 4500.00 | 2026-12-04   |
|          5 |            5 |       102 |       7 | 5500.00 | 2026-12-05   |
|          6 |            6 |       102 |       8 | 5500.00 | 2026-12-06   |
|          7 |            1 |       101 |       4 | 5000.00 | 2026-12-25   |
+------------+--------------+-----------+---------+---------+--------------+
7 rows in set (0.00 sec)

mysql>
mysql> -- Display seat details
mysql> SELECT * FROM seats
    -> WHERE seat_id = 4;
+---------+-----------+-------------+-------------+
| seat_id | flight_id | seat_number | seat_status |
+---------+-----------+-------------+-------------+
|       4 |       101 | A4          | BOOKED      |
+---------+-----------+-------------+-------------+
1 row in set (0.00 sec)
