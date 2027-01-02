mysql> USE HospitalDB;
Database changed
mysql>
mysql> -- Remove trigger if it already exists
mysql> DROP TRIGGER IF EXISTS trg_check_bed_capacity;
Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> -- Create BEFORE INSERT trigger
mysql> CREATE TRIGGER trg_check_bed_capacity
    -> BEFORE INSERT ON admission
    -> FOR EACH ROW
    -> BEGIN
    ->     DECLARE v_capacity INT;
    ->     DECLARE v_occupied INT;
    ->
    ->     -- Get ward capacity and occupied beds
    ->     SELECT bed_capacity, occupied_beds
    ->     INTO v_capacity, v_occupied
    ->     FROM ward
    ->     WHERE ward_id = NEW.ward_id;
    ->
    ->     -- Check whether the ward is full
    ->     IF v_occupied >= v_capacity THEN
    ->
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Admission rejected: Ward is full';
    ->
    ->     END IF;
    ->
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> -- TEST 1: ADMISSION INTO AVAILABLE WARD
mysql>
mysql> INSERT INTO admission
    -> (admission_id, patient_id, ward_id,
    ->  admission_date, discharge_date, admission_status)
    -> VALUES
    -> (9, 109, 1, NOW(), NULL, 'Admitted');
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- Check inserted admission
mysql> SELECT * FROM admission
    -> WHERE admission_id = 9;
+--------------+------------+---------+---------------------+----------------+------------------+
| admission_id | patient_id | ward_id | admission_date      | discharge_date | admission_status |
+--------------+------------+---------+---------------------+----------------+------------------+
|            9 |        109 |       1 | 2027-01-02 11:26:52 | NULL           | Admitted         |
+--------------+------------+---------+---------------------+----------------+------------------+
1 row in set (0.00 sec)

mysql>
mysql> -- TEST 2: ADMISSION INTO FULL WARD
mysql>
mysql> -- Children Ward (ward_id = 4)
mysql> -- Capacity = 2
mysql> -- Occupied beds = 2
mysql>
mysql> INSERT INTO admission
    -> (admission_id, patient_id, ward_id,
    ->  admission_date, discharge_date, admission_status)
    -> VALUES
    -> (10, 110, 4, NOW(), NULL, 'Admitted');
ERROR 1644 (45000): Admission rejected: Ward is full
mysql>
mysql>
mysql> -- VERIFY RESULTS
mysql>
mysql> SELECT * FROM ward;
+---------+----------------+--------------+---------------+
| ward_id | ward_name      | bed_capacity | occupied_beds |
+---------+----------------+--------------+---------------+
|       1 | General Ward   |            5 |             2 |
|       2 | ICU Ward       |            3 |             2 |
|       3 | Emergency Ward |            4 |             1 |
|       4 | Children Ward  |            2 |             2 |
|       5 | Maternity Ward |            6 |             3 |
+---------+----------------+--------------+---------------+
5 rows in set (0.00 sec)

mysql>
mysql> SELECT * FROM admission;
+--------------+------------+---------+---------------------+----------------+------------------+
| admission_id | patient_id | ward_id | admission_date      | discharge_date | admission_status |
+--------------+------------+---------+---------------------+----------------+------------------+
|            1 |        101 |       1 | 2027-01-01 09:00:00 | NULL           | Admitted         |
|            2 |        102 |       1 | 2027-01-01 10:00:00 | NULL           | Admitted         |
|            3 |        103 |       2 | 2027-01-01 11:00:00 | NULL           | Admitted         |
|            4 |        104 |       2 | 2027-01-01 12:00:00 | NULL           | Admitted         |
|            5 |        105 |       3 | 2027-01-01 13:00:00 | NULL           | Admitted         |
|            6 |        106 |       4 | 2027-01-01 14:00:00 | NULL           | Admitted         |
|            7 |        107 |       4 | 2027-01-01 15:00:00 | NULL           | Admitted         |
|            8 |        108 |       5 | 2027-01-01 16:00:00 | NULL           | Admitted         |
|            9 |        109 |       1 | 2027-01-02 11:26:52 | NULL           | Admitted         |
+--------------+------------+---------+---------------------+----------------+------------------+
9 rows in set (0.00 sec)
