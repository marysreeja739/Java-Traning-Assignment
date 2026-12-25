-- Rank products by sales within each category using CTE
mysql>
mysql> WITH ProductSales AS
    -> (
    ->     SELECT
    ->         p.product_id,
    ->         p.product_name,
    ->         c.category_name,
    ->         SUM(oi.quantity) AS total_sales
    ->     FROM products p
    ->     JOIN categories c
    ->     ON p.category_id = c.category_id
    ->     JOIN order_items oi
    ->     ON p.product_id = oi.product_id
    ->     GROUP BY
    ->         p.product_id,
    ->         p.product_name,
    ->         c.category_name
    -> ),
    -> RankedProducts AS
    -> (
    ->     SELECT
    ->         product_id,
    ->         product_name,
    ->         category_name,
    ->         total_sales,
    ->         ROW_NUMBER() OVER (
    ->             PARTITION BY category_name
    ->             ORDER BY total_sales DESC
    ->         ) AS sales_rank
    ->     FROM ProductSales
    -> )
    -> SELECT *
    -> FROM RankedProducts
    -> WHERE sales_rank <= 3
    -> ORDER BY category_name, sales_rank;
+------------+--------------+---------------+-------------+------------+
| product_id | product_name | category_name | total_sales | sales_rank |
+------------+--------------+---------------+-------------+------------+
|        107 | Java Book    | Books         |           4 |          1 |
|        109 | SQL Book     | Books         |           3 |          2 |
|        108 | Python Book  | Books         |           2 |          3 |
|        104 | T-Shirt      | Clothing      |           5 |          1 |
|        105 | Jeans        | Clothing      |           2 |          2 |
|        101 | Laptop       | Electronics   |           4 |          1 |
|        102 | Mobile       | Electronics   |           3 |          2 |
|        103 | Headphones   | Electronics   |           2 |          3 |
+------------+--------------+---------------+-------------+------------+
8 rows in set (0.02 sec)
