-- Find products whose stock is below the average stock of their category
mysql> SELECT
    ->     product_id,
    ->     product_name,
    ->     category_id,
    ->     stock
    -> FROM products p
    -> WHERE stock < (
    ->     SELECT AVG(stock)
    ->     FROM products
    ->     WHERE category_id = p.category_id
    -> );
+------------+--------------+-------------+-------+
| product_id | product_name | category_id | stock |
+------------+--------------+-------------+-------+
|        103 | Headphones   |           1 |     7 |
|        105 | Jeans        |           2 |    12 |
|        106 | Jacket       |           2 |     5 |
|        108 | Python Book  |           3 |    10 |
|        109 | SQL Book     |           3 |     6 |
+------------+--------------+-------------+-------+
5 rows in set (0.00 sec)
