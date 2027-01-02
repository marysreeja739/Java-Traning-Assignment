mysql> -- CHECK CURRENT WARD CAPACITY
mysql>
mysql> SELECT
    ->     ward_id,
    ->     ward_name,
    ->     bed_capacity,
    ->     occupied_beds
    -> FROM ward
    -> ORDER BY ward_id;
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
mysql> -- CHECK EXISTING ADMISSIONS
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
mysql> -- TEST MULTI-ROW INSERT
mysql>
mysql> -- General Ward has 3 available beds.
mysql> -- ICU Ward has 1 available bed.
mysql> -- Children Ward is already full.
mysql>
mysql> INSERT INTO admission
    -> (
    ->     admission_id,
    ->     patient_id,
    ->     ward_id,
    ->     admission_date,
    ->     discharge_date,
    ->     admission_status
    -> )
    -> VALUES
    -> (12, 101, 1, NOW(), NULL, 'Admitted'),
    -> (13, 102, 2, NOW(), NULL, 'Admitted'),
    -> (14, 103, 3, NOW(), NULL, 'Admitted'),
    -> (15, 104, 4, NOW(), NULL, 'Admitted'),
    -> (16, 105, 5, NOW(), NULL, 'Admitted');
ERROR 1644 (45000): Admission rejected: Ward is full
mysql> -- VERIFY INSERTION RESULTS
mysql>
mysql> SELECT *
    -> FROM admission
    -> WHERE admission_id IN (12, 13, 14, 15, 16);
Empty set (0.00 sec)

mysql>
mysql> -- Check audit records
mysql> SELECT *
    -> FROM admission_audit
    -> ORDER BY audit_id;
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
| audit_id | admission_id | patient_id | ward_id | operation_type | old_status | new_status | changed_by     | changed_at          |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
|        1 |           11 |        109 |       1 | INSERT         | NULL       | Admitted   | root@localhost | 2027-01-02 11:28:27 |
|        2 |           11 |        109 |       1 | UPDATE         | Admitted   | Discharged | root@localhost | 2027-01-02 11:28:27 |
|        3 |           11 |        109 |       1 | DELETE         | Discharged | NULL       | root@localhost | 2027-01-02 11:28:27 |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
3 rows in set (0.00 sec)

mysql>
mysql> -- CHECK WARD DETAILS
mysql>
mysql> SELECT *
    -> FROM ward
    -> ORDER BY ward_id;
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
