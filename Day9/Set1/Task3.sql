-- Stored Function: fn_order_total_with_tax
mysql> DELIMITER $$
mysql>
mysql> CREATE FUNCTION fn_order_total_with_tax(
    ->     p_order_id INT
    -> )
    -> RETURNS DECIMAL(10,2)
    -> DETERMINISTIC
    -> BEGIN
    ->     DECLARE v_total DECIMAL(10,2);
    ->
    ->     -- Calculate order amount
    ->     SELECT SUM(quantity * unit_price)
    ->     INTO v_total
    ->     FROM order_items
    ->     WHERE order_id = p_order_id;
    ->
    ->     -- Add 18% GST
    ->     RETURN v_total + (v_total * 18 / 100);
    ->
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> SELECT
    ->     order_id,
    ->     customer_name,
    ->     total_amount AS Original_Amount,
    ->     fn_order_total_with_tax(order_id) AS Total_With_Tax
    -> FROM orders;
+----------+---------------+-----------------+----------------+
| order_id | customer_name | Original_Amount | Total_With_Tax |
+----------+---------------+-----------------+----------------+
|        1 | Arun          |        46000.00 |       54280.00 |
|        2 | Priya         |         4800.00 |        5664.00 |
|        3 | Rahul         |         9500.00 |       11210.00 |
|        4 | Divya         |          400.00 |         472.00 |
|        5 | Kavin         |          800.00 |         944.00 |
|        6 | Sreeja        |         1000.00 |        1180.00 |
+----------+---------------+-----------------+----------------+
6 rows in set (0.01 sec)
mysql> SELECT fn_order_total_with_tax(1) AS Total_With_Tax;
+----------------+
| Total_With_Tax |
+----------------+
|       54280.00 |
+----------------+
1 row in set (0.00 sec)
/* Difference
+-------------------------------+---------------------------------------------------+
| Stored Function               | Stored Procedure                                  |
+-------------------------------+---------------------------------------------------+
| Must return a value.          | Does not have to return a value.                  |
| Uses RETURN.                  | Uses OUT or INOUT parameters to return values.    |
| Can be called inside SELECT.  | Called using CALL.                                |
| Mainly used for calculations. | Used to perform database operations.              |
| Uses RETURN datatype.         | Does not require a return datatype.               |
+-------------------------------+---------------------------------------------------+
*/
