mysql> DROP TRIGGER IF EXISTS trg_admission_after_insert;
Query OK, 0 rows affected, 1 warning (0.01 sec)

mysql> DROP TRIGGER IF EXISTS trg_admission_after_update;
Query OK, 0 rows affected, 1 warning (0.00 sec)

mysql> DROP TRIGGER IF EXISTS trg_admission_after_delete;
Query OK, 0 rows affected, 1 warning (0.00 sec)

mysql>
mysql> DELIMITER //
mysql>
mysql> CREATE TRIGGER trg_admission_after_insert
    -> AFTER INSERT ON admission
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO admission_audit
    ->     (
    ->         admission_id,
    ->         patient_id,
    ->         ward_id,
    ->         operation_type,
    ->         old_status,
    ->         new_status,
    ->         changed_by,
    ->         changed_at
    ->     )
    ->     VALUES
    ->     (
    ->         NEW.admission_id,
    ->         NEW.patient_id,
    ->         NEW.ward_id,
    ->         'INSERT',
    ->         NULL,
    ->         NEW.admission_status,
    ->         USER(),
    ->         NOW()
    ->     );
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql>
mysql> CREATE TRIGGER trg_admission_after_update
    -> AFTER UPDATE ON admission
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO admission_audit
    ->     (
    ->         admission_id,
    ->         patient_id,
    ->         ward_id,
    ->         operation_type,
    ->         old_status,
    ->         new_status,
    ->         changed_by,
    ->         changed_at
    ->     )
    ->     VALUES
    ->     (
    ->         NEW.admission_id,
    ->         NEW.patient_id,
    ->         NEW.ward_id,
    ->         'UPDATE',
    ->         OLD.admission_status,
    ->         NEW.admission_status,
    ->         USER(),
    ->         NOW()
    ->     );
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql>
mysql> CREATE TRIGGER trg_admission_after_delete
    -> AFTER DELETE ON admission
    -> FOR EACH ROW
    -> BEGIN
    ->     INSERT INTO admission_audit
    ->     (
    ->         admission_id,
    ->         patient_id,
    ->         ward_id,
    ->         operation_type,
    ->         old_status,
    ->         new_status,
    ->         changed_by,
    ->         changed_at
    ->     )
    ->     VALUES
    ->     (
    ->         OLD.admission_id,
    ->         OLD.patient_id,
    ->         OLD.ward_id,
    ->         'DELETE',
    ->         OLD.admission_status,
    ->         NULL,
    ->         USER(),
    ->         NOW()
    ->     );
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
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
    -> (11, 109, 1, NOW(), NULL, 'Admitted');
Query OK, 1 row affected (0.01 sec)

mysql>
mysql> -- Check audit record
mysql> SELECT * FROM admission_audit;
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
| audit_id | admission_id | patient_id | ward_id | operation_type | old_status | new_status | changed_by     | changed_at          |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
|        1 |           11 |        109 |       1 | INSERT         | NULL       | Admitted   | root@localhost | 2027-01-02 11:28:27 |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
1 row in set (0.00 sec)

mysql>
mysql>
mysql> UPDATE admission
    -> SET admission_status = 'Discharged',
    ->     discharge_date = NOW()
    -> WHERE admission_id = 11;
Query OK, 1 row affected (0.00 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql>
mysql> -- Check audit record
mysql> SELECT * FROM admission_audit;
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
| audit_id | admission_id | patient_id | ward_id | operation_type | old_status | new_status | changed_by     | changed_at          |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
|        1 |           11 |        109 |       1 | INSERT         | NULL       | Admitted   | root@localhost | 2027-01-02 11:28:27 |
|        2 |           11 |        109 |       1 | UPDATE         | Admitted   | Discharged | root@localhost | 2027-01-02 11:28:27 |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
2 rows in set (0.00 sec)

mysql>
mysql>
mysql> DELETE FROM admission
    -> WHERE admission_id = 11;
Query OK, 1 row affected (0.00 sec)

mysql>
mysql> -- Check final audit records
mysql> SELECT * FROM admission_audit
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

mysql>
mysql> SELECT * FROM admission_audit;
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
| audit_id | admission_id | patient_id | ward_id | operation_type | old_status | new_status | changed_by     | changed_at          |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
|        1 |           11 |        109 |       1 | INSERT         | NULL       | Admitted   | root@localhost | 2027-01-02 11:28:27 |
|        2 |           11 |        109 |       1 | UPDATE         | Admitted   | Discharged | root@localhost | 2027-01-02 11:28:27 |
|        3 |           11 |        109 |       1 | DELETE         | Discharged | NULL       | root@localhost | 2027-01-02 11:28:27 |
+----------+--------------+------------+---------+----------------+------------+------------+----------------+---------------------+
3 rows in set (0.00 sec)
