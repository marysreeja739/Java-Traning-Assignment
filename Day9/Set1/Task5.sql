-- Raise a Business Error Using SIGNAL SQLSTATE '45000'
mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE sp_check_quantity(
    ->     IN p_quantity INT
    -> )
    -> BEGIN
    ->
    ->     IF p_quantity <= 0 THEN
    ->
    ->         SIGNAL SQLSTATE '45000'
    ->         SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    ->
    ->     ELSE
    ->
    ->         SELECT 'Order quantity is valid' AS Message;
    ->
    ->     END IF;
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER 
mysql> CALL sp_check_quantity(5);
+-------------------------+
| Message                 |
+-------------------------+
| Order quantity is valid |
+-------------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

-- invalid test case
mysql> CALL sp_check_quantity(0);
ERROR 1644 (45000): Quantity must be greater than zero
