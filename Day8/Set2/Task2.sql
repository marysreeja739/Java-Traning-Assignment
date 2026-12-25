-- Session 1:
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Lock the selected seat
mysql> SELECT * FROM seats
    -> WHERE seat_id = 5
    -> AND seat_status = 'AVAILABLE'
    -> FOR UPDATE;
+---------+-----------+-------------+-------------+
| seat_id | flight_id | seat_number | seat_status |
+---------+-----------+-------------+-------------+
|       5 |       101 | A5          | AVAILABLE   |
+---------+-----------+-------------+-------------+
1 row in set (0.00 sec)

-- Session 2:
mysql> START TRANSACTION;
Query OK, 0 rows affected (0.00 sec)

mysql>
mysql> -- Try to book the same seat
mysql> SELECT * FROM seats
    -> WHERE seat_id = 5
    -> AND seat_status = 'AVAILABLE'
    -> FOR UPDATE;

-- The query waits because Session 1 has already locked seat A5.

-- In Session 1:
mysql> -- Insert Mary's booking
mysql> INSERT INTO bookings
    -> VALUES (8, 2, 101, 5, 5000, '2026-12-25');
Query OK, 1 row affected (0.01 sec)

mysql>
mysql> -- Update seat status
mysql> UPDATE seats
    -> SET seat_status = 'BOOKED'
    -> WHERE seat_id = 5;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> COMMIT;
Query OK, 0 rows affected (0.00 sec)

-- In Session 2:
Empty set (36.12 sec)
-- After Session 1 commits, Session 2 continues executing its SELECT query.
-- The seat is no longer available because Mary has already booked it.


mysql> ROLLBACK;
Query OK, 0 rows affected (0.00 sec)

mysql> SELECT * FROM seats
    -> WHERE seat_id = 5;
+---------+-----------+-------------+-------------+
| seat_id | flight_id | seat_number | seat_status |
+---------+-----------+-------------+-------------+
|       5 |       101 | A5          | BOOKED      |
+---------+-----------+-------------+-------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM bookings
    -> WHERE seat_id = 5;
+------------+--------------+-----------+---------+---------+--------------+
| booking_id | passenger_id | flight_id | seat_id | fare    | booking_date |
+------------+--------------+-----------+---------+---------+--------------+
|          8 |            2 |       101 |       5 | 5000.00 | 2026-12-25   |
+------------+--------------+-----------+---------+---------+--------------+
1 row in set (0.01 sec)

